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

class AppWindow : public Fl_Window {
/*
  Fl_Int_Input intinput;
  Fl_Button copy_button;
  Fl_Slider slider;
  Fl_Button down_button;
  Fl_Button up_button;
  //*/

/*
  inline void copy_callback_i() {
    slider.value(atoi(intinput.value()));
  }
  static void copy_callback(Fl_Widget*, void* v) {
    ((AppWindow*)v)->copy_callback_i();
  }

  inline void down_callback_i() {
    slider.value(slider.value()-1);
    char temp[10];
    itoa((int)slider.value(),temp,10);
    intinput.value(temp);
  }
  static void down_callback(Fl_Widget*, void* v) {
    ((AppWindow*)v)->down_callback_i();
  }

  inline void up_callback_i() {
    slider.value(slider.value()+1);
    char temp[10];
    itoa((int)slider.value(),temp,10);
    intinput.value(temp);
  }
  static void up_callback(Fl_Widget*, void* v) {
    ((AppWindow*)v)->up_callback_i();
  }

  inline void slider_callback_i(Fl_Slider* slider) {
    char temp[10];
    itoa((int)slider->value(),temp,10);
    intinput.value(temp);
  }
  static void slider_callback(Fl_Widget* w, void* v) {
    ((AppWindow*)v)->slider_callback_i((Fl_Slider*)w);
  }

//*/
  /////////////////////////////////////// FL_TK
  Fl_Button btExit;
  Fl_Button btFullscreen;
  Fl_Value_Slider slThreshold;
  Fl_Value_Slider slConf;

  static void btExit_callback(Fl_Widget*, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->hide();
  }

  static void btFullscreen_callback(Fl_Widget*, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->SetFullscreenShiva();
  }

  static void slThreshold_callback(Fl_Widget* w, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->thresh=(int)((Fl_Slider*)w)->value();
  }

  static void slConf_callback(Fl_Widget* w, void* v) {
      AppWindow* THIS=((AppWindow*)v);
      THIS->conf=(float)((Fl_Slider*)w)->value();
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
  //static void MyInitCallback( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData);

  ///////////////////////////////////////// ARTOOLKIT

  int             thresh;
  float           conf;
  static const int          patt_width = 80;
  ARUint8       *imgB;

  int    patt_id[10];               //Id de nuestro patron a buscar
  bool   encontrado;
  double patt_trans[3][4];      //TMatrix

  void InitAR();
  void UpdateAR();
  void EndAR();

  ///////////////////////////////////// GENERAL
public:

  AppWindow(const char*);
  ~AppWindow();

};

#endif
