# LUX_ProjectTemplate
This repository contains the template for a LUX project module.

## Use
To start you have to create your own project repository (using this as a template). This can be done by going to github.com, pressing 'create a new repository', and at step 2 ("Configuration") at 'Start with a template' you should select LUX_ProjectTemplate.

The lux2 repository is included as a git submodule (the `lux2` folder). After cloning your new repository, make sure it is checked out:
```
git submodule update --init
```
(or clone with `git clone --recurse-submodules ...`)

After creating the repository, all "ProjectTemplate" words in the files and filenames in the new project repository should be replaced with your project name. The lux2 submodule is never touched.
The project name ends up in Java package and class names, so it:
- must start with a letter,
- may only contain letters, digits and _ (no spaces, no - or other signs),
- must contain at least one capital letter.

Note that "projecttemplate" (Java package, npm package name) and "projectTemplate" (variable names) are also found in the files. These are replaced with the lowercase and the camelCase version of your project name. -> Meaning find-replace is case sensitive.

### Windows
To make this easy, a PowerShell script has been made that can be run by executing (double clicking) the run-Rename.bat file.
Then fill in your project name that meets the requirements, and press OK.
The script checks that no files are open (close Excel, IntelliJ, VS Code and stop running servers first), asks for confirmation, and then replaces all instances of "ProjectTemplate", "projectTemplate" and "projecttemplate" in the repository with your project name. Excluded are the lux2 submodule and generated folders (.git, node_modules, build, .gradle, .kotlin, bin, dist, .idea). Text inside the Excel files is not changed, only their file names.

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
3. Copy your .env file in the frontend of lux2 repo, to the submodule in your project repo to get the map api key in your project as well (for running locally)
4. Configure your backend ProjectSettings, custom scenarios and even Loader/inputcatalog overrides in the classes in the backend of your project.
5. Optional: Add a custom logo (2 files: default and darkmode) to `frontend/src/components` and pass it to `<App>` in `frontend/src/ProjectTemplate.svelte`.
6. Optional: Adjust the selected charts in `frontend/src/options/chartSelection.ts`. Other `<App>` options get a file of their own in `options/`, named as described in [the demo frontend's README](https://github.com/Zenmo/lux2/blob/main/demo/frontend/README.md).
7. Start the model with start-LUX_ProjectTemplate.bat (renamed to your project name).

The run-Rename.bat and rename-ProjectTemplate.ps1 files can then be removed from the repo. Just like the Use section of this README.
