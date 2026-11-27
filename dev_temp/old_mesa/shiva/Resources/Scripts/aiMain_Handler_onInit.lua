--------------------------------------------------------------------------------
--  Handler.......... : onInit
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onInit (  )
--------------------------------------------------------------------------------
	-- cargar scena
	application.setCurrentUserScene ( "main" )
    
    -- guardar referencias a objetos
    for i=0, 10 do
        local d=scene.createRuntimeObject ( application.getCurrentUserScene ( ), "caja" )
        table.add ( this.objetos ( ), d )
        object.setVisible ( d, false )
    end
    
    -- ocultar cursor
    hud.setCursorVisible ( application.getCurrentUser ( ), false )

    -- conectar "fondo" con PixelMap "pmFondo"
    local fondo = application.getCurrentUserSceneTaggedObject ( "fondo" )
    shape.overrideMeshMaterialEffectMap0 ( fondo, "pmFondo", shape.kMapTypePixelMap )
    
    -- crear HUDs
    hud.newTemplateInstance ( application.getCurrentUser ( ), "adornos", "__" )

--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
