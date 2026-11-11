import type { DatasetIcon } from "lux-frontend"

/**
 * Icons for the buttons you switch datasets with. Without an icon, a button shows the dataset's name.
 *
 * Put the dataset's id on the left and the icon on the right. The icons are "factory", "home" and "region":
 *
 *     { ProjectTemplate: "factory" }
 *
 * Example in a real project: https://github.com/Zenmo/lux2/blob/main/demo/frontend/src/options/datasetIcons.ts
 */
export const projectTemplateDatasetIcons: Record<string, DatasetIcon> = {}
