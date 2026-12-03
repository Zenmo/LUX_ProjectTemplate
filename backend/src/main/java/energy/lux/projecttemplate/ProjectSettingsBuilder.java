package energy.lux.projecttemplate;

import energy.lux.projecttemplate.scenarios.*;
import energy.lux.engine.optionlists.OL_GridOperator;
import energy.lux.uiservices.ProjectSettings;
import energy.lux.loader.optionlists.OL_SurveyType;
import energy.lux.uiservices.scenarios.*;

import java.nio.file.Path;
import java.util.List;

public final class ProjectSettingsBuilder {

    private ProjectSettingsBuilder() {}

    public static ProjectSettings getProjectSettings() {
        return ProjectSettings.builder()
            .dataPath(Path.of("backend/data/"))
            .project_name("ProjectTemplate")
            .survey_type(OL_SurveyType.NONE)
            .grid_operator(OL_GridOperator.ENEXIS)
            .has_congestion_pricing(false)
            .create_current_electricity_ea(false)
            .total_electricity_consumption_companies_kWh_p_yr(0.0)
            .total_gas_consumption_companies_m3_p_yr(0.0)
            .start_year(2025)
            .time_step_h(0.25)
            .run_start_time_h(0.0)
            .sim_duration_h(8760.0)
            .summer_week_number(18)
            .winter_week_number(49)
            .projectScenarios(getProjectScenarios())
            .build();
    }

    private static List<I_Scenario> getProjectScenarios(){
        return List.of(
                //Add your custom scenario classes here! Example:
                //new ScenarioFuturePlansCompanies() (default company future plans scenario)
                //new ScenarioTemplate(),
                //new ScenarioETMTemplate(),
                //new ScenarioETMExcelOverrideTemplate(),
        );
    }
}
