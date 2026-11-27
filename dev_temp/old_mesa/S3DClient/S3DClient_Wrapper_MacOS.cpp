//-----------------------------------------------------------------------------
#include "S3DClient_Wrapper.h"
//-----------------------------------------------------------------------------
#include <Carbon/Carbon.h>
#include <dlfcn.h>
//-----------------------------------------------------------------------------


//-----------------------------------------------------------------------------
//  Entry points definition
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
typedef bool            ( *PFNS3DCLIENTINITPROC                            ) ( const char * ) ;
typedef void            ( *PFNS3DCLIENTLOADPACKPROC                        ) ( const char *, const char *, const char * ) ;
typedef void            ( *PFNS3DCLIENTDISPLAYOPTIONPROC                   ) ( const char * ) ;
typedef void            ( *PFNS3DCLIENTDISPLAYABOUTPROC                    ) ( const char * ) ;
typedef bool            ( *PFNS3DCLIENTRUNONEFRAMEPROC                     ) ( ) ;
typedef void            ( *PFNS3DCLIENTPAUSEPROC                           ) ( bool ) ;
typedef void            ( *PFNS3DCLIENTSHUTDOWNPROC                        ) ( ) ;
typedef bool            ( *PFNS3DCLIENTSTOPPEDPROC                         ) ( ) ;
typedef bool            ( *PFNS3DCLIENTISFULLSCREENPROC                    ) ( ) ;
typedef void            ( *PFNS3DCLIENTSETCLIENTTYPEPROC                   ) ( int ) ;
typedef void            ( *PFNS3DCLIENTSETGRAPHICCONTAINERPROC             ) ( void *, int, int, int, int ) ;
typedef void            ( *PFNS3DCLIENTSETINPUTCONTAINERPROC               ) ( void *, int, int, int, int ) ;
typedef void            ( *PFNS3DCLIENTSETOPTIONPROC                       ) ( unsigned long, unsigned long ) ;
typedef void            ( *PFNS3DCLIENTSETFULLSCREENPROC                   ) ( bool ) ;
typedef void            ( *PFNS3DCLIENTCALLHUDACTIONPROC                   ) ( const char *, unsigned char, const char ** ) ;
typedef void            ( *PFNS3DCLIENTSETOPENURLCALLBACKPROC              ) ( void ( * ) ( const char *, const char *, void * ), void * ) ;
typedef bool            ( *PFNS3DCLIENTINSTALLCURRENTUSEREVENTHOOKPROC     ) ( const char *, const char *, void ( * ) ( unsigned char, const void *, void * ), void * ) ;
typedef void            ( *PFNS3DCLIENTUNINSTALLCURRENTUSEREVENTHOOKPROC   ) ( const char *, const char * ) ;
typedef bool            ( *PFNS3DCLIENTSENDEVENTTOCURRENTUSERPROC          ) ( const char *, const char *, unsigned char, const void * ) ;
typedef unsigned int    ( *PFNS3DCLIENTGETPIXELMAPHANDLEPROC               ) ( const char * ) ;
typedef bool            ( *PFNS3DCLIENTLOCKPIXELMAPPROC                    ) ( const unsigned int ) ;
typedef unsigned int    ( *PFNS3DCLIENTGETPIXELMAPWIDTHPROC                ) ( const unsigned int ) ;
typedef unsigned int    ( *PFNS3DCLIENTGETPIXELMAPHEIGHTPROC               ) ( const unsigned int ) ;
typedef void		    ( *PFNS3DCLIENTGETPIXELMAPPIXELPROC                ) ( const unsigned int, unsigned int, unsigned int, unsigned char *, unsigned char *, unsigned char *, unsigned char * ) ;
typedef void  	        ( *PFNS3DCLIENTSETPIXELMAPPIXELPROC                ) ( const unsigned int, unsigned int, unsigned int, unsigned char  , unsigned char  , unsigned char  , unsigned char   ) ;
typedef void            ( *PFNS3DCLIENTUNLOCKPIXELMAPPROC                  ) ( const unsigned int ) ;
//-----------------------------------------------------------------------------
static PFNS3DCLIENTINITPROC                            pfn_S3DClient_Init                          = NULL ;
static PFNS3DCLIENTLOADPACKPROC                        pfn_S3DClient_LoadPack                      = NULL ;
static PFNS3DCLIENTDISPLAYOPTIONPROC                   pfn_S3DClient_DisplayOption                 = NULL ;
static PFNS3DCLIENTDISPLAYABOUTPROC                    pfn_S3DClient_DisplayAbout                  = NULL ;
static PFNS3DCLIENTRUNONEFRAMEPROC                     pfn_S3DClient_RunOneFrame                   = NULL ;
static PFNS3DCLIENTPAUSEPROC                           pfn_S3DClient_Pause                         = NULL ;
static PFNS3DCLIENTSHUTDOWNPROC                        pfn_S3DClient_Shutdown                      = NULL ;
static PFNS3DCLIENTSTOPPEDPROC                         pfn_S3DClient_Stopped                       = NULL ;
static PFNS3DCLIENTISFULLSCREENPROC                    pfn_S3DClient_IsFullScreen                  = NULL ;
static PFNS3DCLIENTSETCLIENTTYPEPROC                   pfn_S3DClient_SetClientType                 = NULL ;
static PFNS3DCLIENTSETGRAPHICCONTAINERPROC             pfn_S3DClient_SetGraphicContainer           = NULL ;
static PFNS3DCLIENTSETINPUTCONTAINERPROC               pfn_S3DClient_SetInputContainer             = NULL ;
static PFNS3DCLIENTSETOPTIONPROC                       pfn_S3DClient_SetOption                     = NULL ;
static PFNS3DCLIENTSETFULLSCREENPROC                   pfn_S3DClient_SetFullscreen                 = NULL ;
static PFNS3DCLIENTCALLHUDACTIONPROC                   pfn_S3DClient_CallHUDAction                 = NULL ;
static PFNS3DCLIENTSETOPENURLCALLBACKPROC              pfn_S3DClient_SetOpenURLCallback            = NULL ;
static PFNS3DCLIENTINSTALLCURRENTUSEREVENTHOOKPROC     pfn_S3DClient_InstallCurrentUserEventHook   = NULL ;
static PFNS3DCLIENTUNINSTALLCURRENTUSEREVENTHOOKPROC   pfn_S3DClient_UninstallCurrentUserEventHook = NULL ;
static PFNS3DCLIENTSENDEVENTTOCURRENTUSERPROC          pfn_S3DClient_SendEventToCurrentUser        = NULL ;
static PFNS3DCLIENTGETPIXELMAPHANDLEPROC               pfn_S3DClient_GetPixelMapHandle             = NULL ;
static PFNS3DCLIENTLOCKPIXELMAPPROC                    pfn_S3DClient_LockPixelMap                  = NULL ;
static PFNS3DCLIENTGETPIXELMAPWIDTHPROC                pfn_S3DClient_GetPixelMapWidth              = NULL ;
static PFNS3DCLIENTGETPIXELMAPHEIGHTPROC               pfn_S3DClient_GetPixelMapHeight             = NULL ;
static PFNS3DCLIENTGETPIXELMAPPIXELPROC                pfn_S3DClient_GetPixelMapPixel              = NULL ;
static PFNS3DCLIENTSETPIXELMAPPIXELPROC                pfn_S3DClient_SetPixelMapPixel              = NULL ;
static PFNS3DCLIENTUNLOCKPIXELMAPPROC                  pfn_S3DClient_UnlockPixelMap                = NULL ;
//-----------------------------------------------------------------------------


