//-----------------------------------------------------------------------------
#ifndef __S3DClient_Wrapper_h__
#define __S3DClient_Wrapper_h__
//-----------------------------------------------------------------------------

//-----------------------------------------------------------------------------
//  Constants
//-----------------------------------------------------------------------------

#define S3DClientOptions_PosX			                0x00000001
#define S3DClientOptions_PosY		                    0x00000002
#define S3DClientOptions_Width                          0x00000004
#define S3DClientOptions_Height                         0x00000008
#define S3DClientOptions_AllowFullScreen                0x00000010
#define S3DClientOptions_ForceFailsafe 	                0x00000020
#define S3DClientOptions_AppAntiAliasingLevel           0x00000100
#define S3DClientOptions_AppDynamicShadowsLevel         0x00000200
#define S3DClientOptions_AppPostRenderingEffectsLevel   0x00000400
#define S3DClientOptions_AppReflectionLevel             0x00000800

#define S3DClient_Type_Embedded	                        0
#define S3DClient_Type_StandAlone                       1

#define S3DClient_TouchStatus_None                      0
#define S3DClient_TouchStatus_Began                     1
#define S3DClient_TouchStatus_Moved                     2
#define S3DClient_TouchStatus_Stationary                3
#define S3DClient_TouchStatus_Ended                     4
#define S3DClient_TouchStatus_Cancelled                 5

//-----------------------------------------------------------------------------
//  Callbacks
//-----------------------------------------------------------------------------
typedef void ( * S3DClient_OpenURLCallback )            ( const char *_pURL, const char *_pTarget, void *_pUserData ) ;
typedef void ( * S3DClient_EventHookCallback )          ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData ) ;
    
//-----------------------------------------------------------------------------
//  Functions
//-----------------------------------------------------------------------------
extern "C" bool             S3DClient_LoadDLL                       ( ) ;
extern "C" void             S3DClient_FreeDLL                       ( ) ;

extern "C" bool             S3DClient_Init                          ( const char * _pWorkPath ) ;
extern "C" void             S3DClient_LoadPack                      ( const char * _pLoadingPackPath, const char *_pPackPath, const char *_pConfigURI   ) ;
extern "C" void             S3DClient_DisplayOption                 ( const char * _pOptionPackPath ) ;
extern "C" void             S3DClient_DisplayAbout                  ( const char * _pOptionPackPath ) ;
extern "C" bool             S3DClient_RunOneFrame			        ( ) ;
extern "C" void             S3DClient_Pause                         ( bool _bPause ) ;
extern "C" void             S3DClient_Shutdown                      ( ) ;
extern "C" bool             S3DClient_Stopped                       ( ) ;
extern "C" bool             S3DClient_IsFullScreen                  ( ) ;

extern "C" void             S3DClient_SetClientType		            ( int _iClientType  ) ;     // S3DClient_Type_StandAlone will manage HTTP session, S3DClient_Type_Embedded not
extern "C" void             S3DClient_SetGraphicContainer	        ( void * _pGraphicContainer , int _iLeft, int _iTop, int _iRight, int _iBottom ) ; // _pGraphicContainer is handle of window
extern "C" void             S3DClient_SetInputContainer		        ( void * _pInputContainer   , int _iLeft, int _iTop, int _iRight, int _iBottom ) ; // _pGraphicContainer is handle of _pInputContainer
extern "C" void             S3DClient_SetOption                     ( unsigned long _iOption, unsigned long  _iValue ) ;
extern "C" void             S3DClient_SetFullscreen                 ( bool _bFullscreen ) ;

extern "C" void             S3DClient_CallHUDAction                 ( const char * _pCommand, unsigned char _iArgumentCount, const char ** _pArguments ) ;
extern "C" void             S3DClient_SetOpenURLCallback            ( S3DClient_OpenURLCallback _pCallback, void *_pUserData ) ;

extern "C" bool             S3DClient_InstallCurrentUserEventHook   ( const char * _pAIModel, const char * _pHandler, S3DClient_EventHookCallback _pCallback, void *_pUserData ) ;
extern "C" void             S3DClient_UninstallCurrentUserEventHook ( const char * _pAIModel, const char * _pHandler ) ;
extern "C" bool             S3DClient_SendEventToCurrentUser        ( const char * _pAIModel, const char * _pHandler, unsigned char _iArgumentCount, const void * _pArguments ) ;

extern "C" unsigned int     S3DClient_GetPixelMapHandle             ( const char         *_pName   ) ;
extern "C" bool             S3DClient_LockPixelMap                  ( const unsigned int  _iHandle ) ;
extern "C" unsigned int     S3DClient_GetPixelMapWidth              ( const unsigned int  _iHandle ) ;
extern "C" unsigned int     S3DClient_GetPixelMapHeight             ( const unsigned int  _iHandle ) ;
extern "C" void		        S3DClient_GetPixelMapPixel              ( const unsigned int  _iHandle, unsigned int _iX, unsigned int _iY, unsigned char * _pRed, unsigned char * _pGreen, unsigned char * _pBlue, unsigned char * _pAlpha ) ;
extern "C" void  	        S3DClient_SetPixelMapPixel              ( const unsigned int  _iHandle, unsigned int _iX, unsigned int _iY, unsigned char   _iRed, unsigned char   _iGreen, unsigned char   _iBlue, unsigned char   _iAlpha ) ;
extern "C" void             S3DClient_UnlockPixelMap                ( const unsigned int  _iHandle ) ;

extern "C" void             S3DClient_iPhone_SetViewportRotation    ( int _iAngle ) ;
extern "C" int              S3DClient_iPhone_GetViewportRotation    ( ) ;
extern "C" bool             S3DClient_iPhone_IsMultiTouchEnabled    ( ) ;
extern "C" void             S3DClient_iPhone_OnMouseMoved           ( float _x, float _y ) ;
extern "C" void             S3DClient_iPhone_OnMouseButtonPressed   ( ) ;
extern "C" void             S3DClient_iPhone_OnMouseButtonReleased  ( ) ;
extern "C" void             S3DClient_iPhone_OnDeviceMoved          ( float _x, float _y, float _z ) ;
extern "C" void             S3DClient_iPhone_OnTouchesChanged       ( int _iS0, int _iTC0, float _fX0, float _fY0, 
                                                                      int _iS1, int _iTC1, float _fX1, float _fY1, 
                                                                      int _iS2, int _iTC2, float _fX2, float _fY2 ) ;

//-----------------------------------------------------------------------------
#endif
//-----------------------------------------------------------------------------
