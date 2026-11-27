//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
// Common AIModel implementation
//
S3DX_IMPLEMENT_AIMODEL( aiMain )

//------------------------------------------------------------------------------
// States mapping
//
S3DX_BEGIN_STATE_MAP( aiMain )
S3DX_END_STATE_MAP( aiMain )

//------------------------------------------------------------------------------
// Event handlers mapping
//
S3DX_BEGIN_HANDLER_MAP( aiMain )
    S3DX_HANDLER( aiMain, onInit )
    S3DX_HANDLER( aiMain, onOutId )
    S3DX_HANDLER( aiMain, onSetId )
    S3DX_HANDLER( aiMain, onSetTrans )
    S3DX_HANDLER( aiMain, onEnterFrame )
    S3DX_HANDLER( aiMain, onKeyboardKeyUp )
    S3DX_HANDLER( aiMain, onKeyboardKeyDown )
    S3DX_HANDLER( aiMain, onMouseButtonDown )
S3DX_END_HANDLER_MAP( aiMain )

//------------------------------------------------------------------------------
// Variables mapping
//
S3DX_BEGIN_VARIABLE_MAP( aiMain )
    S3DX_VARIABLE( aiMain, factorX, S3DX_VARIABLE_TYPE_NUMBER )
    S3DX_VARIABLE( aiMain, factorY, S3DX_VARIABLE_TYPE_NUMBER )
    S3DX_VARIABLE( aiMain, objetos, S3DX_VARIABLE_TYPE_TABLE )
    S3DX_VARIABLE( aiMain, pressQuit, S3DX_VARIABLE_TYPE_NUMBER )
    S3DX_VARIABLE( aiMain, pressQuitFlag, S3DX_VARIABLE_TYPE_BOOLEAN )
    S3DX_VARIABLE( aiMain, pressQuitLimit, S3DX_VARIABLE_TYPE_NUMBER )
S3DX_END_VARIABLE_MAP( aiMain )

//------------------------------------------------------------------------------
