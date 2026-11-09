import type { MapOverlay } from "lux-frontend"
import { defaultBuildingOverlays } from "lux-frontend"

/**
 * Which colourings the Gebouwlagen strip offers, in the order it shows them.
 *
 * `defaultBuildingOverlays` is the five every LUX project has had. For a subselection, give your own
 * list instead:
 *
 *     ["ELECTRICITY_CONSUMPTION", "CONGESTION"]
 *
 * DEFAULT is always offered, so a list that leaves it out still gets it first. The eight values are
 * MAP_OVERLAY_TYPES in lux2's frontend/src/lib/overlays.ts.
 */
export const projectTemplateBuildingOverlays: readonly MapOverlay[] = defaultBuildingOverlays
