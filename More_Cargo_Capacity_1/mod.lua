local capacityFactor = 1
local onlyCargoVehicles = false

local values = { 0.25, 0.5, 0.75, 1, 1.25, 1.5, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20 }
local valuesstr = {}
for i, val in pairs(values) do
	valuesstr[i] = tostring(val)
end

local function doIncreaseOfCapacity(cargoEntry)
	if not cargoEntry then
		return
		print("Capacity_Incrase: No cargo cargoEntry to increase")
	end
	if onlyCargoVehicles and cargoEntry.type == "PASSENGERS" then
		print("Capacity_Incrase: wrong type: PASSENGERS")
		return
	end

	if cargoEntry.capacity then
		cargoEntry.capacity = cargoEntry.capacity * capacityFactor
		print("Capacity_Incrase: done")
	end
end

local function increaseByCompartmentsList(compartmentsList)
	for _, tvCompartment in ipairs(compartmentsList) do
		if not tvCompartment.loadConfigs then
			goto continue
		end
		for _, loadConfig in ipairs(tvCompartment.loadConfigs) do
			if loadConfig.cargoEntries then
				for _, cargoEntry in ipairs(loadConfig.cargoEntries) do
					doIncreaseOfCapacity(cargoEntry)
				end
			end
		end

		::continue::
	end
end


local function readModParms(modParms)
	if not modParms then
		print("Capacity_Incrase: No modparms!")
		return
	end
	local parms = modParms[getCurrentModId()]
	if not parms then
		print("Capacity_Incrase: No parm")
		return
	end
	if parms.multiplyer then
		capacityFactor = values[parms.multiplyer + 1]
	end
	if parms.onlyCargoVehicles and parms.onlyCargoVehicles == 1 then
		onlyCargoVehicles = true
	end

	print("Capacity_Incrase: capacityFactor: " .. tostring(capacityFactor) .. " onlyCargoVehicles: " .. tostring(onlyCargoVehicles))
end

function data()
	return {
		info = {
			minorVersion = 0,
			severityAdd = "NONE",
			severityRemove = "NONE",
			name = "Capacity Incrase by Luki",
			description = "This mod allows you to multiply the capacity of vehicles",
			tags = { "Script Mod" },
			authors = {
				{
					name = "Luki",
					role = 'CREATOR',
				},
			},

			params = {
				{
					key = "multiplyer",
					name = "factor",
					tooltip = "multiply capacity by",
					uiType = "SLIDER",
					values = valuesstr,
					defaultIndex = 3,
				},
				{
					key = "onlyCargoVehicles",
					name = "only effect cargo vehicles",
					values = { "No", "Yes" },
					defaultIndex = 0
				},
			},
		},

		runFn = function(settings, modParms)
			readModParms(modParms)

			addModifier("loadModel", function(fileName, data)
				if not data.metadata or not data.metadata.transportVehicle then
					return data
				end
				local transportVehicle = data.metadata.transportVehicle
				if transportVehicle.compartmentsList then
					increaseByCompartmentsList(transportVehicle.compartmentsList)
				elseif transportVehicle.capacities then
					for _, cargoEntrty in ipairs(transportVehicle.capacities) do
						doIncreaseOfCapacity(cargoEntrty)
					end
				elseif transportVehicle.compartments then
					for _, tvCompartment in ipairs(transportVehicle.compartments) do
						for _, crg in ipairs(tvCompartment) do
							for _, cargoEntry in ipairs(crg) do
								doIncreaseOfCapacity(cargoEntry)
							end
						end
					end
				end

				return data
			end)
		end
	}
end
