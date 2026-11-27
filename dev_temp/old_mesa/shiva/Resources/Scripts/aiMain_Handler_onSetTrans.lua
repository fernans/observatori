--------------------------------------------------------------------------------
--  Handler.......... : onSetTrans
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onSetTrans ( id,tx,ty,tz, rx,ry,rz)
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--

    --local obj=application.getCurrentUserSceneTaggedObject ( "etiqueta" )
    local obj = table.getAt ( this.objetos ( ), id )
    if (obj) then
        --object.setVisible ( obj, true )
        tx=-tx
        tz=-tz
        rx=180+rx
        ry=-ry
        rz=180-rz
        -- aplicar factores de escalar por eje (para compensar distorsion hacia los bordes)
        tx=tx*this.factorX ( )
        ty=ty*this.factorY ( )
        
        object.setTranslation ( obj, tx,ty,tz, object.kGlobalSpace )
        object.resetRotation ( obj, object.kGlobalSpace )
        object.rotate ( obj, 0,0, rz, object.kLocalSpace )
        object.rotate ( obj, 0,ry, 0, object.kLocalSpace )
        object.rotate ( obj, rx, 0,0, object.kLocalSpace )
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
