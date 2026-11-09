import type { InputTab } from "lux-frontend"

/**
 * The tabs with sliders and other controls on the left of the screen. Leave this empty to get the usual tabs.
 *
 * Each tab you add here replaces one of the usual tabs. Its `id` says which one: "electricity", "warmte"
 * or "mobility". A tab has pages, and you click through them with the arrows. You decide which controls go
 * on which page.
 *
 * For example, an electricity tab with two pages. The first page starts with a control you made yourself
 * (MyControl), with a small heading above it:
 *
 *     import { control, ElectricitySliderIds, standardControl } from "lux-frontend"
 *     import MyControl from "../components/MyControl.svelte"
 *
 *     [
 *         {
 *             id: "electricity",
 *             label: { nl: "Elektriciteit", en: "Electricity" },
 *             pages: [
 *                 {
 *                     label: { nl: "Bedrijven", en: "Companies" },
 *                     controls: [
 *                         control(MyControl, {}, { sectionLabel: { nl: "SNELKEUZE", en: "QUICK PICK" } }),
 *                         standardControl(ElectricitySliderIds.COMPANY_ROOFTOP_PV_PCT),
 *                         standardControl(ElectricitySliderIds.COMPANY_DEMAND_REDUCTION_PCT),
 *                     ],
 *                 },
 *                 {
 *                     label: { nl: "Grootschalig", en: "Large scale" },
 *                     controls: [
 *                         standardControl(ElectricitySliderIds.LARGE_SCALE_PV_HA),
 *                         standardControl(ElectricitySliderIds.GRID_BATTERIES_MWH),
 *                     ],
 *                 },
 *             ],
 *         },
 *     ]
 *
 * - `standardControl(id)` adds one of the usual sliders. The ids are in ElectricitySliderIds and the like.
 * - `control(MyControl)` adds a Svelte component of your own.
 * - A page without a `label` uses the tab's label as its title.
 * - A tab can also get its own `icon` and `accentColor`.
 *
 * Example in a real project: https://github.com/Zenmo/lux2/tree/main/demo/frontend/src/options/inputTabs
 *
 * To see how your own control can read and change slider values, look at:
 * https://github.com/Zenmo/lux2/blob/main/demo/frontend/src/components/PvAmbitionControl.svelte
 */
export const projectTemplateInputTabs: readonly InputTab[] = []
