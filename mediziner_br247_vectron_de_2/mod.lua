require "stringutil"

function data()
return {
	info = {
		minorVersion = 2,
		severityAdd = "NONE",
		severityRemove = "NONE",
		name = _("BR 247 - Siemens Vectron DE"),
		description = _(""),
		authors = {
			{
			name = "mediziner",
			role = "CREATOR",
			tfnetId = 18018,
			},
		},
		tfnetId = 5056,
		visible = true,
	},
	options = {},
	
	runFn = function (settings)
		game.config.vectronLoaded = true		
	end
}
end
