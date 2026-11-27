//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
using namespace S3DX;
//------------------------------------------------------------------------------
S3DX_BEGIN_HANDLER_01( aiMain, onKeyboardKeyUp, kKeyCode )
{
    if ( (AIVariable(kKeyCode == input.kKey7) | AIVariable(kKeyCode == input.kKeyHome)) )
    {
        this->pressQuitFlag(false);
    }
}
S3DX_END_HANDLER( )
//------------------------------------------------------------------------------
