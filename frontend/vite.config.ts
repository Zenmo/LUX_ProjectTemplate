import { defineConfig } from "vite"
import { svelte } from "@sveltejs/vite-plugin-svelte"
import tailwindcss from "@tailwindcss/vite"

// https://vite.dev/config/
export default defineConfig({
    envDir: "../lux/frontend",
    plugins: [tailwindcss(), svelte()],
    resolve: {
        conditions: ["development", "svelte", "browser"],
        dedupe: ["svelte"],
    },
    server: {
        fs: {
            allow: ["../lux", "."],
        },
    },
    optimizeDeps: {
        // make hot reload work for the shared components
        exclude: ["lux-frontend"],
    },
})
