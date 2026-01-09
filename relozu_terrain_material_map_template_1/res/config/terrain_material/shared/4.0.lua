
function data()
	return {
		-- Change the name visible in the game
		name = _("4.0"),
		--

		-- Select the albedo texture
		detailColorTexture         = "geldern/4.0.dds",
		--
		detailMetalGlossAoHTexture = "geldern/map_metal_gloss_ao_h.dds",
		detailNormalTexture        = "terrain/water_dirty_nrml.dds",
		overlayTexture             = "terrain/overlay_0.dds",

		-- Change scaling: for example, 1 / 2048 corresponds to a diameter of 2048 meters
		detailSize      = 1 / 4915.2,
		--
		overlaySize     = 0,
		overlayStrength = 0,

		-- Change order in paint tools menu
		order    = 3000,
		--
		priority = 1000000,
	}
end