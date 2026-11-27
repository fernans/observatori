package  {
	
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	import flash.events.Event;
	import flash.filters.GlowFilter;
	import flash.geom.ColorTransform;
	import com.greensock.TweenNano;
	
	public class Elemento extends MovieClip {
		
		public static const ESTADO_NORMAL=1;
		public static const ESTADO_SELECCION=2;
		public static const ESTADO_ABIERTO=3;
		public static const ESTADO_ABIERTOV=4;
		public static const ESTADO_OFF=5;
	
		public var estado:Number=ESTADO_NORMAL;
		
		public var timer:Timer=new Timer(3000);
		public var tiempoCartel:Number=3;
		
		public var filtroSeleccionado:Array=[new flash.filters.GlowFilter(0xFFFFFF,1,17,17,2)];
		public var colorTransformOff:ColorTransform=new ColorTransform(0.5,0.5,0.5,1,128,128,128,0);
		
		private var animacion:MovieClip=null;
		
		public function Elemento() {
			// constructor code
			gotoAndStop(estado);
			timer.addEventListener(TimerEvent.TIMER, tiempo);
			animacion=(this.getChildByName("anim") as MovieClip);
			if (animacion!=null) animacion.addEventListener(Event.ENTER_FRAME, animFrame);
		}
		
		public function animFrame(e:Event) {
			if (animacion!=null) {
				if (animacion.currentFrame>=animacion.totalFrames) animacion.gotoAndPlay(1);
			}
		}
		
		public function entrar() {
			if (estado==ESTADO_NORMAL) cambioEstado(ESTADO_SELECCION);
		}
		
		public function salir() {
			if (estado==ESTADO_SELECCION) cambioEstado(ESTADO_NORMAL);
		}
		
		public function tiempo(e:Event) {
			if (estado==ESTADO_SELECCION && (this.root!=null))  // por si acaso se ha salido justo antes
				var id:Number=0;
				if (!(this.root as ObservatoriFer).idiomaCastellano) id++;
				cambioEstado(ESTADO_ABIERTO+id);
		}
		
		public function cambioEstado(nuevoEstado) {
			estado=nuevoEstado;
			gotoAndStop(estado);
			switch(estado) {
				case ESTADO_NORMAL:
					this.filters=null;
					timer.reset();
				break;
				case ESTADO_SELECCION:
					timer.reset();timer.start();
					this.filters=filtroSeleccionado;
					(this.root as ObservatoriFer).elementoIluminado(this.name);
				break;
				case ESTADO_ABIERTO:
				case ESTADO_ABIERTOV:
					timer.reset();
					this.filters=null;
					if (this is ElementoFinal) {
						// asegurarse que el letrero sale sobre todo lo demás
						var p:MovieClip=this.parent as MovieClip;
						p.setChildIndex(this,p.numChildren-1);
						if (p.name=="grupoA") { // si esta en el grupo, promover el grupo
							p.parent.setChildIndex(p,p.parent.numChildren-1);
						}
					}
					(this.root as ObservatoriFer).elementoSeleccionado(this.name);
					TweenNano.delayedCall(tiempoCartel, mostrado);
					
				break;
				case ESTADO_OFF:
					timer.reset();
					this.transform.colorTransform=colorTransformOff;
					//var t:MovieClip=this.getChildByName("anim") as MovieClip;
					if (animacion!=null) animacion.gotoAndStop(1);
				break;
				default: break;
			}
		}
		
		public function mostrado() {
			cambioEstado(ESTADO_OFF);
			var raiz:ObservatoriFer = (this.root as ObservatoriFer);
			if (raiz!=null)	raiz.elementoFinished(this.name);
		}
		
	}
	
}
