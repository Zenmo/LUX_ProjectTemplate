#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Replaces the tokens "ProjectTemplate", "projectTemplate" and "projecttemplate" with a project
    name in both file/folder NAMES and file CONTENTS, recursively, starting from the folder where
    this script lives.

.DESCRIPTION
    - "ProjectTemplate" (PascalCase) -> the -ProjectName value (as typed)
    - "projectTemplate" (camelCase)  -> the -ProjectName value with its first letter lowercased
                                       (or with a _ in front, if it starts with a digit)
    - "projecttemplate" (lowercase)  -> the -ProjectNameLower value

    So "LUX_ProjectTemplate" becomes "LUX_MyCoolApp", the Java package energy.lux.projecttemplate
    becomes energy.lux.mycoolapp, RunProjectTemplate becomes RunMyCoolApp, the data files
    *_ProjectTemplate.xlsx become *_MyCoolApp.xlsx, and so on.

    The name may start with a digit ("2SD"), but a Java package, a variable or an import name may
    not. For such a name only those get a leading underscore: the package becomes energy.lux._2sd,
    the camelCase variables become _2SD, _2SDUser, etc. and the Svelte imports _2SD and _2SDLogo.
    Everything else is the plain name: RunProjectTemplate becomes Run2SD, the npm package lux-2sd,
    the data files *_2SD.xlsx, project_name("2SD").
    The places where an identifier in code STARTS with "ProjectTemplate" are listed in $replacements.

    Replacement is CASE-SENSITIVE. Content replacement skips likely-binary files (xlsx etc.), so
    text INSIDE the Excel files is not changed. Folders named in -ExcludeFolders are skipped
    entirely, with their subfolders and files. The script skips itself and run-Rename.bat.

    The lux submodule is excluded by default: it is shared code and must never be renamed.

    IMPORTANT - close apps first:
      A folder canNOT be renamed while a file inside it is open in an app (Excel, IntelliJ,
      VS Code, a File Explorer preview, etc.). Stop the Gradle daemon and dev servers as well.
      The script does a PRE-FLIGHT LOCK CHECK and refuses to start if any file it would touch
      is open.

.PARAMETER ProjectName
    The replacement for "ProjectTemplate". Popup asks for it in -Interactive.
    Must start with a letter or digit, contain only letters, digits and _, and contain at least one
    capital letter (it becomes part of Java class and package names).

.PARAMETER ProjectNameLower
    The replacement for "projecttemplate". Defaults to ToLower().

.PARAMETER Root
    Folder to process. Defaults to the folder containing this script.

.PARAMETER ExcludeFolders
    Folder names to skip entirely (with subfolders).
    Default: .git, node_modules, build, .gradle, .kotlin, bin, dist, .idea.

.PARAMETER ExcludeRootFolders
    Folder names to skip entirely, but only directly under -Root. The submodule is listed here and
    not in -ExcludeFolders, because the Java package folder energy\lux has the same name.
    Default: lux.

.PARAMETER DryRun
    Show what would change without modifying anything.

.PARAMETER SkipLockCheck
    Skip the pre-flight open-file check (not recommended).

.PARAMETER Interactive
    Set by the .bat launcher: input popup, confirmation, and pause at the end.

.EXAMPLE
    .\rename-ProjectTemplate.ps1 -ProjectName "MyCoolApp" -DryRun
#>

[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$ProjectName,

    [Parameter(Position = 1)]
    [string]$ProjectNameLower,

    [string]$Root = $PSScriptRoot,

    [string[]]$ExcludeFolders = @('.git', 'node_modules', 'build', '.gradle', '.kotlin', 'bin', 'dist', '.idea'),

    [string[]]$ExcludeRootFolders = @('lux'),

    [switch]$DryRun,

    [switch]$SkipLockCheck,

    [switch]$Interactive
)

# --- Name validation -------------------------------------------------------

