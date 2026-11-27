package  {
	
	import flash.display.MovieClip;
	import flash.display.StageAlign;
	import flash.display.StageScaleMode;
	import flash.display.StageDisplayState;
	import flash.ui.Mouse;
	import flash.events.Event;
	import flash.utils.Timer;
	import flash.geom.Point;
	import flash.display.DisplayObject;
	import flash.display.Shape;
	import flash.events.MouseEvent;
	import com.greensock.TweenNano;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.events.TimerEvent;
	
	public class ObservatoriFer extends MovieClip {
		
		// --- CONNECTION VARIABLES ---
		public var LOCALIP:String ="127.0.0.1";
		public var PORT:int = 62200;
		
		public var timer:Timer=new Timer(5*60*1000);	// (5 minutos) detector inactividad (volver al inicio "idiomas")
		
		public var oakSensor:OakSensor;
		
		public const ESTADO_CARGANDO:Number=1;
		public const ESTADO_IDIOMA:Number=2;
		public const ESTADO_MAPA:Number=3;
		public const ESTADO_MUNDO1:Number=4;
		public const ESTADO_MUNDO2:Number=5;
		public const ESTADO_MUNDO3:Number=6;
		public const ESTADO_MUNDO4:Number=7;
		public const ESTADO_MUNDO5:Number=8;
		public const ESTADO_FINAL:Number=9;
		
		public var estado:Number;
		public var tiempoCarteles:Number=5;
		public var idiomaCastellano:Boolean=true;
		public var jugando:Boolean=false;
		public var bloquearPosicion:Boolean=false;
		
		public var encontrados:Array=[0,0,0,0,0];
		public var encontradosTotal:Number=0;
		public var elementoAnterior:Elemento=null;
		
		public function ObservatoriFer() {
			// constructor code
			cambioEstado(ESTADO_CARGANDO);
		}
		
		public function cargado(e:Event) {
			trace("cargado ok");
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla); // para manejo sin sensor
			timer.addEventListener(TimerEvent.TIMER, inactividad); // timer de inactividad
			avanzaEstado();
		}
		
		public function tecla(e:KeyboardEvent) {
			if (e.keyCode==Keyboard.A) oakSensor.Heading+=1;
			if (e.keyCode==Keyboard.D) oakSensor.Heading-=1;
			if (e.keyCode==Keyboard.W) oakSensor.Pitch+=1;
			if (e.keyCode==Keyboard.S) oakSensor.Pitch-=1;
			if (oakSensor.Heading>180) oakSensor.Heading-=360;
			if (oakSensor.Heading<-180) oakSensor.Heading+=360;
		}
		
		public function avanzaEstado() {
			cambioEstado(estado+1);
		}
		
		public function cambioEstado(nuevoEstado:Number) {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			salir();
			estado=nuevoEstado;
			gotoAndStop(estado);
			entrar();
		}
			
		public function entrar() {
			trace("entrar estado: "+estado);
			switch(estado) { // entrar
				case ESTADO_CARGANDO:
					// Background stage settings
					stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
					stage.align = StageAlign.TOP_LEFT;
					stage.scaleMode = StageScaleMode.SHOW_ALL; //StageScaleMode.NO_SCALE;
					Mouse.hide();
					this.loaderInfo.addEventListener(Event.COMPLETE, cargado);
				break;
				case ESTADO_MAPA:
					// desactivar todas ciudades ya visitadas
					if (encontrados[0]>=5) (mundo.getChildByName("valencia") as Elemento).cambioEstado(Elemento.ESTADO_OFF);
					if (encontrados[1]>=5) (mundo.getChildByName("hongkong") as Elemento).cambioEstado(Elemento.ESTADO_OFF);
					if (encontrados[2]>=5) ((mundo.getChildByName("grupoA") as MovieClip).getChildByName("sfran") as Elemento).cambioEstado(Elemento.ESTADO_OFF);
					if (encontrados[3]>=5) ((mundo.getChildByName("grupoA") as MovieClip).getChildByName("toronto") as Elemento).cambioEstado(Elemento.ESTADO_OFF);
					if (encontrados[4]>=5) ((mundo.getChildByName("grupoA") as MovieClip).getChildByName("spaulo") as Elemento).cambioEstado(Elemento.ESTADO_OFF);
				break;
				case ESTADO_MUNDO1:
				case ESTADO_MUNDO2:
				case ESTADO_MUNDO3:
				case ESTADO_MUNDO4:
				case ESTADO_MUNDO5:
						jugando=false;
						var letrero:Number=((estado-ESTADO_MUNDO1)*2)+((idiomaCastellano)?0:1);
						letrerosInicio.gotoAndStop(letrero+1);
						letrerosInicio.visible=true;
						TweenNano.delayedCall(tiempoCarteles, esconderCartel);
				break;
				case ESTADO_FINAL:
						jugando=false;
						letrerosFinal.gotoAndStop(11+((idiomaCastellano)?0:1));
						letrerosFinal.visible=true;
						TweenNano.delayedCall(tiempoCarteles*2, finDelJuego);
				break;
				default: break;
			}
		}
		
		public function salir() {
			trace("salir estado: "+estado);
			switch(estado) { // salir
				case ESTADO_CARGANDO:
					this.loaderInfo.removeEventListener(Event.COMPLETE, cargado);					
					oakSensor=new OakSensor(stage,LOCALIP,PORT);
					dummy.addChild(oakSensor.console);
					addEventListener(Event.ENTER_FRAME, frame);
					jugando=true;
				break;
				case ESTADO_IDIOMA:
					encontrados=[0,0,0,0,0];
					encontradosTotal=0;
				break;
				default: break;
			}
		}
		
		public function frame(e:Event) {
			if (estado>ESTADO_IDIOMA && estado<ESTADO_FINAL) {
				info.text="Encontrados: "+encontradosTotal;
			}
			
			if (mundo!=null && !bloquearPosicion) { // tenemos mundo que mover/girar
				mundo.x=(((oakSensor.Heading/360))*(0.5*mundo.width));
				mundo.y=(stage.stageHeight*0.5)+((oakSensor.Pitch/90)*(0.5*mundo.height));
				
				if ((oakSensor.Heading<0) && (mundo.grupoA.x<0)) {
					mundo.grupoA.x+=(0.5*mundo.width);
				}
				if ((oakSensor.Heading>0) && (mundo.grupoA.x>0)) {
					mundo.grupoA.x-=(0.5*mundo.width);
				}
	
				if (jugando) {
					var objs:Array = mundo.getObjectsUnderPoint(new Point(stage.stageWidth/2,stage.stageHeight/2));
					if (objs!=null && objs.length>0) {
						var t:MovieClip=((objs[objs.length-1] as Shape).parent as MovieClip);
						if (!(t is Elemento)) t=t.parent as MovieClip;
						var target:Elemento=t as Elemento;
						if (target!=elementoAnterior) { 
							if (elementoAnterior!=null) {// desactivar el antiguo (si existia)
								elementoAnterior.salir();
							}
							if (target!=null) {// mouse over (entrar) al nuevo (si es Elemento)
								target.entrar();
							}
							elementoAnterior=target;
						}
					}
				} // tenemos mundo que mover/girar
			}
		}
		
		public function elementoIluminado(elem:String=null) {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
		}
		
		public function elementoSeleccionado(elem:String=null) {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			switch (estado) {
				case ESTADO_IDIOMA:
					if (elem=="cas") {
						idiomaCastellano=true;
						avanzaEstado();
					}
					if (elem=="val") {
						idiomaCastellano=false;
						avanzaEstado();
					}
				break;
				case ESTADO_MAPA:
					if (elem=="valencia") cambioEstado(ESTADO_MUNDO1);
					if (elem=="hongkong") cambioEstado(ESTADO_MUNDO2);
					if (elem=="sfran") cambioEstado(ESTADO_MUNDO3);
					if (elem=="toronto") cambioEstado(ESTADO_MUNDO4);
					if (elem=="spaulo") cambioEstado(ESTADO_MUNDO5);
				break;
				case ESTADO_MUNDO1:
				case ESTADO_MUNDO2:
				case ESTADO_MUNDO3:
				case ESTADO_MUNDO4:
				case ESTADO_MUNDO5:
					bloquearPosicion=true;
					apuntador.visible=false;
				break;
				default: break;
			}
		}
		
		public function elementoFinished(elem:String=null) {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			switch (estado) {
				case ESTADO_MUNDO1:
				case ESTADO_MUNDO2:
				case ESTADO_MUNDO3:
				case ESTADO_MUNDO4:
				case ESTADO_MUNDO5:
					bloquearPosicion=false;
					apuntador.visible=true;
					var actual:Number=estado-ESTADO_MUNDO1;
					encontrados[actual]=encontrados[actual]+1;
					encontradosTotal++;
					if (encontrados[actual]>=5) {
						jugando=false;
						letrerosFinal.gotoAndStop((actual*2)+((idiomaCastellano)?0:1)+1);
						letrerosFinal.visible=true;
						TweenNano.delayedCall(tiempoCarteles,volverAlMapa);
					}
				break;
				default: break;
			}
		}
		
		public function esconderCartel() {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			letrerosInicio.visible=false;
			letrerosFinal.visible=false;
			jugando=true;
		}
		
		public function volverAlMapa() {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			letrerosFinal.visible=false;
			if (encontradosTotal<25)
				cambioEstado(ESTADO_MAPA);
			else cambioEstado(ESTADO_FINAL);
			jugando=true;
		}
		
		public function finDelJuego() {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			esconderCartel();
			jugando=false;
			cambioEstado(ESTADO_IDIOMA);
		}
		
		public function inactividad(e:Event) {
			timer.reset();timer.start(); // parar y reiniciar Timer de inactividad
			esconderCartel();
			cambioEstado(ESTADO_IDIOMA);
		}
		
	}
	
}
