import { COMPOSITOR } from "shoji_wm";
import { initAll } from "./impl/settings/init";
import { Preset, getConfig } from "./impl/settings/presets";

initAll(getConfig(Preset.Russian_doom_with_snow_4));

export default COMPOSITOR;