$javaKeywords = @(
    'abstract', 'assert', 'boolean', 'break', 'byte', 'case', 'catch', 'char', 'class', 'const',
    'continue', 'default', 'do', 'double', 'else', 'enum', 'extends', 'final', 'finally', 'float',
    'for', 'goto', 'if', 'implements', 'import', 'instanceof', 'int', 'interface', 'long', 'native',
    'new', 'package', 'private', 'protected', 'public', 'return', 'short', 'static', 'strictfp',
    'super', 'switch', 'synchronized', 'this', 'throw', 'throws', 'transient', 'try', 'void',
    'volatile', 'while', 'true', 'false', 'null', 'var', 'record', 'yield', 'sealed', 'permits'
)

# Java package segments and Java/TypeScript variables and imports cannot start with a digit.
function Get-SafeIdentifier {
    param([string]$Name)
    if ($Name -match '^[0-9]') { return "_$Name" }
    return $Name
}

function Get-CamelName {
    param([string]$Name)
    return Get-SafeIdentifier ($Name.Substring(0, 1).ToLower() + $Name.Substring(1))
}

function Get-InvalidReason {
    param([string]$Name)
    if ([string]::IsNullOrWhiteSpace($Name))     { return "empty" }
    if ($Name -cnotmatch '^[A-Za-z0-9]')         { return "it must start with a letter or digit" }
    if ($Name -cnotmatch '^[A-Za-z0-9_]+$')      { return "only letters, digits and _ are allowed (no spaces, - or other characters)" }
    if ($Name -cnotmatch '[A-Z]')                { return "it must contain at least one capital letter" }
    if ($Name -ceq 'ProjectTemplate')            { return "that is the template's own name" }
    $lower = $Name.ToLower()
    $camel = Get-CamelName $Name
    if ($javaKeywords -contains $lower -or $javaKeywords -ccontains $camel) { return "'$lower' is a reserved Java word" }
    return $null
}

# --- Interactive input popup ----------------------------------------------

if ($Interactive) {
    Add-Type -AssemblyName Microsoft.VisualBasic
    while ($true) {
        if ([string]::IsNullOrWhiteSpace($ProjectName)) {
            $ProjectName = [Microsoft.VisualBasic.Interaction]::InputBox(
                "Enter the project name (with the capitalization you want).`nStart with a letter or digit; only letters, digits and _; at least one capital letter.",
                "Rename ProjectTemplate", "")
        }
        if ([string]::IsNullOrWhiteSpace($ProjectName)) { break }

        $reason = Get-InvalidReason $ProjectName
        if (-not $reason) { break }

        Add-Type -AssemblyName System.Windows.Forms
        [System.Windows.Forms.MessageBox]::Show(
            "Invalid project name '$ProjectName' - $reason.`n`nPlease try again.",
            "Invalid name", 'OK', 'Warning') | Out-Null
        $ProjectName = ""
    }
}

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
    Write-Host "No project name entered - nothing to do." -ForegroundColor Yellow
    if ($Interactive) { Read-Host "Press Enter to close" }
    return
}

$reason = Get-InvalidReason $ProjectName
if ($reason) {
    Write-Host "Invalid project name '$ProjectName' - $reason." -ForegroundColor Red
    if ($Interactive) { Read-Host "Press Enter to close" }
    return
}

# --- Setup -----------------------------------------------------------------

