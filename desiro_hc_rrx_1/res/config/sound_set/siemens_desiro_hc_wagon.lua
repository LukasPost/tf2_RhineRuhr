local audioutil = require "audioutil"
local soundeffectsutil = require "soundeffectsutil"

function data()
return {
	tracks = {
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_drive_fast.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/wagon_rolling_fast.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/train_speed_noise.wav", refDist = 25.0 },		
		
		{ name = "vehicle/train/wheels_ringing1.wav", refDist = 25.0 },
	},
	
	events = {
		openDoors = { names = { "vehicle/train/siemens_desiro_hc/desiro_hc_door_open.wav" }, refDist = 10.0 },	
		closeDoors = { names = { "vehicle/train/siemens_desiro_hc/desiro_hc_door_close.wav" }, refDist = 10.0 }
	},

	updateFn = function (input)
		local axleRefWeight = 10.0
		
		return {
			tracks = {
				{ 
				--Drive Fast
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.3, 0.0 },
						{ 1.0, 1.0 },							
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.8 },
						{ 1.0, 1.1 },
					}, input.speed01)
				},				
				{ 
				--Wagon Rolling
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 1.0, 2.0 },							
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.8 },
						{ 1.0, 1.2 },
					}, input.speed01)
				},
				{ 
				--Train Speed Noise
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 1.0, 1.2 },							
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.8 },
						{ 1.0, 1.2 },
					}, input.speed01)
				},
				soundeffectsutil.squeal(input.speed, input.sideForce, input.maxSideForce),
			},
		}
	end
}
end