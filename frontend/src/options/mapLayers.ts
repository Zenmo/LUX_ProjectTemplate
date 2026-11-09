import type { MapLayerId } from "lux-frontend"
import { defaultMapLayers } from "lux-frontend"

/**
 * The extra layers you can switch on over the map. They show up as buttons under "Kaartlagen", in this order.
 *
 * For example, to keep the usual layers and add charging stations at the end:
 *
 *     [...defaultMapLayers, "chargers"]
 *
 * For all the layer names, see MAP_LAYER_IDS in lux2/frontend/src/lib/mapLayers.ts.
 */
export const projectTemplateMapLayers: readonly MapLayerId[] = defaultMapLayers
