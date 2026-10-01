package energy.lux.projecttemplate;

import energy.lux.dataassembler.businesspark.BusinessparkDataAssembler;
import energy.lux.uiservices.ProjectSettings;

public final class RunDataAssemblerProjectTemplate {

    private RunDataAssemblerProjectTemplate() {}

    public static void main(String[] args) {
        ProjectSettings project = ProjectSettingsBuilder.getProjectSettings();
        new BusinessparkDataAssembler().assembleData(project.start_year(), project.dataPath(), project.project_name(), DataAssemblerRegionSelection.getSelectedRegions());
    }
}
