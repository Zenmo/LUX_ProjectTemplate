<script lang="ts">
    import { App } from "lux-frontend"
    import ProjectTemplateLogo from "./components/ProjectTemplateLogo.svelte"
    import { projectTemplateBuildingOverlays } from "./options/buildingOverlays"
    import { projectTemplateChartSelection } from "./options/chartSelection"
</script>

<App
    logos={[{ component: ProjectTemplateLogo }]}
    chartSelection={projectTemplateChartSelection}
    buildingOverlays={projectTemplateBuildingOverlays}
/>
