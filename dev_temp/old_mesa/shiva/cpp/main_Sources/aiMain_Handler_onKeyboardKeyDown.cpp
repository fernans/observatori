//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
using namespace S3DX;
//------------------------------------------------------------------------------
S3DX_BEGIN_HANDLER_01( aiMain, onKeyboardKeyDown, kKeyCode )
{
    if ( (kKeyCode == input.kKeyReturn) )
    {
        this->saveImage();
    }
    if ( (AIVariable(kKeyCode == input.kKey7) | AIVariable(kKeyCode == input.kKeyHome)) )
    {
        this->pressQuitFlag(true);
    }
}
S3DX_END_HANDLER( )
//------------------------------------------------------------------------------