//-----------------------------------------------------------------------------
//  DLL loading API
//-----------------------------------------------------------------------------
static void *hS3DClientDLL = NULL ;
//-----------------------------------------------------------------------------

bool S3DClient_LoadDLL ( )
{
    if ( hS3DClientDLL )
    {
        return true ; // DLL already loaded.
    }
    
    // Get bundled DLL
    //
    CFBundleRef pMainBundle   = CFBundleGetMainBundle   ( ) ;
    CFURLRef    pS3DClientURL = CFBundleCopyResourceURL ( pMainBundle, CFSTR("S3DClient"), CFSTR("dylib"), NULL ) ;
    CFStringRef pS3DClientCF  = CFURLGetString          ( pS3DClientURL ) ;
    char        aS3DClientC   [ 2048 ] ;
    
    if ( CFStringGetCString ( pS3DClientCF, aS3DClientC, 2048, kCFStringEncodingASCII ) )
    {
        hS3DClientDLL = dlopen ( aS3DClientC + sizeof( "file://localhost" ) - 1, RTLD_NOW ) ;

        if ( hS3DClientDLL )
        {
            pfn_S3DClient_Init                          = (PFNS3DCLIENTINITPROC                         )dlsym ( hS3DClientDLL, "S3DClient_Init"                         ) ;
            pfn_S3DClient_LoadPack                      = (PFNS3DCLIENTLOADPACKPROC                     )dlsym ( hS3DClientDLL, "S3DClient_LoadPack"                     ) ;
            pfn_S3DClient_DisplayOption                 = (PFNS3DCLIENTDISPLAYOPTIONPROC                )dlsym ( hS3DClientDLL, "S3DClient_DisplayOption"                ) ;
            pfn_S3DClient_DisplayAbout                  = (PFNS3DCLIENTDISPLAYABOUTPROC                 )dlsym ( hS3DClientDLL, "S3DClient_DisplayAbout"                 ) ;
            pfn_S3DClient_RunOneFrame                   = (PFNS3DCLIENTRUNONEFRAMEPROC                  )dlsym ( hS3DClientDLL, "S3DClient_RunOneFrame"                  ) ;
            pfn_S3DClient_Pause                         = (PFNS3DCLIENTPAUSEPROC                        )dlsym ( hS3DClientDLL, "S3DClient_Pause"                        ) ;
            pfn_S3DClient_Shutdown                      = (PFNS3DCLIENTSHUTDOWNPROC                     )dlsym ( hS3DClientDLL, "S3DClient_Shutdown"                     ) ;
            pfn_S3DClient_Stopped                       = (PFNS3DCLIENTSTOPPEDPROC                      )dlsym ( hS3DClientDLL, "S3DClient_Stopped"                      ) ;
            pfn_S3DClient_IsFullScreen                  = (PFNS3DCLIENTISFULLSCREENPROC                 )dlsym ( hS3DClientDLL, "S3DClient_IsFullScreen"                 ) ;
            pfn_S3DClient_SetClientType                 = (PFNS3DCLIENTSETCLIENTTYPEPROC                )dlsym ( hS3DClientDLL, "S3DClient_SetClientType"                ) ;
            pfn_S3DClient_SetGraphicContainer           = (PFNS3DCLIENTSETGRAPHICCONTAINERPROC          )dlsym ( hS3DClientDLL, "S3DClient_SetGraphicContainer"          ) ;
            pfn_S3DClient_SetInputContainer             = (PFNS3DCLIENTSETINPUTCONTAINERPROC            )dlsym ( hS3DClientDLL, "S3DClient_SetInputContainer"            ) ;
            pfn_S3DClient_SetOption                     = (PFNS3DCLIENTSETOPTIONPROC                    )dlsym ( hS3DClientDLL, "S3DClient_SetOption"                    ) ;
            pfn_S3DClient_SetFullscreen                 = (PFNS3DCLIENTSETFULLSCREENPROC                )dlsym ( hS3DClientDLL, "S3DClient_SetFullscreen"                ) ;
            pfn_S3DClient_CallHUDAction                 = (PFNS3DCLIENTCALLHUDACTIONPROC                )dlsym ( hS3DClientDLL, "S3DClient_CallHUDAction"                ) ;
            pfn_S3DClient_SetOpenURLCallback            = (PFNS3DCLIENTSETOPENURLCALLBACKPROC           )dlsym ( hS3DClientDLL, "S3DClient_SetOpenURLCallback"           ) ;
            pfn_S3DClient_InstallCurrentUserEventHook   = (PFNS3DCLIENTINSTALLCURRENTUSEREVENTHOOKPROC  )dlsym ( hS3DClientDLL, "S3DClient_InstallCurrentUserEventHook"  ) ;
            pfn_S3DClient_UninstallCurrentUserEventHook = (PFNS3DCLIENTUNINSTALLCURRENTUSEREVENTHOOKPROC)dlsym ( hS3DClientDLL, "S3DClient_UninstallCurrentUserEventHook") ;
            pfn_S3DClient_SendEventToCurrentUser        = (PFNS3DCLIENTSENDEVENTTOCURRENTUSERPROC       )dlsym ( hS3DClientDLL, "S3DClient_SendEventToCurrentUser"       ) ;
            pfn_S3DClient_GetPixelMapHandle             = (PFNS3DCLIENTGETPIXELMAPHANDLEPROC            )dlsym ( hS3DClientDLL, "S3DClient_GetPixelMapHandle"            ) ;
            pfn_S3DClient_LockPixelMap                  = (PFNS3DCLIENTLOCKPIXELMAPPROC                 )dlsym ( hS3DClientDLL, "S3DClient_LockPixelMap"                 ) ;
            pfn_S3DClient_GetPixelMapWidth              = (PFNS3DCLIENTGETPIXELMAPWIDTHPROC             )dlsym ( hS3DClientDLL, "S3DClient_GetPixelMapWidth"             ) ;
            pfn_S3DClient_GetPixelMapHeight             = (PFNS3DCLIENTGETPIXELMAPHEIGHTPROC            )dlsym ( hS3DClientDLL, "S3DClient_GetPixelMapHeight"            ) ;
            pfn_S3DClient_GetPixelMapPixel              = (PFNS3DCLIENTGETPIXELMAPPIXELPROC             )dlsym ( hS3DClientDLL, "S3DClient_GetPixelMapPixel"             ) ;
            pfn_S3DClient_SetPixelMapPixel              = (PFNS3DCLIENTSETPIXELMAPPIXELPROC             )dlsym ( hS3DClientDLL, "S3DClient_SetPixelMapPixel"             ) ;
            pfn_S3DClient_UnlockPixelMap                = (PFNS3DCLIENTUNLOCKPIXELMAPPROC               )dlsym ( hS3DClientDLL, "S3DClient_UnlockPixelMap"               ) ;

            return true ;
        }
    }

    return false ; // DLL not found
}

