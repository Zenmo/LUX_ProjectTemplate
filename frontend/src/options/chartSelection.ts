import type { ChartSelection } from "lux-frontend"

/**
 * The charts in the results menu, per category (energy, economic, ...), in the order you list them.
 *
 * - A category you don't mention keeps its usual charts.
 * - An empty list hides the category. That's what `{ economic: [] }` below does.
 *
 * For example, to show just two energy charts, network load first:
 *
 *     { energy: ["netbelasting", "profielen"] }
 *
 * For all the chart names, see DEFAULT_CHART_SELECTION in lux2/frontend/src/lib/results.ts.
 *
 * If you want different charts for different datasets, give a function instead of a list. It gets the dataset
 * that is open and returns the charts for it. This works for the other options too.
 *
 *     ({ dataset }: OptionContext): ChartSelection => (dataset === "ProjectTemplate" ? { economic: [] } : {})
 *
 * Example in a real project: https://github.com/Zenmo/lux2/blob/main/demo/frontend/src/options/chartSelection.ts
 */
export const projectTemplateChartSelection: ChartSelection = { economic: [] }
