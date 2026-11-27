//------------------------------------------------------------------------------
#ifndef __aiMain_h__
#define __aiMain_h__
//------------------------------------------------------------------------------
#include "S3DX/S3DXAIModel.h"
#include "main_Plugins.h"
//------------------------------------------------------------------------------
S3DX_DECLARE_AIMODEL( aiMain )
{
public:
    
    // Handlers:
    // 
    S3DX_DECLARE_HANDLER( onInit );
    S3DX_DECLARE_HANDLER( onOutId );
    S3DX_DECLARE_HANDLER( onSetId );
    S3DX_DECLARE_HANDLER( onSetTrans );
    S3DX_DECLARE_HANDLER( onEnterFrame );
    S3DX_DECLARE_HANDLER( onKeyboardKeyUp );
    S3DX_DECLARE_HANDLER( onKeyboardKeyDown );
    S3DX_DECLARE_HANDLER( onMouseButtonDown );
    
    // States:
    // 
    
    // Functions:
    // 
    
    // Variables:
    // 
    S3DX_DECLARE_VARIABLE( factorX );
    S3DX_DECLARE_VARIABLE( factorY );
    S3DX_DECLARE_VARIABLE( objetos );
    S3DX_DECLARE_VARIABLE( pressQuit );
    S3DX_DECLARE_VARIABLE( pressQuitFlag );
    S3DX_DECLARE_VARIABLE( pressQuitLimit );

};
//------------------------------------------------------------------------------
#endif // __aiMain_h__
//------------------------------------------------------------------------------
