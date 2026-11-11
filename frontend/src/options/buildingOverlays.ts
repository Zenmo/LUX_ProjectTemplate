import type { MapOverlay } from "lux-frontend"
import { defaultBuildingOverlays } from "lux-frontend"

/**
 * The ways buildings can be coloured on the map. They show up as buttons under "Gebouwlagen", in this order.
 *
 * Right now you get the same buttons as every other LUX project. To show only some of them, write your own list:
 *
 *     ["ELECTRICITY_CONSUMPTION", "CONGESTION"]
 *
 * The plain "DEFAULT" colouring is always there, even if you leave it out. For all the names you can use,
 * see MAP_OVERLAY_TYPES in lux2/frontend/src/lib/overlays.ts.
 *
 * Example in a real project: https://github.com/Zenmo/lux2/blob/main/demo/frontend/src/options/buildingOverlays.ts
 */
export const projectTemplateBuildingOverlays: readonly MapOverlay[] = defaultBuildingOverlays
