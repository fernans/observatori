package 
{
	import flash.display.Sprite;
	import flash.events.Event;
	import flash.utils.Timer;

	public class FlvPlayer extends Sprite
	{
		private var screen:FlvPlayerVideo;
		private var duration:Number;
		private var videoProgress:Timer;
		public var loop:Boolean = true;
		
		public static const READY:String = "Video listo";
		public static const END:String = "Video finalizo";
        
        public function FlvPlayer(screenW:Number, screenH:Number) 
        {
        	videoProgress = new Timer(100, 0);

			screen = new FlvPlayerVideo(this);
			screen.addEventListener(FlvPlayer.READY, videoReady, false, 0, true); 
			screen.addEventListener(FlvPlayer.END, videoEnded, false, 0, true); 
			screen.x = 0;
			screen.y = 0;
			screen.width = screenW;
			screen.height = screenH;
			
			addChild(screen);
        }
		
		public function rezize(w:Number, h:Number):void
		{
			screen.width = w;
			screen.height = h;
		}
		
        public function play(event:Event=null):void
        {
        	videoProgress.start();
			screen.play();
			screen.smoothing=true;
        }
		
		public function stop(event:Event=null):void
        {
        	videoProgress.stop();
			screen.stop();
        }
		
		public function pause(event:Event=null):void
        {
        	videoProgress.stop();
			screen.pause();
        }
		
		public function videoReady(event:Event):void
        {
        	//dispatchEvent( new Event(FlvPlayer.READY) );
        }
		
		public function onMetaData ( info:Object ):void
        {
        	duration = info.duration;
        }
		
		public function onXMPData(info:Object):void
		{
			//Este listener no hace nada solo Evita el siguiente error en ejecucion:
			//ReferenceError: Error #1069: Property onXMPData not found on FlvPlayer and there is no default value.
			//por lovisto esto ocurre con los .flv hechos en Adobe CS4
		}
		
		/*
		public function OnEnd(event:Event):void
		{
			
			if(screen._stream.time == duration)
			{
				dispatchEvent( new Event(FlvPlayer.END) );
			}
		}
		*/
		
		public function videoEnded(event:Event):void
		{
			dispatchEvent( new Event(FlvPlayer.END) );
		}

        public function setContentPath(contentPath:String=""):Boolean
        {
			return screen.setContentPath (contentPath);
        }

		public function getDuration():Number
		{
			return this.duration;
		}
		
		public function getStreamTime():Number
		{
			return screen._stream.time;
		}
		
		private function seek(time:Number):void
		{
			screen._stream.seek(time);
		}

    }
}