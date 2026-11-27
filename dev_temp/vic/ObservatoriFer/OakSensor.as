package  {
	import flash.text.TextField;
	import flash.text.TextFormat;
	import flash.events.Event;
	import flash.events.IOErrorEvent;
	import flash.events.SecurityErrorEvent;
	import flash.events.ProgressEvent;
	import flash.events.KeyboardEvent;
	import flash.net.Socket;
	import flash.net.SharedObject;
	import flash.ui.Keyboard;
	import flash.display.Stage;
	import flash.system.fscommand;
	import com.greensock.TweenNano;
	
	public class OakSensor {

		private static const SERVERPATH:String ="C:\\SensorMio.exe";
		private var ip:String;
		private var port:int;
		
		private var socket:Socket= new Socket();
		
		public var canConect:Boolean = false;
		private var sensorData:String ="";
		
		//Temp fix to have enough buffer in the incoming data!!!
		private var charBuffer:String = "                                                                                                      ";
		public var configurando:Boolean=false;
		public var console:TextField=new TextField;
		
		// --- SENSOR VARIABLES ---
		// Actual values of the sensor formated for its use
		public var Heading:Number = 0;
		public var Roll:Number = 0;
		public var Pitch:Number = 0;
		
		// acumulados anteriores
		public var oldHeading:Number=0;
		public var oldRoll:Number = 0;
		public var oldPitch:Number = 0;
		
		// Acc sensor raw values
		public var Ax:Number = 0;
		public var Ay:Number = 0;
		public var Az:Number = 0;
		// Magnetic sensor raw values
		public var Mx:Number = 0;
		public var My:Number = 0;
		public var Mz:Number = 0;
		
		public const CONFSTATE_MX_MX:Number = 0;
		public const CONFSTATE_MX_MY:Number = 1;
		public const CONFSTATE_MX_MZ:Number = 2;
		public const CONFSTATE_MX_AX:Number = 3;
		public const CONFSTATE_MX_AY:Number = 4;
		public const CONFSTATE_MX_AZ:Number = 5;
		public const CONFSTATE_MX_O:Number  =  6;
		public const CONFSTATE_MX_S:Number  =  7;
		public const CONFSTATE_MY_MX:Number = 8;
		public const CONFSTATE_MY_MY:Number = 9;
		public const CONFSTATE_MY_MZ:Number = 10;
		public const CONFSTATE_MY_AX:Number = 11;
		public const CONFSTATE_MY_AY:Number = 12;
		public const CONFSTATE_MY_AZ:Number = 13;
		public const CONFSTATE_MY_O:Number  =  14;
		public const CONFSTATE_MY_S:Number  =  15;
		public const CONFSTATE_MZ_MX:Number = 16;
		public const CONFSTATE_MZ_MY:Number = 17;
		public const CONFSTATE_MZ_MZ:Number = 18;
		public const CONFSTATE_MZ_AX:Number = 19;
		public const CONFSTATE_MZ_AY:Number = 20;
		public const CONFSTATE_MZ_AZ:Number = 21;
		public const CONFSTATE_MZ_O:Number  =  22;
		public const CONFSTATE_MZ_S:Number  =  23;

		public const CONFSTATE_AX_MX:Number = 24;
		public const CONFSTATE_AX_MY:Number = 25;
		public const CONFSTATE_AX_MZ:Number = 26;
		public const CONFSTATE_AX_AX:Number = 27;
		public const CONFSTATE_AX_AY:Number = 28;
		public const CONFSTATE_AX_AZ:Number = 29;
		public const CONFSTATE_AX_O:Number =  30;
		public const CONFSTATE_AX_S:Number =  31;
		public const CONFSTATE_AY_MX:Number = 32;
		public const CONFSTATE_AY_MY:Number = 33;
		public const CONFSTATE_AY_MZ:Number = 34;
		public const CONFSTATE_AY_AX:Number = 35;
		public const CONFSTATE_AY_AY:Number = 36;
		public const CONFSTATE_AY_AZ:Number = 37;
		public const CONFSTATE_AY_O:Number =  38;
		public const CONFSTATE_AY_S:Number =  39;
		public const CONFSTATE_AZ_MX:Number = 40;
		public const CONFSTATE_AZ_MY:Number = 41;
		public const CONFSTATE_AZ_MZ:Number = 42;
		public const CONFSTATE_AZ_AX:Number = 43;
		public const CONFSTATE_AZ_AY:Number = 44;
		public const CONFSTATE_AZ_AZ:Number = 45;
		public const CONFSTATE_AZ_O:Number =  46;
		public const CONFSTATE_AZ_S:Number =  47;
		
		public const CONFSTATE_PITCH_SMOOTH:Number = 48;
		public const CONFSTATE_PITCH_LIMIT:Number  = 49;
		public const CONFSTATE_HEADING_SMOOTH:Number = 50;
		public const CONFSTATE_HEADING_LIMIT:Number  = 51;
		public const CONFSTATE_HEADING_OFFSET:Number = 52;
				
		public var confState:Number = 0;
		
		public var configMatrix:Vector.<Number> = new Vector.<Number>(53);
		public var so:SharedObject;
		
		private var stage:Stage=null;
				
		public function OakSensor(stage:Stage, ip:String="127.0.0.1", port:int = 62200) {
			// constructor code
			trace("OakSensor : init");
			this.ip=ip;
			this.port=port;
			
			this.cargarConfiguracion();
			stage.addEventListener(KeyboardEvent.KEY_DOWN, teclaConfiguracion);
			
			initServer(SERVERPATH);
			runComms();
		}
		
		public function cargarConfiguracion():void {
			so = SharedObject.getLocal("userData");
			if (so==null) {
				trace("so == null");
				resetConfiguracion();
				// guardar config, para tener instancia (aunque sea la inicial)
				guardarConfiguracion();
			} else { //cargar info
				trace("cargando de SharedObject");
				if (so.data.CONFSTATE_MX_MX!=null) configMatrix[CONFSTATE_MX_MX]=so.data.CONFSTATE_MX_MX;
				if (so.data.CONFSTATE_MX_MY!=null) configMatrix[CONFSTATE_MX_MY]=so.data.CONFSTATE_MX_MY;
				if (so.data.CONFSTATE_MX_MZ!=null) configMatrix[CONFSTATE_MX_MZ]=so.data.CONFSTATE_MX_MZ;
				if (so.data.CONFSTATE_MX_AX!=null) configMatrix[CONFSTATE_MX_AX]=so.data.CONFSTATE_MX_AX;
				if (so.data.CONFSTATE_MX_AY!=null) configMatrix[CONFSTATE_MX_AY]=so.data.CONFSTATE_MX_AY;
				if (so.data.CONFSTATE_MX_AZ!=null) configMatrix[CONFSTATE_MX_AZ]=so.data.CONFSTATE_MX_AZ;
				if (so.data.CONFSTATE_MX_O !=null) configMatrix[CONFSTATE_MX_O ]=so.data.CONFSTATE_MX_O ;
				if (so.data.CONFSTATE_MX_S !=null) configMatrix[CONFSTATE_MX_S ]=so.data.CONFSTATE_MX_S ;
				if (so.data.CONFSTATE_MY_MX!=null) configMatrix[CONFSTATE_MY_MX]=so.data.CONFSTATE_MY_MX;
				if (so.data.CONFSTATE_MY_MY!=null) configMatrix[CONFSTATE_MY_MY]=so.data.CONFSTATE_MY_MY;
				if (so.data.CONFSTATE_MY_MZ!=null) configMatrix[CONFSTATE_MY_MZ]=so.data.CONFSTATE_MY_MZ;
				if (so.data.CONFSTATE_MY_AX!=null) configMatrix[CONFSTATE_MY_AX]=so.data.CONFSTATE_MY_AX;
				if (so.data.CONFSTATE_MY_AY!=null) configMatrix[CONFSTATE_MY_AY]=so.data.CONFSTATE_MY_AY;
				if (so.data.CONFSTATE_MY_AZ!=null) configMatrix[CONFSTATE_MY_AZ]=so.data.CONFSTATE_MY_AZ;
				if (so.data.CONFSTATE_MY_O !=null) configMatrix[CONFSTATE_MY_O ]=so.data.CONFSTATE_MY_O ;
				if (so.data.CONFSTATE_MY_S !=null) configMatrix[CONFSTATE_MY_S ]=so.data.CONFSTATE_MY_S ;
				if (so.data.CONFSTATE_MZ_MX!=null) configMatrix[CONFSTATE_MZ_MX]=so.data.CONFSTATE_MZ_MX;
				if (so.data.CONFSTATE_MZ_MY!=null) configMatrix[CONFSTATE_MZ_MY]=so.data.CONFSTATE_MZ_MY;
				if (so.data.CONFSTATE_MZ_MZ!=null) configMatrix[CONFSTATE_MZ_MZ]=so.data.CONFSTATE_MZ_MZ;
				if (so.data.CONFSTATE_MZ_AX!=null) configMatrix[CONFSTATE_MZ_AX]=so.data.CONFSTATE_MZ_AX;
				if (so.data.CONFSTATE_MZ_AY!=null) configMatrix[CONFSTATE_MZ_AY]=so.data.CONFSTATE_MZ_AY;
				if (so.data.CONFSTATE_MZ_AZ!=null) configMatrix[CONFSTATE_MZ_AZ]=so.data.CONFSTATE_MZ_AZ;
				if (so.data.CONFSTATE_MZ_O !=null) configMatrix[CONFSTATE_MZ_O ]=so.data.CONFSTATE_MZ_O ;
				if (so.data.CONFSTATE_MZ_S !=null) configMatrix[CONFSTATE_MZ_S ]=so.data.CONFSTATE_MZ_S ;
				
				if (so.data.CONFSTATE_AX_MX!=null) configMatrix[CONFSTATE_AX_MX]=so.data.CONFSTATE_AX_MX;
				if (so.data.CONFSTATE_AX_MY!=null) configMatrix[CONFSTATE_AX_MY]=so.data.CONFSTATE_AX_MY;
				if (so.data.CONFSTATE_AX_MZ!=null) configMatrix[CONFSTATE_AX_MZ]=so.data.CONFSTATE_AX_MZ;
				if (so.data.CONFSTATE_AX_AX!=null) configMatrix[CONFSTATE_AX_AX]=so.data.CONFSTATE_AX_AX;
				if (so.data.CONFSTATE_AX_AY!=null) configMatrix[CONFSTATE_AX_AY]=so.data.CONFSTATE_AX_AY;
				if (so.data.CONFSTATE_AX_AZ!=null) configMatrix[CONFSTATE_AX_AZ]=so.data.CONFSTATE_AX_AZ;
				if (so.data.CONFSTATE_AX_O !=null) configMatrix[CONFSTATE_AX_O ]=so.data.CONFSTATE_AX_O ;
				if (so.data.CONFSTATE_AX_S !=null) configMatrix[CONFSTATE_AX_S ]=so.data.CONFSTATE_AX_S ;
				if (so.data.CONFSTATE_AY_MX!=null) configMatrix[CONFSTATE_AY_MX]=so.data.CONFSTATE_AY_MX;
				if (so.data.CONFSTATE_AY_MY!=null) configMatrix[CONFSTATE_AY_MY]=so.data.CONFSTATE_AY_MY;
				if (so.data.CONFSTATE_AY_MZ!=null) configMatrix[CONFSTATE_AY_MZ]=so.data.CONFSTATE_AY_MZ;
				if (so.data.CONFSTATE_AY_AX!=null) configMatrix[CONFSTATE_AY_AX]=so.data.CONFSTATE_AY_AX;
				if (so.data.CONFSTATE_AY_AY!=null) configMatrix[CONFSTATE_AY_AY]=so.data.CONFSTATE_AY_AY;
				if (so.data.CONFSTATE_AY_AZ!=null) configMatrix[CONFSTATE_AY_AZ]=so.data.CONFSTATE_AY_AZ;
				if (so.data.CONFSTATE_AY_O !=null) configMatrix[CONFSTATE_AY_O ]=so.data.CONFSTATE_AY_O ;
				if (so.data.CONFSTATE_AY_S !=null) configMatrix[CONFSTATE_AY_S ]=so.data.CONFSTATE_AY_S ;
				if (so.data.CONFSTATE_AZ_MX!=null) configMatrix[CONFSTATE_AZ_MX]=so.data.CONFSTATE_AZ_MX;
				if (so.data.CONFSTATE_AZ_MY!=null) configMatrix[CONFSTATE_AZ_MY]=so.data.CONFSTATE_AZ_MY;
				if (so.data.CONFSTATE_AZ_MZ!=null) configMatrix[CONFSTATE_AZ_MZ]=so.data.CONFSTATE_AZ_MZ;
				if (so.data.CONFSTATE_AZ_AX!=null) configMatrix[CONFSTATE_AZ_AX]=so.data.CONFSTATE_AZ_AX;
				if (so.data.CONFSTATE_AZ_AY!=null) configMatrix[CONFSTATE_AZ_AY]=so.data.CONFSTATE_AZ_AY;
				if (so.data.CONFSTATE_AZ_AZ!=null) configMatrix[CONFSTATE_AZ_AZ]=so.data.CONFSTATE_AZ_AZ;
				if (so.data.CONFSTATE_AZ_O !=null) configMatrix[CONFSTATE_AZ_O ]=so.data.CONFSTATE_AZ_O ;
				if (so.data.CONFSTATE_AZ_S !=null) configMatrix[CONFSTATE_AZ_S ]=so.data.CONFSTATE_AZ_S ;
				
				if (so.data.CONFSTATE_PITCH_SMOOTH!=null) configMatrix[CONFSTATE_PITCH_SMOOTH]=so.data.CONFSTATE_PITCH_SMOOTH;
				if (so.data.CONFSTATE_PITCH_LIMIT!=null) configMatrix[CONFSTATE_PITCH_LIMIT]=so.data.CONFSTATE_PITCH_LIMIT;
				if (so.data.CONFSTATE_HEADING_SMOOTH!=null) configMatrix[CONFSTATE_HEADING_SMOOTH]=so.data.CONFSTATE_HEADING_SMOOTH;
				if (so.data.CONFSTATE_HEADING_LIMIT!=null) configMatrix[CONFSTATE_HEADING_LIMIT]=so.data.CONFSTATE_HEADING_LIMIT;
				if (so.data.CONFSTATE_HEADING_OFFSET!=null) configMatrix[CONFSTATE_HEADING_OFFSET]=so.data.CONFSTATE_HEADING_OFFSET;
			}
		}
		
		public function resetConfiguracion() {
			for (var i:uint=0;i<48;i++) configMatrix[i]=0;
			configMatrix[CONFSTATE_MX_MX]=1;
			configMatrix[CONFSTATE_MY_MY]=1;
			configMatrix[CONFSTATE_MZ_MZ]=1;
			configMatrix[CONFSTATE_AX_AX]=1;
			configMatrix[CONFSTATE_AY_AY]=1;
			configMatrix[CONFSTATE_AZ_AZ]=1;
			configMatrix[CONFSTATE_MX_S]=1;
			configMatrix[CONFSTATE_MY_S]=1;
			configMatrix[CONFSTATE_MZ_S]=1;
			configMatrix[CONFSTATE_AX_S]=1;
			configMatrix[CONFSTATE_AY_S]=1;
			configMatrix[CONFSTATE_AZ_S]=1;
			
			configMatrix[CONFSTATE_PITCH_SMOOTH]=0.75;
			configMatrix[CONFSTATE_PITCH_LIMIT]=0.5;
			configMatrix[CONFSTATE_HEADING_SMOOTH]=0.75;
			configMatrix[CONFSTATE_HEADING_LIMIT]=0.5;
			configMatrix[CONFSTATE_HEADING_OFFSET]=0;
		}
		
		public function guardarConfiguracion():void {
			//so = SharedObject.getLocal("userData");
			so.data.CONFSTATE_MX_MX=configMatrix[CONFSTATE_MX_MX];
			so.data.CONFSTATE_MX_MY=configMatrix[CONFSTATE_MX_MY];
			so.data.CONFSTATE_MX_MZ=configMatrix[CONFSTATE_MX_MZ];
			so.data.CONFSTATE_MX_AX=configMatrix[CONFSTATE_MX_AX];
			so.data.CONFSTATE_MX_AY=configMatrix[CONFSTATE_MX_AY];
			so.data.CONFSTATE_MX_AZ=configMatrix[CONFSTATE_MX_AZ];
			so.data.CONFSTATE_MX_O =configMatrix[CONFSTATE_MX_O ];
			so.data.CONFSTATE_MX_S =configMatrix[CONFSTATE_MX_S ];
			so.data.CONFSTATE_MY_MX=configMatrix[CONFSTATE_MY_MX];
			so.data.CONFSTATE_MY_MY=configMatrix[CONFSTATE_MY_MY];
			so.data.CONFSTATE_MY_MZ=configMatrix[CONFSTATE_MY_MZ];
			so.data.CONFSTATE_MY_AX=configMatrix[CONFSTATE_MY_AX];
			so.data.CONFSTATE_MY_AY=configMatrix[CONFSTATE_MY_AY];
			so.data.CONFSTATE_MY_AZ=configMatrix[CONFSTATE_MY_AZ];
			so.data.CONFSTATE_MY_O =configMatrix[CONFSTATE_MY_O ];
			so.data.CONFSTATE_MY_S =configMatrix[CONFSTATE_MY_S ];
			so.data.CONFSTATE_MZ_MX=configMatrix[CONFSTATE_MZ_MX];
			so.data.CONFSTATE_MZ_MY=configMatrix[CONFSTATE_MZ_MY];
			so.data.CONFSTATE_MZ_MZ=configMatrix[CONFSTATE_MZ_MZ];
			so.data.CONFSTATE_MZ_AX=configMatrix[CONFSTATE_MZ_AX];
			so.data.CONFSTATE_MZ_AY=configMatrix[CONFSTATE_MZ_AY];
			so.data.CONFSTATE_MZ_AZ=configMatrix[CONFSTATE_MZ_AZ];
			so.data.CONFSTATE_MZ_O =configMatrix[CONFSTATE_MZ_O ];
			so.data.CONFSTATE_MZ_S =configMatrix[CONFSTATE_MZ_S ];
			
			so.data.CONFSTATE_AX_MX=configMatrix[CONFSTATE_AX_MX];
			so.data.CONFSTATE_AX_MY=configMatrix[CONFSTATE_AX_MY];
			so.data.CONFSTATE_AX_MZ=configMatrix[CONFSTATE_AX_MZ];
			so.data.CONFSTATE_AX_AX=configMatrix[CONFSTATE_AX_AX];
			so.data.CONFSTATE_AX_AY=configMatrix[CONFSTATE_AX_AY];
			so.data.CONFSTATE_AX_AZ=configMatrix[CONFSTATE_AX_AZ];
			so.data.CONFSTATE_AX_O =configMatrix[CONFSTATE_AX_O ];
			so.data.CONFSTATE_AX_S =configMatrix[CONFSTATE_AX_S ];
			so.data.CONFSTATE_AY_MX=configMatrix[CONFSTATE_AY_MX];
			so.data.CONFSTATE_AY_MY=configMatrix[CONFSTATE_AY_MY];
			so.data.CONFSTATE_AY_MZ=configMatrix[CONFSTATE_AY_MZ];
			so.data.CONFSTATE_AY_AX=configMatrix[CONFSTATE_AY_AX];
			so.data.CONFSTATE_AY_AY=configMatrix[CONFSTATE_AY_AY];
			so.data.CONSTATE_AY_AZ=configMatrix[CONFSTATE_AY_AZ];
			so.data.CONFSTATE_AY_O =configMatrix[CONFSTATE_AY_O ];
			so.data.CONFSTATE_AY_S =configMatrix[CONFSTATE_AY_S ];
			so.data.CONFSTATE_AZ_MX=configMatrix[CONFSTATE_AZ_MX];
			so.data.CONFSTATE_AZ_MY=configMatrix[CONFSTATE_AZ_MY];
			so.data.CONFSTATE_AZ_MZ=configMatrix[CONFSTATE_AZ_MZ];
			so.data.CONFSTATE_AZ_AX=configMatrix[CONFSTATE_AZ_AX];
			so.data.CONFSTATE_AZ_AY=configMatrix[CONFSTATE_AZ_AY];
			so.data.CONFSTATE_AZ_AZ=configMatrix[CONFSTATE_AZ_AZ];
			so.data.CONFSTATE_AZ_O =configMatrix[CONFSTATE_AZ_O ];
			so.data.CONFSTATE_AZ_S =configMatrix[CONFSTATE_AZ_S ];
			
			so.data.CONFSTATE_PITCH_SMOOTH =configMatrix[CONFSTATE_PITCH_SMOOTH];
			so.data.CONFSTATE_PITCH_LIMIT =configMatrix[CONFSTATE_PITCH_LIMIT];
			so.data.CONFSTATE_HEADING_SMOOTH =configMatrix[CONFSTATE_HEADING_SMOOTH];
			so.data.CONFSTATE_HEADING_LIMIT =configMatrix[CONFSTATE_HEADING_LIMIT];
			so.data.CONFSTATE_HEADING_OFFSET=configMatrix[CONFSTATE_HEADING_OFFSET];
			so.flush();
		}
		
		
		public function initServer(SERVERPATH:String):Boolean
		{
			//fscommand("exec","SensorMio.exe");
			trace("OakSensor : initServer");
			return true;
		}
		
		private function runComms():void
		{
			trace("OakSensor : runComms");
			socket.addEventListener(Event.CONNECT, onConnect);
			socket.addEventListener(Event.CLOSE, onClose);
			socket.addEventListener(IOErrorEvent.IO_ERROR, onError);
			socket.addEventListener(ProgressEvent.SOCKET_DATA, onResponse);
			socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR, onSecError);
			socket.connect(ip, port);
		}
		
		//  --- SENSOR COMMS HANDLERS ---
		private function onConnect(e:Event):void 
		{
			canConect = true;
			socket.writeUTFBytes("Start Comms\n");
			socket.flush();
			trace("OakSensor : onConnect");
		}
		
		private function onClose(e:Event):void 
		{
			canConect = false;
			socket.close();
			trace("OakSensor : onClose");
		}
		
		private function onError(e:IOErrorEvent):void 
		{ 
			//Flash Input/Output error
			canConect = false;
			trace("OakSensor : onError");
			TweenNano.delayedCall(3,function(){
				//reintentar conexion
				socket.connect(ip, port);
			});
			
		}
		
		private function onSecError(e:SecurityErrorEvent):void 
		{
			//Flash security error
			canConect = false;
			trace("OakSensor : onSecurityError");
		}
		
		private function onResponse(e:ProgressEvent):void 
		{
			//trace("OakSensor : onResponse = "+socket.bytesAvailable);
			if (socket.bytesAvailable > 0) 
			{
				sensorData = socket.readUTFBytes(socket.bytesAvailable);
				//trace("OakSensor : sensorData = "+sensorData);
				getSensorData(sensorData);
			}
			panelConfiguracion(); // mostrar panel de configuracion
			
			//Captura datos
			if(canConect)
			{
				socket.writeUTFBytes("Get data" + charBuffer + "\n");
				socket.flush();
				//errorSensor.visible = false;
			}
			
		}
		
		//  --- SENSOR DATA READING ---
		
		private function getSensorData(data:String):void 
		{
			//trace("OakSensor : getSensorData");
			// Fer -- guardo valores antiguos (para suavizar)
			var tMx:Number=this.Mx;
			var tMy:Number=this.My;
			var tMz:Number=this.Mz;
			var tAx:Number=this.Ax;
			var tAy:Number=this.Ay;
			var tAz:Number=this.Az;
			
			//Format of the string readed: Ax0.9400Ay-0.0800Az0.9400Mx-0.1654My0.5181Mz0.0383
			var posAx:Number = data.indexOf("Ax");
			var posAy:Number = data.indexOf("Ay");
			var posAz:Number = data.indexOf("Az");
			var posMx:Number = data.indexOf("Mx");
			var posMy:Number = data.indexOf("My");
			var posMz:Number = data.indexOf("Mz");
			var temp:String = "";
			
			temp = data.substr( (posAx + 2), (posAy - 2) );
			if(temp.length > 0)
			{
				this.Ax = Number( data.substr( (posAx + 2), (posAy - 2) ) );
			}
			else
			{
				this.Ax = 0;
			}
			
			temp = data.substr( (posAy + 2), (posAz - 2 - posAy ) );
			if(temp.length > 0)
			{
				this.Ay = Number( data.substr( (posAy + 2), (posAz - 2 - posAy) ) );
			}
			else
			{
				this.Ay = 0;
			}
			
			temp = data.substr( (posAz + 2), (posMx - 2 - posAz) );
			if(temp.length > 0)
			{
				this.Az = Number(data.substr( (posAz + 2), (posMx - 2 - posAz) ) );
			}
			else
			{
				this.Az = 0;
			}
			
			temp = data.substr( (posMx + 2), (posMy - 2 - posMx) );
			if(temp.length > 0)
			{
				this.Mx = Number( data.substr( (posMx + 2), (posMy - 2 - posMx) ) );
			}
			else
			{
				this.Mx = 0;
			}
			
			temp = data.substr( (posMy + 2), (posMz - 2 - posMy)  );
			if(temp.length > 0)
			{
				this.My = Number( data.substr( (posMy + 2), (posMz - 2 - posMy) ) );
			}
			else
			{
				this.My = 0;
			}
			
			temp = data.substr( (posMz + 2), data.length);
			if(temp.length > 0)
			{
				this.Mz = Number(data.substr( (posMz + 2), data.length) );
			}
			else
			{
				this.Mz = 0;
			}
			
			// aplicar configuracion
			var fMx:Number= Mx*configMatrix[CONFSTATE_MX_MX]+My*configMatrix[CONFSTATE_MX_MY]+Mz*configMatrix[CONFSTATE_MX_MZ];
			fMx=fMx+Ax*configMatrix[CONFSTATE_MX_AX]+Ay*configMatrix[CONFSTATE_MX_AY]+Az*configMatrix[CONFSTATE_MX_AZ];
			fMx=(fMx+configMatrix[CONFSTATE_MX_O]);
			//fMx=((fMx+configMatrix[CONFSTATE_MX_O])*configMatrix[CONFSTATE_MX_S])+(tMx*(1-configMatrix[CONFSTATE_MX_S]));
			var fMy:Number= Mx*configMatrix[CONFSTATE_MY_MX]+My*configMatrix[CONFSTATE_MY_MY]+Mz*configMatrix[CONFSTATE_MY_MZ];
			fMy=fMy+Ax*configMatrix[CONFSTATE_MY_AX]+Ay*configMatrix[CONFSTATE_MY_AY]+Az*configMatrix[CONFSTATE_MY_AZ];
			fMy=(fMy+configMatrix[CONFSTATE_MY_O]);
			//fMy=((fMy+configMatrix[CONFSTATE_MY_O])*configMatrix[CONFSTATE_MY_S])+(tMx*(1-configMatrix[CONFSTATE_MY_S]));		
			var fMz:Number= Mx*configMatrix[CONFSTATE_MZ_MX]+My*configMatrix[CONFSTATE_MZ_MY]+Mz*configMatrix[CONFSTATE_MZ_MZ];
			fMz=fMz+Ax*configMatrix[CONFSTATE_MZ_AX]+Ay*configMatrix[CONFSTATE_MZ_AY]+Az*configMatrix[CONFSTATE_MZ_AZ];
			fMz=(fMz+configMatrix[CONFSTATE_MZ_O]);
			//fMz=((fMz+configMatrix[CONFSTATE_MZ_O])*configMatrix[CONFSTATE_MZ_S])+(tMx*(1-configMatrix[CONFSTATE_MZ_S]));
			
			var fAx:Number= Mx*configMatrix[CONFSTATE_AX_MX]+My*configMatrix[CONFSTATE_AX_MY]+Mz*configMatrix[CONFSTATE_AX_MZ];
			fAx=fAx+Ax*configMatrix[CONFSTATE_AX_AX]+Ay*configMatrix[CONFSTATE_AX_AY]+Az*configMatrix[CONFSTATE_AX_AZ];
			fAx=((fAx+configMatrix[CONFSTATE_AX_O])*configMatrix[CONFSTATE_AX_S])+(tMx*(1-configMatrix[CONFSTATE_AX_S]));
			var fAy:Number= Mx*configMatrix[CONFSTATE_AY_MX]+My*configMatrix[CONFSTATE_AY_MY]+Mz*configMatrix[CONFSTATE_AY_MZ];
			fAy=fAy+Ax*configMatrix[CONFSTATE_AY_AX]+Ay*configMatrix[CONFSTATE_AY_AY]+Az*configMatrix[CONFSTATE_AY_AZ];
			fAy=((fAy+configMatrix[CONFSTATE_AY_O])*configMatrix[CONFSTATE_AY_S])+(tMx*(1-configMatrix[CONFSTATE_AY_S]));		
			var fAz:Number= Mx*configMatrix[CONFSTATE_AZ_MX]+My*configMatrix[CONFSTATE_AZ_MY]+Mz*configMatrix[CONFSTATE_AZ_MZ];
			fAz=fAz+Ax*configMatrix[CONFSTATE_AZ_AX]+Ay*configMatrix[CONFSTATE_AZ_AY]+Az*configMatrix[CONFSTATE_AZ_AZ];
			fAz=((fAz+configMatrix[CONFSTATE_AZ_O])*configMatrix[CONFSTATE_AZ_S])+(tMx*(1-configMatrix[CONFSTATE_AZ_S]));
			
			this.Mx=fMx; this.My=fMy; this.Mz=fMz;
			this.Ax=fAx; this.Ay=fAy; this.Az=fAz;
			
			// acumular antiguos
			oldPitch=Pitch;
			oldHeading=Heading;
			
			// calcular valores finales
			var fPitch = this.Ay*-90;
			var vl:Number=Math.sqrt(fMx*fMx+fMy*fMy);
			if (vl==0) vl=1;
			fMx/=vl; fMy/=vl;
			var fHeading:Number = Math.atan2(fMy, fMx)*180/Math.PI;
			fHeading+=(configMatrix[CONFSTATE_HEADING_OFFSET]*100);
			
			// dentro de 0 a 360
			if (fHeading<-180) {fHeading+=360;}
			if (fHeading>180) {fHeading-=360;}
	
			// suavizar Pitch
			var smoothing:Number=configMatrix[CONFSTATE_PITCH_SMOOTH];
			fPitch=(oldPitch*smoothing)+(fPitch*(1-smoothing));
			// aplicar salto de pitch (si suficiente movimiento)
			if (Math.abs(fPitch-oldPitch)<configMatrix[CONFSTATE_PITCH_LIMIT]) {
				Pitch=oldPitch;
			} else Pitch=fPitch;
			
			
			// compensar Heading debido al Pitch			
			fHeading=(fHeading)-(Math.cos(fHeading*Math.PI/180)*fPitch*0.55);
			
			// dar la vuelta al mundo?
			var vel:Number=fHeading-oldHeading;
			if (vel>90) oldHeading+=360;
			if (vel<-90) oldHeading-=360;

			// suavizar Heading
			smoothing=configMatrix[CONFSTATE_HEADING_SMOOTH];
			fHeading=((oldHeading)*smoothing)+(fHeading*(1-smoothing));
			
			
			// aplicar movimiento de heading (solo si hay suficiente movimiento)
			if (Math.abs(fHeading-oldHeading)<configMatrix[CONFSTATE_HEADING_LIMIT]) {
				fHeading=oldHeading;
			}
			
			// dentro de -180 a 180
			if (fHeading<-180) {fHeading+=360;}
			if (fHeading>180) {fHeading-=360;}
			
			Heading=fHeading;
		}
		
		public function panelConfiguracion():void {
			if (configurando) {
				var i:uint=0;
				console.text="Panel de Configuracion\n========================\n\n";
				console.appendText("__    __Mx__  __My__  __Mz__  __Ax__  __Ay__  __Az__  ___O__  ___S__");
				console.appendText("\nMx ="); for (i=0 ;i< 8;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nMy ="); for (i=8 ;i<16;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nMz ="); for (i=16;i<24;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nAx ="); for (i=24;i<32;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nAy ="); for (i=32;i<40;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nAz ="); for (i=40;i<48;i++) {console.appendText((confState==i)?"  >":"    ");console.appendText(configMatrix[i].toFixed(3));}
				console.appendText("\nPitchSmooth = "); console.appendText((confState==CONFSTATE_PITCH_SMOOTH)?"  >":"    ");console.appendText(configMatrix[CONFSTATE_PITCH_SMOOTH].toFixed(3));
				console.appendText("\nPitchLimit = "); console.appendText((confState==CONFSTATE_PITCH_LIMIT)?"  >":"    ");console.appendText(configMatrix[CONFSTATE_PITCH_LIMIT].toFixed(3));
				console.appendText("\nHeadSmooth = "); console.appendText((confState==CONFSTATE_HEADING_SMOOTH)?"  >":"    ");console.appendText(configMatrix[CONFSTATE_HEADING_SMOOTH].toFixed(3));
				console.appendText("\nHeadLimit = "); console.appendText((confState==CONFSTATE_HEADING_LIMIT)?"  >":"    ");console.appendText(configMatrix[CONFSTATE_HEADING_LIMIT].toFixed(3));
				console.appendText("\nHeadOffset = "); console.appendText((confState==CONFSTATE_HEADING_OFFSET)?"  >":"    ");console.appendText(configMatrix[CONFSTATE_HEADING_OFFSET].toFixed(3));
				console.appendText("\n\n");
				console.appendText("Mx: "+Mx.toFixed(3)+", "+My.toFixed(3)+", "+Mz.toFixed(3)+"\n");
				console.appendText("Ax: "+Ax.toFixed(3)+", "+Ay.toFixed(3)+", "+Az.toFixed(3)+"\n");
				console.appendText("\n");
				console.appendText("Heading: "+Heading+"\n");
				console.appendText("Pitch: "+Pitch+"\n"  );
			}
		}
		
		public function teclaConfiguracion(e:KeyboardEvent):void {
			if (e.keyCode==Keyboard.SPACE) {
				configurando=!configurando;
				if (configurando){
					console.visible=true;
					console.multiline=true;
					console.width=500; //this.width*0.1;
					console.height=320; //this.height*0.1;
					console.x=50; console.y=50;
					console.defaultTextFormat=new TextFormat("Tahoma");
					console.textColor=0xFFFFFF;
					console.background=true;
					console.backgroundColor=0x0000FF;
				} else {
					console.visible=false;
					guardarConfiguracion();
				}
			}
			if (configurando) {
				if (e.keyCode==Keyboard.RIGHT) confState++;
				if (e.keyCode==Keyboard.LEFT) confState--;
				if (e.keyCode==Keyboard.DOWN) confState+=8;
				if (e.keyCode==Keyboard.UP) confState-=8;
				if (confState<0) confState+=53;
				if (confState>52) confState-=53;
				var step:Number=0.01;
				if (e.ctrlKey) step*=10;
				if (String.fromCharCode(e.charCode)=="+") {
					trace("+ "+step);
					if (configMatrix[confState]<100) configMatrix[confState]+=step;
				}
				if (String.fromCharCode(e.charCode)=="-") {
					trace("- "+step);
					if (configMatrix[confState]>-100) configMatrix[confState]-=step;
				}
				if (String.fromCharCode(e.charCode)=="0") {
					configMatrix[confState]=0;
				}
				if (String.fromCharCode(e.charCode)=="1") {
					if (e.ctrlKey) configMatrix[confState]=-1;
					else configMatrix[confState]=1;
				}
				if (e.keyCode==Keyboard.R) {
					trace("Reset");
					resetConfiguracion();
				}
			}
		}
		

	}
	
}
