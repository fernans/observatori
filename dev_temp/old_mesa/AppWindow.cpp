#include "AppWindow.h"

#include "newShiva/Sources/S3DClient_Wrapper.h"
#include "newShiva/Sources/S3DX/S3DXAIVariable.h"
//#include "S3DClient/S3DClient_Wrapper.h"
//#include "S3DX/S3DXAIVariable.h"



#include <stdio.h>
#include <stdlib.h>

#include <AR/gsub.h>
#include <AR/video.h>
#include <AR/param.h>
#include <AR/ar.h>

#include <math/umatrix.h>
#include <math/matrix4.h>

#define FULLSCREEN_W 1360
#define FULLSCREEN_H  768


/**************************************************  GENERAL ********************************************/

AppWindow::AppWindow(const char* label=0) : Fl_Window(320,90,label),
    btExit(240,60,40,20,"Exit"),
    btFullscreen(220,10,90,20,"FullScreen")
{
    InitFLTK();
    InitShiva();
    InitAR();
    Fl::add_timeout(1.0, callback, this);
}

AppWindow::~AppWindow() {
    EndShiva();
    EndAR();
}

/***********************************************  FLTK  **********************************************/
void AppWindow::InitFLTK() {
    btFullscreen.callback(btFullscreen_callback,this);
    btExit.callback(btExit_callback,this);
    end();
    this->make_current();
}

/***********************************************  SHIVA **********************************************/


void AppWindow::InitShiva() {
//    if ( S3DClient_LoadDLL ( ) ) {
        if (S3DClient_Init ( "." )) {
            S3DClient_SetFullscreen( false ) ;
            S3DClient_SetClientType( S3DClient_Type_StandAlone ) ;
            //S3DClient_InstallCurrentUserEventHook( "TEST_SDK", "onMouseMove", MyMouseMoveCallback, NULL );
            //S3DClient_LoadPack( NULL, NULL, NULL );
            S3DClient_LoadPack( "file://S3DStartup.stk","file://main.stk", NULL); // "file://TEST_SDK.stk", NULL);
            std::cout << "Shiva DLL instalada\n";
            S3DClient_SetGraphicContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
            S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
			S3DClient_InstallCurrentUserEventHook( "aiMain", "onQuit", MyQuitCallback, this );
			S3DClient_InstallCurrentUserEventHook( "aiMain", "onInit", MyInitCallback, this );
        } else std::cout << "Error shivaINIT\n";
 //   } else std::cout << "Error shivaDLL\n";
}

void AppWindow::EndShiva() {
    // -SHIVA- desinstalar DLL
    S3DClient_Shutdown  ( ) ;
    //S3DClient_FreeDLL   ( ) ;
}

void AppWindow::SetFullscreenShiva() {
    S3DClient_SetFullscreen( false ) ;
    S3DClient_SetGraphicContainer( NULL, 0,0, FULLSCREEN_W, FULLSCREEN_H);
    //S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W, FULLSCREEN_H);
}

void AppWindow::MyQuitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
    //if ( _pArguments && ( _iArgumentCount == 10 ) )
    //const S3DX::AIVariable *pVariables = (const S3DX::AIVariable *)_pArguments ;
    //((AppWindow*)_pUserData);
    //AppWindow* THIS=((AppWindow*)_pUserData);
    S3DClient_SetFullscreen( false ) ;
    S3DClient_SetGraphicContainer( NULL, 0,0, 680, 383); //half
}

void AppWindow::MyInitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
   std::cout << "INIT Callback";
}

void AppWindow::PaintShiva()
{
    //HWND hWnd=(HWND)this->Shiva->GetHWND();
    //wxRect area=this->Shiva->GetRect();
    //S3DClient_SetGraphicContainer( hWnd,area.x,area.y,area.x+area.width,area.y+area.height) ;
    //S3DClient_SetInputContainer  ( hWnd,area.x,area.y,area.x+area.width,area.y+area.height) ;
    S3DClient_RunOneFrame();
    //event.Skip(true);
}



