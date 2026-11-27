#ifndef __APPWINDOW_H__
#define __APPWINDOW_H__

#include <FL/Fl.H>
#include <FL/Fl_Window.H>
#include <FL/Fl_Box.H>
#include <FL/Fl_Int_Input.H>
#include <FL/Fl_Button.H>
#include <FL/Fl_Value_Slider.H>

#include <AR/ar.h>

#include <iostream>

#define TRACE(a) printf(a);printf("\n");

#define _PATT_NUM_ 8

class AppWindow : public Fl_Window {
  /////////////////////////////////////// FL_TK
  Fl_Button btExit;
  Fl_Button btFullscreen;

  static void btExit_callback(Fl_Widget*, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->hide();
  }

  static void btFullscreen_callback(Fl_Widget*, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->SetFullscreenShiva();
  }

  static void callback(void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->UpdateAR();
      THIS->PaintShiva();
      Fl::repeat_timeout(1/30, callback, v);
    }

 void InitFLTK();

  ////////////////////////////////////////// SHIVA
  void InitShiva();
  void EndShiva();
  void PaintShiva();
  void SetFullscreenShiva();
  static void MyQuitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MyInitCallback( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData);

  ///////////////////////////////////////// ARTOOLKIT

  int             thresh;
  float           conf;
  int             xsize, ysize;
  static const int          patt_width = 80;
  ARUint8       *imgB;

  int    patt_id[10];               //Id de nuestro patron a buscar
  bool   encontrado[_PATT_NUM_];     // si la etiqueta N fué encontrada en el ultimo frame
  double patt_trans[_PATT_NUM_][3][4];      //TMatrix

  void InitAR();
  void UpdateAR();
  void EndAR();

  ///////////////////////////////////// GENERAL
public:

  AppWindow(const char*);
  ~AppWindow();

};

#endif
