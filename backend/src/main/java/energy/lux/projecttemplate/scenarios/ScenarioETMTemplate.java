package energy.lux.projecttemplate.scenarios;

import energy.lux.uiservices.scenarios.regionscenarioutil.RegionModelETMScenario;
import java.util.List;

/**
 * Template for a scenario from the Energy Transition Model (ETM): the scenario settings of every neighbourhood follow
 * from saved ETM scenarios. Replace the dummy ETM key with the id of your own saved scenario.
 */
public class ScenarioETMTemplate extends RegionModelETMScenario {

    //Get scenario name for scenario radio button
    public String getScenarioNameDutch() {
        return "ETM-scenario template";
    }

    public String getScenarioNameEnglish() {
        return "ETM scenario template";
    }

    //Ids of saved scenarios on my.energytransitionmodel.com. Dummy: replace with your own.
    //At most one for the whole region, plus at most one per municipality (ETM area GMxxxx). For the neighbourhoods of a
    //municipality, its own scenario takes precedence over the region one.
    public List<Integer> getETMKeys() {
        return List.of(12345);
    }
}