if ([string]::IsNullOrWhiteSpace($ProjectNameLower)) { $ProjectNameLower = $ProjectName.ToLower() }
$ProjectNameCamel = Get-CamelName $ProjectName
$ProjectNamePackage = Get-SafeIdentifier $ProjectNameLower
$ProjectNameIdentifier = Get-SafeIdentifier $ProjectName
$ProjectNameKey = if ($ProjectNameIdentifier -ceq $ProjectName) { $ProjectName } else { "`"$ProjectName`"" }
if ([string]::IsNullOrWhiteSpace($Root)) { $Root = (Get-Location).Path }
$Root = $Root.TrimEnd('\', '/')

# An array, not a hashtable: hashtable keys are case-INSENSITIVE and these would collide.
# The specific ones go first, so the plain replacements do not get to them. For a name that starts
# with a letter they do the same as the plain ones.
$replacements = @(
    @{ Find = 'energy.lux.projecttemplate'; Replace = "energy.lux.$ProjectNamePackage" },
    @{ Find = 'energy/lux/projecttemplate'; Replace = "energy/lux/$ProjectNamePackage" },
    @{ Find = 'import ProjectTemplate'; Replace = "import $ProjectNameIdentifier" },
    @{ Find = 'svelteMount(ProjectTemplate'; Replace = "svelteMount($ProjectNameIdentifier" },
    @{ Find = 'component: ProjectTemplate'; Replace = "component: $ProjectNameIdentifier" },
    @{ Find = '{ ProjectTemplate:'; Replace = "{ ${ProjectNameKey}:" },
    @{ Find = 'ProjectTemplate'; Replace = $ProjectName },
    @{ Find = 'projectTemplate'; Replace = $ProjectNameCamel },
    @{ Find = 'projecttemplate'; Replace = $ProjectNameLower }
)

$selfPath = $MyInvocation.MyCommand.Path
$skipFiles = @($selfPath, (Join-Path $PSScriptRoot 'run-Rename.bat'))

function Convert-Tokens {
    param([string]$Text)
    foreach ($pair in $replacements) { $Text = $Text.Replace($pair.Find, $pair.Replace) }
    return $Text
}

function Test-Excluded {
    param([string]$FullName)
    if ($skipFiles -contains $FullName) { return $true }
    $rel = $FullName.Substring($Root.Length).TrimStart('\', '/')
    $segments = @($rel -split '[\\/]')
    if ($ExcludeRootFolders -contains $segments[0]) { return $true }
    foreach ($segment in $segments) {
        foreach ($ex in $ExcludeFolders) { if ($segment -eq $ex) { return $true } }
    }
    return $false
}

function Test-FileLocked {
    param([string]$Path)
    try {
        $fs = [System.IO.File]::Open($Path, [System.IO.FileMode]::Open,
              [System.IO.FileAccess]::Read, [System.IO.FileShare]::None)
        $fs.Close(); $fs.Dispose()
        return $false
    }
    catch [System.IO.IOException] { return $true }
    catch { return $false }
}

# --- Gather the files we care about ----------------------------------------

$allFiles = @(Get-ChildItem -LiteralPath $Root -Recurse -File -Force -ErrorAction SilentlyContinue |
    Where-Object { -not (Test-Excluded $_.FullName) })

# --- PRE-FLIGHT: refuse to start if anything is open -----------------------

if (-not $SkipLockCheck -and -not $DryRun) {
    Write-Host "Checking for open/locked files..." -ForegroundColor DarkGray
    $locked = @($allFiles | Where-Object { Test-FileLocked $_.FullName })

    if ($locked.Count -gt 0) {
        Write-Host ""
        Write-Host "These files are OPEN in another program and would cause a partial rename:" -ForegroundColor Red
        $locked | ForEach-Object { Write-Host "   $($_.FullName)" -ForegroundColor Red }
        Write-Host ""
        Write-Host "Close Excel / IntelliJ / VS Code / Explorer previews, stop the Gradle daemon and dev servers," -ForegroundColor Yellow
        Write-Host "then run again. Nothing was changed." -ForegroundColor Yellow

        if ($Interactive) {
            Add-Type -AssemblyName System.Windows.Forms
            $list = ($locked | Select-Object -First 15 | ForEach-Object { $_.Name }) -join "`n"
            [System.Windows.Forms.MessageBox]::Show(
                "These files are open in another program:`n`n$list`n`nClose them and run again. Nothing was changed.",
                "Cannot start - files are open", 'OK', 'Error') | Out-Null
            Read-Host "Press Enter to close"
        }
        return
    }
}

# --- Confirmation (interactive only) --------------------------------------

if ($Interactive -and -not $DryRun) {
    Add-Type -AssemblyName System.Windows.Forms
    $exAll  = @($ExcludeFolders) + @($ExcludeRootFolders)
    $exText = if ($exAll.Count) { $exAll -join ', ' } else { '(none)' }
    $msg = "Folder:`n$Root`n`n" +
           "ProjectTemplate  ->  $ProjectName`n" +
           "projectTemplate  ->  $ProjectNameCamel`n" +
           "projecttemplate  ->  $ProjectNameLower`n" +
           "Java package  ->  energy.lux.$ProjectNamePackage`n`n" +
           "Excluded folders: $exText`n`n" +
           "This edits file contents AND renames files/folders in place. Continue?"
    if ([System.Windows.Forms.MessageBox]::Show($msg, "Confirm", 'YesNo', 'Warning') -ne 'Yes') {
        Write-Host "Cancelled." -ForegroundColor Yellow
        Read-Host "Press Enter to close"
        return
    }
}

