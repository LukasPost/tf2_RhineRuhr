--[[
	INFORMATION

	Creator: Relozu
]]

function data()
	return {
		-- Change the name visible in the game
		name = _("Map Template"),
		--

		-- Select the albedo texture
		detailColorTexture         = "terrain/relozu_terrain_material_map_template/map_albedo.dds",
		--
		detailMetalGlossAoHTexture = "terrain/relozu_terrain_material_map_template/map_metal_gloss_ao_h.dds",
		detailNormalTexture        = "terrain/water_dirty_nrml.dds",
		overlayTexture             = "terrain/overlay_0.dds",

		-- Change scaling: for example, 1 / 2048 corresponds to a diameter of 2048 meters
		detailSize      = 1 / 4800,
		--
		overlaySize     = 0,
		overlayStrength = 0,

		-- Change order in paint tools menu
		order    = 3000,
		--
		priority = 1000000,
	}
end
