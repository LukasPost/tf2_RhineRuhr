local bbs2util = require "bbs2util"

function data()
return {
	tracks = {

		{ name = "vehicle/train/mireo/mireo_kurve.wav", refDist = 20.0 },
		{ name = "vehicle/train/mireo/mireo_bremsen.wav", refDist = 25.0 },
	},
	events = {
		openDoors = { names = { "vehicle/train/mireo/mireo_gong.wav" }, refDist = 10.0 },
		openDoors = { names = { "vehicle/train/mireo/mireo_tur_auf.wav" }, refDist = 10.0 },
		closeDoors = { names = { "vehicle/train/mireo/mireo_tur_zu.wav" }, refDist = 10.0 }
	},

	updateFn = function (input)
		return {
			tracks = {

				bbs2util.squeal(input.speed, input.sideForce, input.maxSideForce),
				bbs2util.brake(input.speed, input.brakeDecel, 0.4)
			},
			events = {
				openDoors = { gain = 1.00, pitch = 1.0 },
				closeDoors = { gain = 1.00, pitch = 1.0 }
			}
		}
	end
}
end
