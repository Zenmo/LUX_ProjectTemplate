import { mount } from "svelte"
import ProjectTemplate from "./ProjectTemplate.svelte"
import "./app.css"

const app = mount(ProjectTemplate, {
    target: document.getElementById("app")!,
})

export default app
