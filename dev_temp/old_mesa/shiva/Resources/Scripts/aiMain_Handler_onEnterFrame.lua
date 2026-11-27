--------------------------------------------------------------------------------
--  Handler.......... : onEnterFrame
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onEnterFrame (  )
--------------------------------------------------------------------------------
	    
    -- salir si ha pasado "pressQuitLimit" frames pulsandose la tecla de salida
    if (this.pressQuitFlag ( )) then
        this.pressQuit ( this.pressQuit ( )+1)
        if (this.pressQuit ( )>this.pressQuitLimit ( )) then
            user.sendEvent ( application.getCurrentUser ( ), "aiMain", "onQuit" )    
        end
    else
        this.pressQuit ( 0 );
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