/***********************************************  AR TOOLKIT **********************************************/


void AppWindow::InitAR()
{
    //////////////////////////////////// config
    char *vconf = "Data/camera.xml";
    char *cparam_name    = "Data/camera_para.dat";
    int patt_num = _PATT_NUM_;

    char *patt_name[]    = {
        "Data/number1.pat.txt",
        "Data/number2.pat.txt",
        "Data/number3.pat.txt",
        "Data/number4.pat.txt",
        "Data/number5.pat.txt",
        "Data/number6.pat.txt",
        "Data/number7.pat.txt",
        "Data/number8.pat.txt"
        }; //"Data/patt.hiro";
    thresh=100;
    conf=0.4;


    ///////////////////////////////////////////////

    ARParam  cparam;
    ARParam  wparam;

    /* open the video path */
    if( arVideoOpen( vconf ) < 0 ) exit(0);

    /* find the size of the window */
    if( arVideoInqSize(&xsize, &ysize) < 0 ) exit(0);
    printf("Image size (x,y) = (%d,%d)\n", xsize, ysize);

    /* set the initial camera parameters */
    if( arParamLoad(cparam_name, 1, &wparam) < 0 )
	{
        printf("Camera parameter load error !!\n");
        exit(0);
    }
    arParamChangeSize( &wparam, xsize, ysize, &cparam );
    arInitCparam( &cparam );
    printf("*** Camera Parameter ***\n");
    arParamDisp( &cparam );

    for (int i=0;i<patt_num;i++)
    if( (patt_id[i]=arLoadPatt(patt_name[i])) < 0 )
	{
        printf("pattern load error !!\n");
        exit(0);
    }

    for (int i=0;i<patt_num;i++) encontrado[i]=false;

    arVideoCapStart();
}


