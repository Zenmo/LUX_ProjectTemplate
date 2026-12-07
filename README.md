# LUX_ProjectTemplate
This repository contains the template for a LUX project module.

## Use
To start you have to create your own project repository (using this as a template). This can be done by going to github.com, pressing 'create a new repository', and at step 2 ("Configuration") at 'Start with a template' you should select LUX_ProjectTemplate.

The lux repository is included as a git submodule (the `lux` folder). After cloning your new repository, make sure it is checked out:
```
git submodule update --init
```
(or clone with `git clone --recurse-submodules ...`)

After creating the repository, all "ProjectTemplate" words in the files and filenames in the new project repository should be replaced with your project name. The lux submodule is never touched.
The project name ends up in Java package and class names, so it:
- must start with a letter or a digit,
- may only contain letters, digits and _ (no spaces, no - or other signs),
- must contain at least one capital letter.

A Java package, a variable or an import name cannot start with a digit. So if your project name does (like "2SD"), only those get an underscore in front: package `energy.lux._2sd`, variables like `_2SDUser` and imports like `_2SDLogo`. Everything else uses the plain name (`Run2SD`, `lux-2sd`, `Buildings_2SD.xlsx`, project name "2SD").

Note that "projecttemplate" (Java package, npm package name) and "projectTemplate" (variable names) are also found in the files. These are replaced with the lowercase and the camelCase version of your project name. -> Meaning find-replace is case sensitive.

### Windows
To make this easy, a PowerShell script has been made that can be run by executing (double clicking) the run-Rename.bat file.
Then fill in your project name that meets the requirements, and press OK.
The script checks that no files are open (close Excel, IntelliJ, VS Code and stop running servers first), asks for confirmation, and then replaces all instances of "ProjectTemplate", "projectTemplate" and "projecttemplate" in the repository with your project name. Excluded are the lux submodule and generated folders (.git, node_modules, build, .gradle, .kotlin, bin, dist, .idea). Text inside the Excel files is not changed, only their file names.

### Linux / macOS
The same PowerShell script can be used with PowerShell 7 (pwsh):
```
pwsh ./rename-ProjectTemplate.ps1 -ProjectName "MyCoolApp"
```
Add `-DryRun` to only show what would change.

## Ready
After running the rename script:
1. Save secrets.template.env as secrets.env and fill in the Vallum client id and secret (if vallum is used for the model)
2. Fill in the project data in backend/data. For region models this is possible using the RegionModelDataAssembler configuration + run bat file. The other models still need to use the qgis scripts.
3. Copy your .env file in the frontend of lux repo, to the submodule in your project repo to get the map api key in your project as well (for running locally)
4. Configure your backend ProjectSettings, custom scenarios and even Loader/inputcatalog overrides in the classes in the backend of your project.
5. Optional: Adjust the frontend. Everything a project can plug into the shared LUX frontend has a file of its own, already wired into `frontend/src/ProjectTemplate.svelte`, with a short example in its comment:

    | What | File |
    |---|---|
    | Logo in the header | `frontend/src/components/ProjectTemplateLogo.svelte` |
    | Charts per results category | `frontend/src/options/chartSelection.ts` |
    | Building colourings (Gebouwlagen) | `frontend/src/options/buildingOverlays.ts` |
    | Map layers (Kaartlagen) | `frontend/src/options/mapLayers.ts` |
    | Dataset picker icons | `frontend/src/options/datasetIcons.ts` |
    | Control tabs and their pages, including controls of your own | `frontend/src/options/inputTabs.ts` |

    The naming follows [the demo frontend's README](https://github.com/Zenmo/lux/blob/main/demo/frontend/README.md).
6. Start the model with start-LUX_ProjectTemplate.bat (renamed to your project name).

The run-Rename.bat and rename-ProjectTemplate.ps1 files can then be removed from the repo. Just like the Use section of this README.

## Online embed

The model can be run online through the [LUX Orchestrator](https://github.com/zenmo/lux-orchestrator). `frontend/src/main.ts` exports the `mount` function which enables to embed the model in another page. 

High-level steps to deploy:

1. Add the model to the Orchestrator configuration file
2. Start the "build and push image" workflow in the GitHub Actions tab
    - These repository secrets should be set up:
        - SUBMODULES_APP_PRIVATE_KEY
        - CARTO_KEY

The model can now be run directly on https://orchestrator.test.lux.energy, and it can be embedded on a web page using https://www.npmjs.com/package/@zenmo/lux-orchestrator-client.

=======
# Update LUX

## Latest main

By default, a project tracks the main branch. Bring it to the latest version using:

```bash
git submodule update --remote
git push 
```

## Sync up

When you are working with a colleague, and they have set LUX to a particular version you can sync up using:

```bash
git pull --recurse-submodules
```

# Branch LUX

To customize base LUX beyond the exposed options, create a branch:

```bash
cd lux
git switch --create my-lux-branch
# (make changes here)
git commit
git push
```

Commit the LUX changes to your project:

```bash
git add lux
git commit
```

This workflow works for both short-lived and long-lived branches.

## Permanent tracking

If your project tracks a branch other than `main`, you can persist this using:

```bash
git submodule set-branch --branch my-lux-branch -- lux
```

