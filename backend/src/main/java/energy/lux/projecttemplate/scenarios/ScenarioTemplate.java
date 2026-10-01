package energy.lux.projecttemplate.scenarios;

import energy.lux.engine.EnergyModel;
import energy.lux.uiservices.scenarios.I_Scenario;
import java.util.UUID;

public class ScenarioTemplate implements I_Scenario {

    private final UUID scenarioUUID = UUID.randomUUID();

    //Get scenario UUID
    public UUID getScenarioUUID(){ return scenarioUUID; }

    //Get scenario name for scenario radio button
    public String getScenarioNameDutch(){ return "ScenarioTemplate"; }
    public String getScenarioNameEnglish(){ return "ScenarioTemplate"; }

    //Get Additional information for scenario radio button
    public String getScenarioInfoDutch(){
        return  "ScenarioTemplate: Dit scenario verandert niets aan het model en bestaat alleen om te " +
                "laten zien hoe er een scenario toegevoegd kan worden.";
    }
    public String getScenarioInfoEnglish(){
        return  "ScenarioTemplate: This scenario changes nothing, and only exists to show how a scenario " +
                "can be added to the model.";
    }

    //Apply scenario
    public EnergyModel applyScenario(EnergyModel energyModel) {

        //Do something to the energy model -> return it again.
        return energyModel;
    }
}