void AppWindow::UpdateAR() {
    ARUint8         *dataPtr;
    ARMarkerInfo    *marker_info;
    int             marker_num;
    int             j, k;
    int             patt_detected;
    int             markIndex[_PATT_NUM_];

    /* grab a vide frame */
    if( (dataPtr = (ARUint8 *)arVideoGetImage()) == NULL ) {
        return; // no hacer nada, esperar a siguiente intervalo para tomar imagen
    }
    ////////// TENEMOS IMAGEN

    /* detect the markers in the video frame */
    if( arDetectMarker(dataPtr, thresh, &marker_info, &marker_num) < 0 ) {
        EndAR();
        exit(0); // si ARToolkit falla, nos salimos del todo
    }
    //arDetectMarkerLite(dataPtr, thresh, &marker_info, &marker_num); //dataPtr


    // ----------------- MANDAR IMAGEN A SHIVA -------------------
    unsigned int h;
    unsigned char r,g,b,a;
    ARUint8  *img=dataPtr;
    h=S3DClient_GetPixelMapHandle("pmFondo");
    if (h>0)
	{
        S3DClient_LockPixelMap(h);
        for (int y=0;y<ysize;y++)
            for (int x=(xsize-1);x>=0;x--)
			{
				a=255;
                b=img[0];
                g=img[1];
                r=img[2];

                S3DClient_SetPixelMapPixel(h,x,y,r,g,b,a);
                img+=4;
            }
        S3DClient_UnlockPixelMap(h);
    }

    /////////// IR PIDIENDO SIGUIENTE FRAME
    arVideoCapNext();

    // USAR LAS (8) MARCAS ENCONTRADAS

    for (k=0;k<_PATT_NUM_;k++) markIndex[k]=-1;
    // buscamos entre los markers encontrados (los de maxima confidence) (y nos quedamos su indice)
    for (j = 0; j < marker_num; j++ )
    {
        k=marker_info[j].id;
        if (markIndex[k]==-1)
        {
            markIndex[k]=j;
        }
        else if (marker_info[j].cf>=conf && marker_info[j].cf>marker_info[markIndex[k]].cf)
        {
            markIndex[k]=j;
        }
    }

    for (k=0;k<_PATT_NUM_;k++) { //para cada posible marca

        if( markIndex[k]!=-1) // si visible (encontrado)
        {
            //std::cout << "Marcador #" << markIndex[k] << " ID:" <<  marker_info[markIndex[k]].id << " PROB:" << marker_info[markIndex[k]].cf << std::endl;
            //std::cout << "X:" << marker_info[markIndex[k]].pos[0] << std::endl;
            //std::cout << "Y:" << marker_info[markIndex[k]].pos[1] << std::endl;

            double patt_center[2];        //centro(2d) donde a encontrado el patrón
            patt_detected=marker_info[markIndex[k]].id;

            /* get the transformation between the marker and the real camera */
            if (encontrado[k]) {
                arGetTransMatCont(&marker_info[markIndex[k]], patt_trans[k], patt_center, 0.8, patt_trans[k]);
            } else {
                arGetTransMat(&marker_info[markIndex[k]], patt_center, 0.8, patt_trans[k]);
            }


            // Informar de APARECER
            if (!encontrado[k]) {
                S3DX::AIVariable aArguments[1] ;
                aArguments[0].SetNumberValue( patt_detected+1 );
                S3DClient_SendEventToCurrentUser("aiMain","onSetId",1,(const void *)aArguments);
                std::cout << "aiMain.onSetId (" << (patt_detected+1) << ")" << std::endl;
            }

            //pasar matriz AR (3x4) a completa (4x4)
            double mat[16];
            for (int i=0;i<3;i++)
                for (int j=0;j<4;j++)
                    mat[4*j+i]=patt_trans[k][i][j];
            for (int i=0;i<3;i++)
				mat[4*i+3]=0;  //5 ?¿
            mat[4*3+3]=1;

            Matrix *inmat=new Matrix(mat);
            UnMatrix unmat=inmat->unmatrix();

			double posX1 = marker_info[k].pos[0];
			double posY1 = marker_info[k].pos[1];

            // de camara (0..640, 0.480) a universales (-1..0..1, -1..0..1)
            posX1=((posX1/xsize)*2)-1;
            posY1=((posY1/ysize)*2)-1;

			//std::cout << "XX:" << posX1 << std::endl;
			//std::cout << "YY:" << posY1 << std::endl;

            S3DX::AIVariable aArgumentsP [7] ;
            aArgumentsP[0].SetNumberValue( patt_detected+1 );
			aArgumentsP[1].SetNumberValue( posX1 );
			aArgumentsP[2].SetNumberValue( posY1 );
            //aArgumentsP[0].SetNumberValue( unmat[U_TRANSX]);
            //aArgumentsP[1].SetNumberValue( unmat[U_TRANSY]);
            aArgumentsP[3].SetNumberValue( unmat[U_TRANSZ]);
            aArgumentsP[4].SetNumberValue( unmat[U_ROTATEX]*M_DEG_PI);
            aArgumentsP[5].SetNumberValue( unmat[U_ROTATEY]*M_DEG_PI);
            aArgumentsP[6].SetNumberValue( unmat[U_ROTATEZ]*M_DEG_PI);

            S3DClient_SendEventToCurrentUser("aiMain","onSetTrans",7,(const void *)aArgumentsP);
            std::cout << "aiMain.onSetTrans (" << (patt_detected+1) << ") X:" << posX1 <<" Y:" << posY1<< std::endl;

            encontrado[k]=true;
        } else {
            if (encontrado[k]) { // se veia antes, pero ya no
                // Informar de DES-APARECER
                S3DX::AIVariable aArguments[1] ;
                aArguments[0].SetNumberValue( k+1 );
                S3DClient_SendEventToCurrentUser("aiMain","onOutId",1,(const void *)aArguments);
                std::cout << "aiMain.onOutId (" << (k+1) << ")" << std::endl;
            }
            encontrado[k]=false;
        }
    }  // FIN - para cada posible marca
    std::cout << std::endl;
}

void AppWindow::EndAR()
{
    arVideoCapStop();
    arVideoClose();
}
