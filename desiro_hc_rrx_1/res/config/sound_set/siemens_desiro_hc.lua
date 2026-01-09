local audioutil = require "audioutil"
local soundeffectsutil = require "soundeffectsutil"

function data()
return {
	tracks = {
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_startup.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_startup_extra.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_drive_slow.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_drive_extra.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_drive_mid.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/desiro_hc_drive_fast.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/wagon_rolling_fast.wav", refDist = 25.0 },
		{ name = "vehicle/train/siemens_desiro_hc/train_speed_noise.wav", refDist = 25.0 },		
		
		{ name = "vehicle/train/wheels_ringing1.wav", refDist = 25.0 },
	},
	
	events = {
		horn = { names = { "vehicle/train/siemens_desiro_hc/desiro_hc_horn.wav" }, refDist = 50.0 },
		openDoors = { names = { "vehicle/train/siemens_desiro_hc/desiro_hc_door_open.wav" }, refDist = 10.0 },	
		closeDoors = { names = { "vehicle/train/siemens_desiro_hc/desiro_hc_door_close.wav" }, refDist = 10.0 }
	},

	updateFn = function (input)
		local axleRefWeight = 10.0
		
		return {
			tracks = {
				{ 
				--Startup
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.001, 0.9 },
						{ 0.1801, 0.75 },
						{ 0.1805, 0.0 },
						{ 1.0, 0.0 },		
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.92 },
						{ 0.03, 0.92 },
						{ 0.18, 1.3 },
						{ 1.0, 1.3 },		
					}, input.speed01)
				},
				{
				--Startup Extra
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.1801, 1.1 },
						{ 0.1805, 0.0 },
						{ 1.0, 0.0 },		
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.77 },
						{ 0.03, 0.77 },
						{ 0.18, 1.0 },
						{ 1.0, 1.0 },		
					}, input.speed01)
				},
				{ 
				--Drive Slow
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.18, 0.0 },
						{ 0.1801, 1.3 },
						{ 0.4, 1.1 },
						{ 0.4001, 0.04 },
						{ 0.48, 0.0 },
						{ 1.0, 0.0 },		
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.95 },
						{ 0.4, 0.9 },
						{ 0.4001, 0.95 },
						{ 0.5, 1.1 },
						{ 1.0, 1.1 },	
					}, input.speed01)
				},
				{
				--Drive Extra
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.18, 0.0 },
						{ 0.3, 0.15 },
						{ 0.4, 0.4 },
						{ 0.4001, 1.5 },
						{ 0.48, 0.0 },
						{ 1.0, 0.0 },		
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.90 },
						{ 0.4, 0.85 },
						{ 0.4001, 0.9 },
						{ 0.5, 1.0 },
						{ 1.0, 1.0 },	
					}, input.speed01)
				},
				{ 
				--Drive Mid
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.4, 0.0 },
						{ 0.45, 1.5 },
						{ 0.6, 1.5 },
						{ 0.85, 0.25 },
						{ 1.0, 0.2 },							
					}, input.speed01),
					pitch = soundeffectsutil.sampleCurve({
						{ 0.0, 0.95 },
						{ 0.4, 0.95 },
						{ 0.5, 1.3 },
						{ 0.5001, 1.15 },
						{ 1.0, 1.4 },
					}, input.speed01)
				},				
				{ 
				--Drive Fast
					gain = soundeffectsutil.sampleCurve({
						{ 0.0, 0.0 },
						{ 0.3, 0.0 },
						{ 0.4, 0.4 },
						{ 0.7, 1.7 },
						{ 1.0, 2.0 },							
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
						{ 0.4, 1.5 },
						{ 0.4001, 0.5 },
						{ 1.0, 1.8 },							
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
			events = {
				horn = { gain = 1.0, pitch = 1.0 }
			}
		}
	end
}
end