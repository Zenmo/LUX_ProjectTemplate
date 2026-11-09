package energy.lux.projecttemplate;

import energy.lux.dataassembler.businesspark.BusinessparkDataAssembler;
import energy.lux.uiservices.ProjectSettings;

import java.nio.file.Path;

public final class RunDataAssemblerProjectTemplate {

    private static final Path FRONTEND_TARGET_DIR = Path.of("frontend/public/data/");

    private RunDataAssemblerProjectTemplate() {}

    public static void main(String[] args) {
        ProjectSettings project = ProjectSettingsBuilder.getProjectSettings();
        new BusinessparkDataAssembler().assembleData(project.start_year(), project.dataPath(), FRONTEND_TARGET_DIR, project.project_name(), DataAssemblerRegionSelection.getSelectedRegions());
    }
}
