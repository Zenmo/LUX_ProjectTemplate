<script lang="ts">
    import { App } from "lux-frontend"
    import ProjectTemplateLogo from "./components/ProjectTemplateLogo.svelte"
    import { projectTemplateBuildingOverlays } from "./options/buildingOverlays"
    import { projectTemplateChartSelection } from "./options/chartSelection"
    import { projectTemplateDatasetIcons } from "./options/datasetIcons"
    import { projectTemplateInputTabs } from "./options/inputTabs"
    import { projectTemplateMapLayers } from "./options/mapLayers"

    let {
        onEndSession = undefined,
    }: {
        onEndSession?: () => void | Promise<void>
    } = $props()
</script>

<App
    logos={[{ component: ProjectTemplateLogo }]}
    chartSelection={projectTemplateChartSelection}
    buildingOverlays={projectTemplateBuildingOverlays}
    mapLayers={projectTemplateMapLayers}
    datasetIcons={projectTemplateDatasetIcons}
    inputTabs={projectTemplateInputTabs}
    {onEndSession}
/>
