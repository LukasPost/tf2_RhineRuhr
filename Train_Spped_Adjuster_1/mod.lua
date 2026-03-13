local values = {0.25, 0.5, 0.75, 1, 1.25, 1.5, 2, 2.5, 5, 7, 10}
local defaultIndexBrake = 3
local defaultIndexAccel = 3
local valuesstr = {}
for i,val in pairs(values) do
	valuesstr[i] = tostring(val)
end

function data()
	return {
		info = {
			name = _("name"),
			description = _("desc"),
			minorVersion = 0,
			severityAdd = "NONE",
			severityRemove = "NONE",
			tags = {"Script Mod"},
			authors = {
				{
					name = "LukiPost",
					role = "CREATOR",
				},
			},
			params = {
				{
					key = "trainBrakeDeceleration",
					name = _("prmbrakename"),
					tooltip = _("prmbraketooltip"),
					uiType = "SLIDER",
					values = valuesstr,
					defaultIndex = defaultIndexBrake,
				},
				{
					key = "trainAccelerationFactor",
					name = _("prmacelname"),
					tooltip = _("prmaceltooltip"),
					uiType = "SLIDER",
					values = valuesstr,
					defaultIndex = defaultIndexAccel,
				},
			}
		},
		runFn = function (settings, modparams)
			
			local brakeFactor = 1  -- default
			local accelFactor = 1;
			if modparams == nil then
				print("No modparams !")
				return data
			end
			local params = modparams[getCurrentModId()]
			if params == nil then
				print("Train_Speed_Adjuster: No param")
				return data
			end

			if params.trainBrakeDeceleration ~= nil then
				brakeFactor = values[params.trainBrakeDeceleration + 1]
			end
			if params.trainAccelerationFactor ~= nil then
				accelFactor = values[params.trainAccelerationFactor + 1]
			end
			game.config.trainBrakeDeceleration = brakeFactor
			game.config.trainAccelerationFactor = accelFactor

			addModifier("loadModel", function (fileName, data)
				local mData = data.metadata
				if mData == nil then
					return data
				end
				local tv = mData.transportVehicle
				local rv = mData.railVehicle
				if tv == nil or rv == nil then
					return data
				end
				if tv.carrier ~= "RAIL" then
					return data
				end
				if rv.engines == nil then
					return data
				end

				for G, engineType in ipairs(rv.engines) do
					if engineType.tractiveEffort then
						engineType.tractiveEffort = engineType.tractiveEffort * accelFactor
					end
				end
				return data
			end)
		end
	}
end