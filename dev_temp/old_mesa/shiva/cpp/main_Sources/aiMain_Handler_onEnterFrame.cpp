//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
using namespace S3DX;
//------------------------------------------------------------------------------
S3DX_BEGIN_HANDLER_00( aiMain, onEnterFrame )
{
    if ( (this->pressQuitFlag()) )
    {
        this->pressQuit(this->pressQuit() + 1.0f);
        if ( (this->pressQuit() > this->pressQuitLimit()) )
        {
            user.sendEvent(application.getCurrentUser(), "aiMain", "onQuit");
        }
    }
    else
    {
        this->pressQuit(0.0f);
    }
}
S3DX_END_HANDLER( )
//------------------------------------------------------------------------------