//-----------------------------------------------------------------------------

void S3DClient_FreeDLL ( )
{
    if ( hS3DClientDLL )
    {
        pfn_S3DClient_Init                          = NULL ;
        pfn_S3DClient_LoadPack                      = NULL ;
        pfn_S3DClient_DisplayOption                 = NULL ;
        pfn_S3DClient_DisplayAbout                  = NULL ;
        pfn_S3DClient_RunOneFrame                   = NULL ;
        pfn_S3DClient_Pause                         = NULL ;
        pfn_S3DClient_Shutdown                      = NULL ;
        pfn_S3DClient_Stopped                       = NULL ;
        pfn_S3DClient_IsFullScreen                  = NULL ;
        pfn_S3DClient_SetClientType                 = NULL ;
        pfn_S3DClient_SetGraphicContainer           = NULL ;
        pfn_S3DClient_SetInputContainer             = NULL ;
        pfn_S3DClient_SetOption                     = NULL ;
        pfn_S3DClient_SetFullscreen                 = NULL ;
        pfn_S3DClient_CallHUDAction                 = NULL ;
        pfn_S3DClient_SetOpenURLCallback            = NULL ;
        pfn_S3DClient_InstallCurrentUserEventHook   = NULL ;
        pfn_S3DClient_UninstallCurrentUserEventHook = NULL ;
        pfn_S3DClient_SendEventToCurrentUser        = NULL ;
        pfn_S3DClient_GetPixelMapHandle             = NULL ;
        pfn_S3DClient_LockPixelMap                  = NULL ;
        pfn_S3DClient_GetPixelMapWidth              = NULL ;
        pfn_S3DClient_GetPixelMapHeight             = NULL ;
        pfn_S3DClient_GetPixelMapPixel              = NULL ;
        pfn_S3DClient_SetPixelMapPixel              = NULL ;
        pfn_S3DClient_UnlockPixelMap                = NULL ;

        dlclose ( hS3DClientDLL ) ;
        hS3DClientDLL = NULL ;
    }
}


