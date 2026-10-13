<script lang="ts">
    import { App, defaultBuildingOverlays } from "lux-frontend"
    import ProjectTemplateLogo from "./ProjectTemplateLogo.svelte"
</script>

<!--
    buildingOverlays — which colourings the Gebouwlagen strip offers, in the order it shows them.

    `defaultBuildingOverlays` is the five every LUX project has had. For a subselection, pass your own
    list instead:

        buildingOverlays={["ELECTRICITY_CONSUMPTION", "CONGESTION"]}

    DEFAULT is always offered, so a list that leaves it out still gets it first. The eight values are
    MAP_OVERLAY_TYPES in lux2's frontend/src/lib/overlays.ts.
-->
<App
    logos={[{ component: ProjectTemplateLogo }]}
    chartSelection={{ economic: [] }}
    buildingOverlays={defaultBuildingOverlays}
/>