Write-Host "Root folder : $Root"
Write-Host "ProjectName : $ProjectName  (ProjectTemplate)"
Write-Host "camelCase   : $ProjectNameCamel  (projectTemplate)"
Write-Host "Lowercase   : $ProjectNameLower  (projecttemplate)"
Write-Host "Java package: energy.lux.$ProjectNamePackage"
Write-Host "Excluding   : $((@($ExcludeFolders) + @($ExcludeRootFolders)) -join ', ')"
if ($DryRun) { Write-Host "MODE        : DRY RUN (no changes will be made)" -ForegroundColor Yellow }
Write-Host ""

$contentChanged = 0
$namesChanged   = 0
$failed         = @()

# --- 1) Replace tokens inside file CONTENTS --------------------------------

foreach ($file in $allFiles) {
    try { $original = [System.IO.File]::ReadAllText($file.FullName) }
    catch { Write-Warning "Could not read (skipped): $($file.FullName)"; continue }

    if ($original.IndexOf([char]0) -ge 0) { continue }

    $updated = Convert-Tokens $original
    if ($updated -ne $original) {
        if ($DryRun) { Write-Host "[content] would update: $($file.FullName)" -ForegroundColor Cyan }
        else {
            try {
                [System.IO.File]::WriteAllText($file.FullName, $updated)
                Write-Host "[content] updated: $($file.FullName)"
            }
            catch { Write-Warning "Could not write: $($file.FullName)"; $failed += $file.FullName; continue }
        }
        $contentChanged++
    }
}

# --- 2) Rename FILES and FOLDERS (deepest first) ---------------------------

$items = @(Get-ChildItem -LiteralPath $Root -Recurse -Force -ErrorAction SilentlyContinue) |
    Where-Object { -not (Test-Excluded $_.FullName) } |
    Sort-Object { ($_.FullName -split '[\\/]').Count } -Descending

foreach ($item in $items) {
    # A folder named exactly "projecttemplate" is the Java package folder.
    if ($item.PSIsContainer -and $item.Name -ceq 'projecttemplate') { $newName = $ProjectNamePackage }
    else { $newName = Convert-Tokens $item.Name }
    if ($newName -ceq $item.Name) { continue }

    if ($DryRun) {
        Write-Host "[rename]  would rename: $($item.FullName)  ->  $newName" -ForegroundColor Cyan
        $namesChanged++
        continue
    }

    try {
        Rename-Item -LiteralPath $item.FullName -NewName $newName -ErrorAction Stop
        $newFull = Join-Path (Split-Path $item.FullName -Parent) $newName
        if (Test-Path -LiteralPath $newFull) {
            Write-Host "[rename]  $($item.Name)  ->  $newName"
            $namesChanged++
        }
        else {
            Write-Warning "Rename reported success but target is missing: $($item.FullName)"
            $failed += $item.FullName
        }
    }
    catch {
        Write-Warning "Could not rename '$($item.FullName)': $($_.Exception.Message)"
        $failed += $item.FullName
    }
}

# --- Summary ---------------------------------------------------------------

Write-Host ""
Write-Host "Done. Content changes: $contentChanged | Items renamed: $namesChanged" -ForegroundColor Green
if ($failed.Count -gt 0) {
    Write-Host ""
    Write-Host "$($failed.Count) item(s) FAILED (likely open in an app):" -ForegroundColor Red
    $failed | ForEach-Object { Write-Host "   $_" -ForegroundColor Red }
    Write-Host "Close the apps and run again on the affected items." -ForegroundColor Yellow
}
if ($DryRun) { Write-Host "(Dry run - nothing was actually modified.)" -ForegroundColor Yellow }

if ($Interactive) { Write-Host ""; Read-Host "Press Enter to close" }
