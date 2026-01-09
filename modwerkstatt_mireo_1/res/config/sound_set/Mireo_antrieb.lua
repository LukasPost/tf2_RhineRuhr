local bbs2util = require "bbs2util"

function data()
return {
	tracks = {
		{ name = "vehicle/train/mireo/mireo_idle.wav", refDist = 25.0 },
		{ name = "vehicle/train/mireo/drive1.wav", refDist = 25.0 },
		{ name = "vehicle/train/mireo/drive3.wav", refDist = 25.0 },
		{ name = "vehicle/train/mireo/mireo_kurve.wav", refDist = 20.0 },
		{ name = "vehicle/train/mireo/mireo_bremsen.wav", refDist = 25.0 },

	},
	events =  {
		horn = { names = { "vehicle/train/mireo/mireo_horn.wav" }, refDist = 25.0 },
		openDoors = { names = { "vehicle/train/mireo/mireo_gong.wav" }, refDist = 10.0 },
		openDoors = { names = { "vehicle/train/mireo/mireo_tur_auf.wav" }, refDist = 10.0 },
		closeDoors = { names = { "vehicle/train/mireo/mireo_tur_zu.wav" }, refDist = 10.0 }
	},

	updateFn = function (input)
		local axleRefWeight = 10.0

		return {
			tracks = {
				{ -- idle
					gain = bbs2util.sampleCurve({
									{ 0.0 , 1.0 },
									{ 0.05, 0.5 },
									{ 0.1 , 0.1 },
									{ 0.11, 0.0 },
									{ 1.0 , 0.0 } }, input.speed01),
					pitch = bbs2util.sampleCurve({
									{ .0, 1.0 },
									{ 1.0, 1.0 } }, input.speed01)
				},
				{ -- drive1
					gain = bbs2util.sampleCurve({
									{ 0.1,0.05 },
									{ 0.15, 0.4 },
									{ 0.2, 0.6 },
									{ 0.3,0.7 },
									{ 0.5, 0.8 },
									{ 0.8, 0.9 },
									{ 1.0, 1.0 } }, input.speed01),
					pitch = bbs2util.sampleCurve({
									{ .0, 0.7 },
									{ 1.0, 1.0 } }, input.speed01)
				},
				{ -- drive3
					gain = bbs2util.sampleCurve({
									{ 0.0, 0.0 },
									{ 0.05, 0.1 },
									{ 0.1, 0.2 },
									{ 0.15, 0.3 },
									{ 0.2, 0.4 },
									{ 0.25, 0.5 },
									{ 0.3, 0.0 },
									{ 1.0, 0.0 } }, input.speed01),
					pitch = bbs2util.sampleCurve({
									{ 0.0, 0.7 },
									{ 1.0, 1.0 } }, input.speed01)
				},
				bbs2util.squeal(input.speed, input.sideForce, input.maxSideForce), 	-- kurve
				bbs2util.brake(input.speed, input.brakeDecel, 1.5),					-- bremse
			},
			events = {
			}
		}
	end
}
end
