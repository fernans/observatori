//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
using namespace S3DX;
//------------------------------------------------------------------------------
S3DX_BEGIN_HANDLER_07( aiMain, onSetTrans, id, tx, ty, tz, rx, ry, rz )
{
    AIVariable obj = table.getAt(this->objetos(), id);
    if ( (obj) )
    {
        tx = - tx;
        tz = - tz;
        rx = 180.0f + rx;
        ry = - ry;
        rz = 180.0f - rz;
        tx = tx * this->factorX();
        ty = ty * this->factorY();
        object.setTranslation(obj, tx, ty, tz, object.kGlobalSpace);
        object.resetRotation(obj, object.kGlobalSpace);
        object.rotate(obj, 0.0f, 0.0f, rz, object.kLocalSpace);
        object.rotate(obj, 0.0f, ry, 0.0f, object.kLocalSpace);
        object.rotate(obj, rx, 0.0f, 0.0f, object.kLocalSpace);
    }
}
S3DX_END_HANDLER( )
//------------------------------------------------------------------------------
