package
{
	import flash.events.Event;
	import flash.events.NetStatusEvent;
	import flash.events.SecurityErrorEvent;
	import flash.media.Video;
	import flash.net.NetConnection;
	import flash.net.NetStream;
	import flash.display.Sprite;

	internal class FlvPlayerVideo extends Video
	{
		private var videoURL:String;
        private var connection:NetConnection;
        private var netConnectionisConnected:Boolean;
        internal var _stream:NetStream;
		internal var customClient:Object;

        public function FlvPlayerVideo(customClient:Object)
        {
        	this.customClient = customClient;
        	netConnectionisConnected = false;
            connection = new NetConnection();
            connection.addEventListener(NetStatusEvent.NET_STATUS, checkVideoConnection, false, 0, true);
            connection.addEventListener(SecurityErrorEvent.SECURITY_ERROR, securityErrorHandler, false, 0, true);
            connection.connect(null);
        }
		
        private function connectStream():void 
        {
        	netConnectionisConnected = true;
            _stream = new NetStream(connection);
            _stream.client = customClient;
			_stream.addEventListener(NetStatusEvent.NET_STATUS, checkVideoReady, false, 0, true);
			attachNetStream(_stream);
			_stream.play(videoURL);
        }
		
        private function checkVideoConnection(event:NetStatusEvent):void 
        {
			//Solo se le llama una vez, al conectar con el archivo
        	if( event.info.level == "error" )
        	{
        		trace ( "FlvPlayerScreen::netStatusHandler(): Error: "+ event.info.code );
        	}
        	else if ( event.info.code == "NetConnection.Connect.Success" )
        	{
                    connectStream();
            }
            else
            {
            	trace ("FlvPlayerScreen::netStatusHandler()::Error desconocido");
            }
        }
		
		//Cualquier evento del video es recogido aqui, aunque solo se trate un evento
        private function checkVideoReady(event:NetStatusEvent):void 
        {
			//trace("Video events: " + event.info.code);
			
        	if (event.info.code == "NetStream.Play.Start")
        	{
				//Al cargar el video se llama una sola vez.
				//El video este lsto para reproducir
				stop();
				
        		//dispatchEvent(new Event(FlvPlayer.READY) );
            }
			
			if (event.info.code == "NetStream.Play.Stop")
			{
				//trace("VIDEO LLEGO A SU FINAL");
				dispatchEvent(new Event(FlvPlayer.END) );
			}
        }
		
        private function securityErrorHandler(event:SecurityErrorEvent):void 
        {
			trace("FlvPlayerScreen::securityErrorHandler()::Error: " + event);
        }

        /**
         * Para cambiar la URL del video y reproducir
         * @param   url(String) URL del vídeo a reproducir
         * @return  (Boolean) true si se ha podido, false de lo contrario
         */
		internal function setContentPath(url:String):Boolean
		{
			if(netConnectionisConnected)
			{
				videoURL = url;
				connectStream();
				return true;
			}
			else
			{
				return false;
			}
		}
		
		internal function play():void
		{
			_stream.resume();
		}
		
		internal function pause():void
		{
			_stream.pause();
		}
		
		internal function stop():void
		{
			pause();
			_stream.seek(0);
		}
	
    }
}