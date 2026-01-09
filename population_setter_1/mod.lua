local loadcon = require "adjustTownBuildingCapacity"

function data()
	return {
		info = {
			name = _("name"),
			description = _("desc"),
			minorVersion = 2,
			severityAdd = "NONE",
			severityRemove = "NONE",
			tfnetId = 5308,
			tags = {"Script Mod","Person","Building","Town Building","Town","Misc","Performance","Capacities","Population"},
			authors = {
				{
					name = "Luki",
					role = "CREATOR",
				},
			},
		},
		settings = optionsPL,
		runFn = function (settings)
			addModifier("loadConstruction", loadcon)
		end
	}
end