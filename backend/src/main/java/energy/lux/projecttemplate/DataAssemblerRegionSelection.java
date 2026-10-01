package energy.lux.projecttemplate;

import energy.lux.dataassembler.SelectedRegions;

import java.util.List;

public final class DataAssemblerRegionSelection {

    private static final List<String> MUNICIPALITY_CODES = List.of(); //Example: = List.of("GM0505", "GM506");
    private static final List<String> NBH_CODES = List.of(); //Example: = List.of("BU05050100", "BU05050101");

    private DataAssemblerRegionSelection() {}

    public static SelectedRegions getSelectedRegions() {
        return SelectedRegions.builder()
                .selectedMunicipalityCodes(MUNICIPALITY_CODES)
                .selectedNeighbourhoodCodes(NBH_CODES)
                .build();
    }
}
