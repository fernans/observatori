//------------------------------------------------------------------------------
#include "aiMain.h"
//------------------------------------------------------------------------------
using namespace S3DX;
//------------------------------------------------------------------------------
S3DX_BEGIN_HANDLER_00( aiMain, onInit )
{
    application.setCurrentUserScene("main");
    for (AIVariable i = 0.0f ; i <= 10.0f ; i += 1)
    {
        AIVariable d = scene.createRuntimeObject(application.getCurrentUserScene(), "caja");
        table.add(this->objetos(), d);
        object.setVisible(d, false);
    }
    hud.setCursorVisible(application.getCurrentUser(), false);
    AIVariable fondo = application.getCurrentUserSceneTaggedObject("fondo");
    shape.overrideMeshMaterialEffectMap0(fondo, "pmFondo", shape.kMapTypePixelMap);
    hud.newTemplateInstance(application.getCurrentUser(), "adornos", "__");
}
S3DX_END_HANDLER( )
//------------------------------------------------------------------------------
