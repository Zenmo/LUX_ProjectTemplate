package energy.lux.projecttemplate.scenarios;

import energy.lux.uiservices.scenarios.regionscenarioutil.RegionModelETMScenarioExcelOverride;
import java.nio.file.Path;
import java.util.List;

/**
 * Template for an ETM scenario adjusted with Excel: like ScenarioETMTemplate, but every cell of sheet ScenarioTemplate of
 * backend/data/RegionScenarios_ProjectTemplate.xlsx that does not say ETM replaces the value from ETM. A municipality
 * column applies to the neighbourhoods of that municipality; where it says ETM, the Totaal column applies, and where
 * that says ETM too, the ETM value stays.
 */
public class ScenarioETMExcelOverrideTemplate extends RegionModelETMScenarioExcelOverride {

    //Get scenario name for scenario radio button
    public String getScenarioNameDutch() {
        return "ETM-scenario met Excel template";
    }

    public String getScenarioNameEnglish() {
        return "ETM scenario with Excel template";
    }

    //Ids of saved scenarios on my.energytransitionmodel.com, as in ScenarioETMTemplate. Dummy: replace with your own.
    public List<Integer> getETMKeys() {
        return List.of(12345);
    }

    //The Excel sheet with the overrides. One file per project, one sheet per scenario.
    public ExcelOverrideSheet getExcelOverrideSheet() {
        return new ExcelOverrideSheet(Path.of("backend/data/RegionScenarios_ProjectTemplate.xlsx"), "ScenarioTemplate");
    }
}