//-----------------------------------------------------------------------------
//  API functions
//-----------------------------------------------------------------------------

bool S3DClient_Init ( const char * _pWorkPath ) 
{ 
    return pfn_S3DClient_Init ? pfn_S3DClient_Init ( _pWorkPath ) : false ;
}

//-----------------------------------------------------------------------------

void S3DClient_LoadPack ( const char *_pLoadingPackPath, const char *_pPackPath, const char *_pConfigURI )
{
    if ( pfn_S3DClient_LoadPack ) pfn_S3DClient_LoadPack ( _pLoadingPackPath, _pPackPath, _pConfigURI ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_DisplayOption ( const char * _pOptionPackPath )
{
    if ( pfn_S3DClient_DisplayOption ) pfn_S3DClient_DisplayOption ( _pOptionPackPath ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_DisplayAbout ( const char * _pOptionPackPath )
{
    if ( pfn_S3DClient_DisplayAbout ) pfn_S3DClient_DisplayAbout ( _pOptionPackPath ) ;
}

//-----------------------------------------------------------------------------

bool S3DClient_RunOneFrame ( )
{
    return pfn_S3DClient_RunOneFrame ? pfn_S3DClient_RunOneFrame ( ) : false ;
}

//-----------------------------------------------------------------------------

void S3DClient_Pause ( bool _bPause )
{
    if ( pfn_S3DClient_Pause ) pfn_S3DClient_Pause ( _bPause ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_Shutdown ( )
{
    if ( pfn_S3DClient_Shutdown ) pfn_S3DClient_Shutdown ( ) ;
}

//-----------------------------------------------------------------------------

bool S3DClient_Stopped ( )
{
    return pfn_S3DClient_Stopped ? pfn_S3DClient_Stopped ( ) : false ;
}

//-----------------------------------------------------------------------------

bool S3DClient_IsFullScreen ( )
{
    return pfn_S3DClient_IsFullScreen ? pfn_S3DClient_IsFullScreen ( ) : false ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetClientType ( int _iClientType )
{
    if ( pfn_S3DClient_SetClientType ) pfn_S3DClient_SetClientType ( _iClientType ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetGraphicContainer ( void * _pGraphicContainer , int _iLeft, int _iTop, int _iRight, int _iBottom )
{
    // Quartz uses a flipped basis Y axis
    //
    WindowRef   pWindow       = (WindowRef)_pGraphicContainer ;
    Rect        oWindowBounds ; GetWindowPortBounds ( pWindow, &oWindowBounds) ;
    int         iWindowHeight = oWindowBounds.bottom - oWindowBounds.top ;
    
    if ( pfn_S3DClient_SetGraphicContainer ) pfn_S3DClient_SetGraphicContainer ( _pGraphicContainer, _iLeft, iWindowHeight - _iBottom, _iRight, iWindowHeight - _iTop ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetInputContainer ( void * _pInputContainer , int _iLeft, int _iTop, int _iRight, int _iBottom )
{
    if ( pfn_S3DClient_SetInputContainer ) pfn_S3DClient_SetInputContainer ( _pInputContainer , _iLeft, _iTop, _iRight, _iBottom ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetOption ( unsigned long _iOption, unsigned long _iValue )
{
    if ( pfn_S3DClient_SetOption ) pfn_S3DClient_SetOption ( _iOption, _iValue ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetFullscreen ( bool _bFullscreen )
{
    if ( pfn_S3DClient_SetFullscreen ) pfn_S3DClient_SetFullscreen ( _bFullscreen ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_CallHUDAction ( const char * _pCommand, unsigned char _iArgumentCount, const char ** _pArguments )
{
    if ( pfn_S3DClient_CallHUDAction ) pfn_S3DClient_CallHUDAction ( _pCommand, _iArgumentCount, _pArguments ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetOpenURLCallback ( S3DClient_OpenURLCallback _pCallback, void *_pUserData )
{
    if ( pfn_S3DClient_SetOpenURLCallback ) pfn_S3DClient_SetOpenURLCallback ( _pCallback, _pUserData ) ;
}

//-----------------------------------------------------------------------------

bool S3DClient_InstallCurrentUserEventHook ( const char * _pAIModel, const char * _pHandler, S3DClient_EventHookCallback _pCallback, void *_pUserData )
{
    return pfn_S3DClient_InstallCurrentUserEventHook ? pfn_S3DClient_InstallCurrentUserEventHook ( _pAIModel, _pHandler, _pCallback, _pUserData ) : false ;
}

//-----------------------------------------------------------------------------

void S3DClient_UninstallCurrentUserEventHook ( const char * _pAIModel, const char * _pHandler )
{
    if ( pfn_S3DClient_UninstallCurrentUserEventHook ) pfn_S3DClient_UninstallCurrentUserEventHook ( _pAIModel, _pHandler ) ;
}

//-----------------------------------------------------------------------------

bool S3DClient_SendEventToCurrentUser ( const char * _pAIModel, const char * _pHandler, unsigned char _iArgumentCount, const void * _pArguments )
{
    return pfn_S3DClient_SendEventToCurrentUser ? pfn_S3DClient_SendEventToCurrentUser ( _pAIModel, _pHandler, _iArgumentCount, _pArguments ) : false ;
}

//-----------------------------------------------------------------------------

unsigned int S3DClient_GetPixelMapHandle ( const char *_pName )
{
    return pfn_S3DClient_GetPixelMapHandle ? pfn_S3DClient_GetPixelMapHandle ( _pName ) : 0 ;
}

//-----------------------------------------------------------------------------

bool S3DClient_LockPixelMap ( const unsigned int _iHandle )
{
    return pfn_S3DClient_LockPixelMap ? pfn_S3DClient_LockPixelMap ( _iHandle ) : false ;
}
 
//-----------------------------------------------------------------------------

unsigned int S3DClient_GetPixelMapWidth ( const unsigned int _iHandle )
{
    return pfn_S3DClient_GetPixelMapWidth ? pfn_S3DClient_GetPixelMapWidth ( _iHandle ) : 0 ;
}

//-----------------------------------------------------------------------------

unsigned int S3DClient_GetPixelMapHeight ( const unsigned int _iHandle )
{
    return pfn_S3DClient_GetPixelMapHeight ? pfn_S3DClient_GetPixelMapHeight ( _iHandle ) : 0 ;
}

//-----------------------------------------------------------------------------

void S3DClient_GetPixelMapPixel ( const unsigned int _iHandle, unsigned int _iX, unsigned int _iY, unsigned char * _pRed, unsigned char * _pGreen, unsigned char * _pBlue, unsigned char * _pAlpha )
{
    if ( pfn_S3DClient_GetPixelMapPixel ) pfn_S3DClient_GetPixelMapPixel ( _iHandle, _iX, _iY, _pRed, _pGreen, _pBlue, _pAlpha ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_SetPixelMapPixel ( const unsigned int _iHandle, unsigned int _iX, unsigned int _iY, unsigned char _iRed, unsigned char _iGreen, unsigned char _iBlue, unsigned char _iAlpha )
{
    if ( pfn_S3DClient_SetPixelMapPixel ) pfn_S3DClient_SetPixelMapPixel ( _iHandle, _iX, _iY, _iRed, _iGreen, _iBlue, _iAlpha ) ;
}

//-----------------------------------------------------------------------------

void S3DClient_UnlockPixelMap ( const unsigned int _iHandle )
{
    if ( pfn_S3DClient_UnlockPixelMap ) pfn_S3DClient_UnlockPixelMap ( _iHandle ) ;
}
