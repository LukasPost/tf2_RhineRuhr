

options_Inspiro = {
		option1 = {                 -- interne ID der Option, mit der sie später ausgelesen werden kann
		type = "boolean",        -- "boolean", "number", "string", "table" (Seit TPFMM Version 1.0.32)
		name = _("Verschiedene Gleise"),    -- Name der im TPFMM für diese Option angezeigt wird (kann mit der strings.lua übersetzt werden)
		-- optionale Parameter
		description = _("Verschiedene Gleise"),    -- genauere Beschreibung was diese Option beeeinflusst, wird im TPFMM als Tooltip angezeigt
		default = false,            -- Standardwert, wenn nicht angegeben, wird für "boolean" false, für "number" 0, für "string" "" und für "table" {} genutzt
   
	},
	}
function data()
return {

	info = {
	    tags = {"Rail","Track", "Speed", "Geschwindigkeit", "Gleise", "Schienen"},
		
		minorVersion = 2,
		severityAdd = "NONE",
		severityRemove = "CRITICAL",
		name = _("mod_name"),
		description = _("mod_desc"),
		authors = {
		    {
		        name = "marc345",
		        role = "CREATOR",
		    },
		},
		tfnetId = { },
		minGameVersion = 0,
		dependencies = { },
		url = { "" },
	},
	

          postRunFn = function (settings, params) 
     local hiddenTrackTypeModules= {
     
	 
     
    
     }
     
     for i = 1, #hiddenTrackTypeModules do
     local index = api.res.moduleRep.find("trainstation_" .. hiddenTrackTypeModules[i])
     local indexCat = api.res.moduleRep.find("trainstation_" .. hiddenTrackTypeModules[i] .. "catenary")
     
     if(index ~= -1) then
     api.res.moduleRep.setVisible(index,false)
     end
     if(indexCat ~= -1) then
     api.res.moduleRep.setVisible(indexCat,false)
     end
     end 
    end


	
	
	}
end


