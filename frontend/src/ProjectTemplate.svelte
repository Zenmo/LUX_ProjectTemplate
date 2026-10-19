<script lang="ts">
    import { App } from "lux-frontend"
    import ProjectTemplateLogo from "./ProjectTemplateLogo.svelte"
</script>

<App
    logos={[{ component: ProjectTemplateLogo }]}
    chartSelection={{ economic: [] }}
/>
