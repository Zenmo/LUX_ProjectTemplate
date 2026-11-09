<script lang="ts">
    import { App } from "lux-frontend"
    import ProjectTemplateLogo from "./components/ProjectTemplateLogo.svelte"
    import { projectTemplateChartSelection } from "./options/chartSelection"
</script>

<App
    logos={[{ component: ProjectTemplateLogo }]}
    chartSelection={projectTemplateChartSelection}
/>
