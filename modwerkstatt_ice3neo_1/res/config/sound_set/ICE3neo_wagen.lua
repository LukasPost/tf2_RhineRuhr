local soundsetutil = require "soundsetutil"

function data()

local data = soundsetutil.makeSoundSet()

soundsetutil.addTrackParam01
(data, "vehicle/ice407/roll.wav", 25.0,
		{
			{ 0.0 , 0.0 },
			{ 1.0 , 1.2 } },
		
		{   
			{ 0.0, 0.9 },
			{ 0.57, 1.00 },
			{ 1.0, 1.035 } },
		"speed01")

soundsetutil.addTrackParam01
(data, "vehicle/ice407/wind.wav", 25.0,
		{
			{ 0.0, 0.0 },
			{ 0.5, 0.2 },
			{ 1.0, 0.5 } },
		{
			{ 0.0, 1.0 },
			{ 1.0, 1.2 } }, 
		"speed01")


soundsetutil.addTrackSqueal(data, "vehicle/ice407/kurve.wav", 25.0)
soundsetutil.addTrackBrake(data, "vehicle/ice407/bremse.wav", 25.0, .5)

soundsetutil.addEvent(data, "openDoors", { "vehicle/ice407/opendoor.wav" }, 5.0)
soundsetutil.addEvent(data, "closeDoors", { "vehicle/ice407/closedoor.wav" }, 5.0)

return data

end