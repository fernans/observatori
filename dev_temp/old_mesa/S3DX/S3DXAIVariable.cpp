//-----------------------------------------------------------------------------
#include "S3DXAIVariable.h"
//-----------------------------------------------------------------------------
namespace S3DX
//-----------------------------------------------------------------------------
{
    //-------------------------------------------------------------------------
    //  Constructor / Destructor
    //-------------------------------------------------------------------------

    AIVariable::AIVariable ( )
    {
        iType           = (uint8)eTypeUnknown ;
        iUnknownValue   = 0 ;
    }

    //-------------------------------------------------------------------------

    AIVariable::~AIVariable ( )
    {
        iType           = (uint8)eTypeUnknown ;
        iUnknownValue   = 0 ;        
    }

    //-------------------------------------------------------------------------
    //  Accessors
    //-------------------------------------------------------------------------

    AIVariable::Type AIVariable::GetType ( ) const
    {
        return (Type)iType ;
    }

    //-------------------------------------------------------------------------

    bool AIVariable::GetBooleanValue ( ) const
    {
        return bBooleanValue ;
    }

    //-------------------------------------------------------------------------

    float AIVariable::GetNumberValue ( ) const
    {
        return fNumberValue ;
    }

    //-------------------------------------------------------------------------

    const char *AIVariable::GetStringValue ( ) const
    {
        return pStringValue ;
    }

    //-------------------------------------------------------------------------

    void AIVariable::SetType ( const Type _eType )
    {
        iType = (uint8)_eType ;
    }

    //-------------------------------------------------------------------------

    void AIVariable::SetBooleanValue ( const bool _bValue )
    {
        SetType       ( eTypeBoolean ) ;
        bBooleanValue = _bValue ;
    }

    //-------------------------------------------------------------------------

    void AIVariable::SetNumberValue ( const float _fValue )
    {
        SetType       ( eTypeNumber ) ;
        fNumberValue = _fValue ;
    }

    //-------------------------------------------------------------------------

    void AIVariable::SetStringValue ( const char *_pValue )
    {
        SetType       ( eTypeString ) ;
        pStringValue = _pValue ;
    }
}
//-----------------------------------------------------------------------------
