package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.media.Sound;
	import flash.net.URLRequest;
	import com.greensock.TweenNano;
	
	public class Juego1 extends MovieClip {
		
		public var jugando:Boolean=true;
		
		public function Juego1() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			addEventListener(Event.REMOVED_FROM_STAGE, fin);
			
			//this.width=1920*3;
			//this.height=1200;
			
			this.stop();
			
			hueco1.stop();
			hueco2.stop();
			hueco3.stop();
			hueco4.stop();
			hueco5.stop();
			hueco6.stop();
			hueco7.stop();
			hueco8.stop();

			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
			
			var s:Sound = new Sound(new URLRequest("juego_1_musica_fondo.mp3"));
			s.play(0,-1);
		}
		
		public function fin(e:Event=null) {
			removeEventListener(Event.REMOVED_FROM_STAGE, fin);
			stage.removeEventListener(KeyboardEvent.KEY_DOWN, tecla);
		}
		
		public function tecla(e:KeyboardEvent) {
			if (jugando) {
				var t:String=String.fromCharCode(e.charCode);
				
				/*
				if (t=="Z") hueco1.play();
				if (t=="X") hueco2.play();
				if (t=="C") hueco3.play();
				if (t=="M") hueco7.play();
				if (t=="K") hueco8.play();
				//*/

				if (t=="Z") hueco1.gotoAndPlay(1);
				if (t=="X") hueco2.gotoAndPlay(1);
				if (t=="C") hueco3.gotoAndPlay(1);
				if (t=="V") hueco4.gotoAndPlay(1);
				if (t=="B") hueco5.gotoAndPlay(1);
				if (t=="N") hueco6.gotoAndPlay(1);
				if (t=="M") hueco7.gotoAndPlay(1);
				if (t=="K") hueco8.gotoAndPlay(1);
				
				/*
				if (t=="z") hueco1.stop();
				if (t=="x") hueco2.stop();
				if (t=="c") hueco3.stop();
				if (t=="m") hueco7.stop();
				if (t=="k") hueco8.stop();
				//*/

				if (t=="z") hueco1.gotoAndStop(1);
				if (t=="x") hueco2.gotoAndStop(1);
				if (t=="c") hueco3.gotoAndStop(1);
				if (t=="v") hueco4.gotoAndStop(1);
				if (t=="b") hueco5.gotoAndStop(1);
				if (t=="n") hueco6.gotoAndStop(1);
				if (t=="m") hueco7.gotoAndStop(1);
				if (t=="k") hueco8.gotoAndStop(1);


				if (t=="g") {
					this.gotoAndStop("perder");
					TweenNano.delayedCall(15,continuar);
				}
				if (t=="G") {
					this.gotoAndStop("ganar");
					TweenNano.delayedCall(10,continuar);
				}

				if (t=="g" || t=="G") jugando=false;
			}
			
			trace(t);
		}
		
		public function continuar() {
			var vp:VideoPlayer = (parent.parent as VideoPlayer);
			vp.ServerSend(".");
		}
		
	}
	
}
