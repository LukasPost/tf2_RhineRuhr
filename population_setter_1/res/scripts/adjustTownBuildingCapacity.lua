local function newUpdFn(updateFn)
	return function (params)
		local building = updateFn(params)
		building.personCapacity.capacity = 1
		return building
	end
end

-- addModifier "loadConstruction"
return function (filename,data)
	if data.type=="TOWN_BUILDING" then
		data.updateFn = newUpdFn(data.updateFn)
	end
	return data
end