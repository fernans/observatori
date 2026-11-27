package 
{
	import flash.desktop.NativeProcess;
	import flash.desktop.NativeProcessStartupInfo;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.display.Loader;
	import flash.display.Shape;
	import flash.display.Sprite;
	import flash.display.StageAlign;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.events.*;
	import flash.filesystem.File;
	import flash.geom.Rectangle;
	import flash.net.SharedObject;
	import flash.net.Socket;
	import flash.net.URLRequest;
	import flash.system.ImageDecodingPolicy;
	import flash.system.LoaderContext;
	import flash.system.Security;
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;
	import flash.text.TextFieldType;
	import flash.text.TextFormat;
	import flash.text.TextFormatAlign;
	import flash.ui.Keyboard;
	import flash.ui.Mouse;
	import flash.utils.Timer;
	import flash.utils.getTimer;
	
	[SWF( width="1280", height="800")]
	public class Observatori extends Sprite
	{
		[Embed(source="/GFM_____.pfb", fontName = "myFont", mimeType = "application/x-font", fontWeight="normal", fontStyle="normal", 
		unicodeRange='U+0020-U+007A,U+0041-U+0059,U+0030-U+0039,U+002C,U+003A,U+00F1,U+003B,U+002E,U+00E0,U+00E8,U+00F2,U+00E1,U+00E9,U+00ED,U+00F3,U+00FA',
		advancedAntiAliasing="true", embedAsCFF="false")]public var myFont:String;  
		
		// --- ASSETS PATH ---
		
		private static const SERVERPATH:String ="C:\\SensorMio.exe";
		
		// -- ANIMATIONS PATH
		
		private static const VIDEO_WORLD1:String = "00_Caracas.png";
		private static const VIDEO_WORLD2:String = "01_Hong_Kong.png";
		private static const VIDEO_WORLD3:String = "02_San_Francisco.png";
		private static const VIDEO_WORLD4:String = "03_Toronto.png";
		private static const VIDEO_WORLD5:String = "04_Valencia.png";
		
		private static const VIDEO_WORLD1_OVER:String = "05_Caracas_OVER.png";
		private static const VIDEO_WORLD2_OVER:String = "06_Hong_Kong_OVER.png";
		private static const VIDEO_WORLD3_OVER:String = "07_San_Francisco_OVER.png";
		private static const VIDEO_WORLD4_OVER:String = "08_Toronto_OVER.png";
		private static const VIDEO_WORLD5_OVER:String = "09_Valencia_OVER.png";
		
		private static const PAN_WORLD:String ="10_world.jpg";
		private static const PAN_SCENE1:String ="11_scene1.jpg";
		private static const PAN_SCENE2:String ="12_scene2.jpg";
		private static const PAN_SCENE3:String ="13_scene3.jpg";
		private static const PAN_SCENE4:String ="14_scene4.jpg";
		private static const PAN_SCENE5:String ="15_scene5.jpg";
		
		//Caracas scene items
		private static const VIDEO_SCENE1_1:String = "of_1.gif";
		private static const VIDEO_SCENE1_2:String = "of_2.gif";
		private static const VIDEO_SCENE1_3:String = "of_3.gif";
		private static const VIDEO_SCENE1_4:String = "of_4.gif";
		private static const VIDEO_SCENE1_5:String = "of_5.gif";
		
		//Hong kong scene items
		private static const VIDEO_SCENE2_1:String = "of_1.gif";
		private static const VIDEO_SCENE2_2:String = "of_2.gif";
		private static const VIDEO_SCENE2_3:String = "of_3.gif";
		private static const VIDEO_SCENE2_4:String = "of_4.gif";
		private static const VIDEO_SCENE2_5:String = "of_5.gif";
		
		//San Francisco scene items
		private static const VIDEO_SCENE3_1:String = "of_1.gif";
		private static const VIDEO_SCENE3_2:String = "of_2.gif";
		private static const VIDEO_SCENE3_3:String = "of_3.gif";
		private static const VIDEO_SCENE3_4:String = "of_4.gif";
		private static const VIDEO_SCENE3_5:String = "of_5.gif";
		
		//Toronto scene items
		private static const VIDEO_SCENE4_1:String = "of_1.gif";
		private static const VIDEO_SCENE4_2:String = "of_2.gif";
		private static const VIDEO_SCENE4_3:String = "of_3.gif";
		private static const VIDEO_SCENE4_4:String = "of_4.gif";
		private static const VIDEO_SCENE4_5:String = "of_5.gif";
		
		//Valencia scene items
		private static const VIDEO_SCENE5_1:String = "val_1.gif";
		private static const VIDEO_SCENE5_2:String = "val_2.gif";
		private static const VIDEO_SCENE5_3:String = "val_3.gif";
		private static const VIDEO_SCENE5_4:String = "val_4.gif";
		private static const VIDEO_SCENE5_5:String = "val_5.gif";
		
		private static const VIDEO1:String = "screenSaver.swf";
		
		// --- IMAGES PATH
		
		private static const IMAGE_ERROR_1:String = "Error_sensor.png";
		private static const IMAGE_ERROR_2:String = "Error_Angles.png";
		private static const IMAGE_ERROR_3:String = "Error_Horizontal.png";
		
		private static const MASK:String = "Mask.png";
		private static const LOADING:String = "load.jpg";
		
		private static const IMAGE_INFO11:String = "info11.jpg";
		private static const IMAGE_INFO12:String = "info12.jpg";
		private static const IMAGE_INFO13:String = "info13.jpg";
		private static const IMAGE_INFO14:String = "info14.jpg";
		private static const IMAGE_INFO15:String = "info15.jpg";
		private static const IMAGE_INFO21:String = "info21.jpg";
		private static const IMAGE_INFO22:String = "info22.jpg";
		private static const IMAGE_INFO23:String = "info23.jpg";
		private static const IMAGE_INFO24:String = "info24.jpg";
		private static const IMAGE_INFO25:String = "info25.jpg";
		private static const IMAGE_INFO31:String = "info31.jpg";
		private static const IMAGE_INFO32:String = "info32.jpg";
		private static const IMAGE_INFO33:String = "info33.jpg";
		private static const IMAGE_INFO34:String = "info34.jpg";
		private static const IMAGE_INFO35:String = "info35.jpg";
		private static const IMAGE_INFO41:String = "info41.jpg";
		private static const IMAGE_INFO42:String = "info42.jpg";
		private static const IMAGE_INFO43:String = "info43.jpg";
		private static const IMAGE_INFO44:String = "info44.jpg";
		private static const IMAGE_INFO45:String = "info45.jpg";
		private static const IMAGE_INFO51:String = "info51.jpg";
		private static const IMAGE_INFO52:String = "info52.jpg";
		private static const IMAGE_INFO53:String = "info53.jpg";
		private static const IMAGE_INFO54:String = "info54.jpg";
		private static const IMAGE_INFO55:String = "info55.jpg";
		private static const IMAGE_COMPLETE1:String = "complete1.jpg";
		private static const IMAGE_COMPLETE2:String = "complete2.jpg";
		private static const IMAGE_COMPLETE3:String = "complete3.jpg";
		private static const IMAGE_COMPLETE4:String = "complete4.jpg";
		private static const IMAGE_COMPLETE5:String = "complete5.jpg";
		
		// --- STATIC IMAGE LOADERS ---
		
		public var loadersContext:LoaderContext = new LoaderContext();
		
		public var loader_world:Loader = new Loader();
		public var loader_scene1:Loader = new Loader();
		public var loader_scene2:Loader = new Loader();
		public var loader_scene3:Loader = new Loader();
		public var loader_scene4:Loader = new Loader();
		public var loader_scene5:Loader = new Loader();
		
		public var loader_Mask:Loader = new Loader();
		public var loader_Loading:Loader = new Loader();
		
		public var loader_info11:Loader = new Loader();
		public var loader_info12:Loader = new Loader();
		public var loader_info13:Loader = new Loader();
		public var loader_info14:Loader = new Loader();
		public var loader_info15:Loader = new Loader();
		public var loader_info21:Loader = new Loader();
		public var loader_info22:Loader = new Loader();
		public var loader_info23:Loader = new Loader();
		public var loader_info24:Loader = new Loader();
		public var loader_info25:Loader = new Loader();
		public var loader_info31:Loader = new Loader();
		public var loader_info32:Loader = new Loader();
		public var loader_info33:Loader = new Loader();
		public var loader_info34:Loader = new Loader();
		public var loader_info35:Loader = new Loader();
		public var loader_info41:Loader = new Loader();
		public var loader_info42:Loader = new Loader();
		public var loader_info43:Loader = new Loader();
		public var loader_info44:Loader = new Loader();
		public var loader_info45:Loader = new Loader();
		public var loader_info51:Loader = new Loader();
		public var loader_info52:Loader = new Loader();
		public var loader_info53:Loader = new Loader();
		public var loader_info54:Loader = new Loader();
		public var loader_info55:Loader = new Loader();
		public var loader_complete1:Loader = new Loader();
		public var loader_complete2:Loader = new Loader();
		public var loader_complete3:Loader = new Loader();
		public var loader_complete4:Loader = new Loader();
		public var loader_complete5:Loader = new Loader();
		
		public var loader_errorSensor:Loader = new Loader();
		public var loader_errorAngles:Loader = new Loader();
		public var loader_errorHorizontal:Loader = new Loader();
		
		public var loader_world_1:Loader = new Loader();
		public var loader_world_2:Loader = new Loader();
		public var loader_world_3:Loader = new Loader();
		public var loader_world_4:Loader = new Loader();
		public var loader_world_5:Loader = new Loader();
		public var loader_world_1_over:Loader = new Loader();
		public var loader_world_2_over:Loader = new Loader();
		public var loader_world_3_over:Loader = new Loader();
		public var loader_world_4_over:Loader = new Loader();
		public var loader_world_5_over:Loader = new Loader();
		
		public var loader_world_1p:Loader = new Loader();
		public var loader_world_2p:Loader = new Loader();
		public var loader_world_3p:Loader = new Loader();
		public var loader_world_4p:Loader = new Loader();
		public var loader_world_5p:Loader = new Loader();
		public var loader_world_1p_over:Loader = new Loader();
		public var loader_world_2p_over:Loader = new Loader();
		public var loader_world_3p_over:Loader = new Loader();;
		public var loader_world_4p_over:Loader = new Loader();
		public var loader_world_5p_over:Loader = new Loader();
		
		// --- DISPLAY STATIC IMAGES ---
		
		public var holder_world:Sprite = new Sprite();
		public var holder_scene1:Sprite = new Sprite();
		public var holder_scene2:Sprite = new Sprite();
		public var holder_scene3:Sprite = new Sprite();
		public var holder_scene4:Sprite = new Sprite();
		public var holder_scene5:Sprite = new Sprite();
		
		public var mask_Image:Sprite = new Sprite();
		
		public var loading_Image:Sprite = new Sprite();
		
		// World scene items #1
		public var world_1:Sprite = new Sprite();
		public var world_2:Sprite = new Sprite();
		public var world_3:Sprite = new Sprite();
		public var world_4:Sprite = new Sprite();
		public var world_5:Sprite = new Sprite();
		
		public var world_1_over:Sprite = new Sprite();
		public var world_2_over:Sprite = new Sprite();
		public var world_3_over:Sprite = new Sprite();
		public var world_4_over:Sprite = new Sprite();
		public var world_5_over:Sprite = new Sprite();
		
		// World scene items #2 (second image for the panorama respawn)
		public var world_1p:Sprite = new Sprite();
		public var world_2p:Sprite = new Sprite();
		public var world_3p:Sprite = new Sprite();
		public var world_4p:Sprite = new Sprite();
		public var world_5p:Sprite = new Sprite();
		
		public var world_1p_over:Sprite = new Sprite();
		public var world_2p_over:Sprite = new Sprite();
		public var world_3p_over:Sprite = new Sprite();
		public var world_4p_over:Sprite = new Sprite();
		public var world_5p_over:Sprite = new Sprite();
		
		//Scene #1 item info on visited
		public var info11_Image:Sprite = new Sprite();
		public var info12_Image:Sprite = new Sprite();
		public var info13_Image:Sprite = new Sprite();
		public var info14_Image:Sprite = new Sprite();
		public var info15_Image:Sprite = new Sprite();
		
		//Scene #2 item info on visited
		public var info21_Image:Sprite = new Sprite();
		public var info22_Image:Sprite = new Sprite();
		public var info23_Image:Sprite = new Sprite();
		public var info24_Image:Sprite = new Sprite();
		public var info25_Image:Sprite = new Sprite();
		
		//Scene #3 item info on visited
		public var info31_Image:Sprite = new Sprite();
		public var info32_Image:Sprite = new Sprite();
		public var info33_Image:Sprite = new Sprite();
		public var info34_Image:Sprite = new Sprite();
		public var info35_Image:Sprite = new Sprite();
		
		//Scene #4 item info on visited
		public var info41_Image:Sprite = new Sprite();
		public var info42_Image:Sprite = new Sprite();
		public var info43_Image:Sprite = new Sprite();
		public var info44_Image:Sprite = new Sprite();
		public var info45_Image:Sprite = new Sprite();
		
		//Scene #5 item info on visited
		public var info51_Image:Sprite = new Sprite();
		public var info52_Image:Sprite = new Sprite();
		public var info53_Image:Sprite = new Sprite();
		public var info54_Image:Sprite = new Sprite();
		public var info55_Image:Sprite = new Sprite();
		
		// Info display image showed when all the items are vistited in the same scene
		public var infoCompete1:Sprite = new Sprite();
		public var infoCompete2:Sprite = new Sprite();
		public var infoCompete3:Sprite = new Sprite();
		public var infoCompete4:Sprite = new Sprite();
		public var infoCompete5:Sprite = new Sprite();
		
		// Error tags
		public var errorSensor:Sprite = new Sprite();
		public var errorAngles:Sprite = new Sprite();
		public var errorHorizontal:Sprite = new Sprite();
		
		// --- GIFS ---
		
		public var scene1_1:GIFPlayer = new GIFPlayer(); 
		public var scene1_2:GIFPlayer = new GIFPlayer();
		public var scene1_3:GIFPlayer = new GIFPlayer();
		public var scene1_4:GIFPlayer = new GIFPlayer();
		public var scene1_5:GIFPlayer = new GIFPlayer();
		public var scene1_1p:GIFPlayer = new GIFPlayer();
		public var scene1_2p:GIFPlayer = new GIFPlayer();
		public var scene1_3p:GIFPlayer = new GIFPlayer();
		public var scene1_4p:GIFPlayer = new GIFPlayer();
		public var scene1_5p:GIFPlayer = new GIFPlayer();
		
		public var scene2_1:GIFPlayer = new GIFPlayer();
		public var scene2_2:GIFPlayer = new GIFPlayer();
		public var scene2_3:GIFPlayer = new GIFPlayer();
		public var scene2_4:GIFPlayer = new GIFPlayer();
		public var scene2_5:GIFPlayer = new GIFPlayer();
		public var scene2_1p:GIFPlayer = new GIFPlayer();
		public var scene2_2p:GIFPlayer = new GIFPlayer();
		public var scene2_3p:GIFPlayer = new GIFPlayer();
		public var scene2_4p:GIFPlayer = new GIFPlayer();
		public var scene2_5p:GIFPlayer = new GIFPlayer();
		
		public var scene3_1:GIFPlayer = new GIFPlayer();
		public var scene3_2:GIFPlayer = new GIFPlayer();
		public var scene3_3:GIFPlayer = new GIFPlayer();
		public var scene3_4:GIFPlayer = new GIFPlayer();
		public var scene3_5:GIFPlayer = new GIFPlayer();
		public var scene3_1p:GIFPlayer = new GIFPlayer();
		public var scene3_2p:GIFPlayer = new GIFPlayer();
		public var scene3_3p:GIFPlayer = new GIFPlayer();
		public var scene3_4p:GIFPlayer = new GIFPlayer();
		public var scene3_5p:GIFPlayer = new GIFPlayer();
		
		public var scene4_1:GIFPlayer = new GIFPlayer();
		public var scene4_2:GIFPlayer = new GIFPlayer();
		public var scene4_3:GIFPlayer = new GIFPlayer();
		public var scene4_4:GIFPlayer = new GIFPlayer();
		public var scene4_5:GIFPlayer = new GIFPlayer();
		public var scene4_1p:GIFPlayer = new GIFPlayer();
		public var scene4_2p:GIFPlayer = new GIFPlayer();
		public var scene4_3p:GIFPlayer = new GIFPlayer();
		public var scene4_4p:GIFPlayer = new GIFPlayer();
		public var scene4_5p:GIFPlayer = new GIFPlayer();
		
		public var scene5_1:GIFPlayer = new GIFPlayer();
		public var scene5_2:GIFPlayer = new GIFPlayer();
		public var scene5_3:GIFPlayer = new GIFPlayer();
		public var scene5_4:GIFPlayer = new GIFPlayer();
		public var scene5_5:GIFPlayer = new GIFPlayer();
		public var scene5_1p:GIFPlayer = new GIFPlayer();
		public var scene5_2p:GIFPlayer = new GIFPlayer();
		public var scene5_3p:GIFPlayer = new GIFPlayer();
		public var scene5_4p:GIFPlayer = new GIFPlayer();
		public var scene5_5p:GIFPlayer = new GIFPlayer();
		
		//  --- VIDEO PLAYERS ---
		
		//The loaders of the looped videos
		private var screensaverVideo:Loader = new Loader();
		
		// --- CONNECTION VARIABLES ---
		
		//Adress of the host that cotains the sensor data server, in this case localhost 
		public var LOCALIP:String ="127.0.0.1";
		
		//Port of the sensor data server, by default 62200, If changed here it must be changed in the server aswell
		public var PORT:int = 62200;
		
		//Socket of the conection
		public var socket:Socket = new Socket();
		
		public var canConect:Boolean = false;
		public var sensorData:String ="";
		
		//Temp fix to have enough buffer in the incoming data!!!
		private var charBuffer:String = "                                                                                                                ";
		//Find better options!!!
		
		// --- SENSOR VARIABLES ---
		
		// Actual values of the sensor formated for its use
		public var Heading:Number = 0;
		public var Roll:Number = 0;
		public var Pitch:Number = 0;
		
		// Acc sensor raw values
		public var Ax:Number = 0;
		public var Ay:Number = 0;
		public var Az:Number = 0;
		
		// Magnetic sensor raw values
		public var Mx:Number = 0;
		public var My:Number = 0;
		public var Mz:Number = 0;
		
		// Acc sensor raw values normalized [-1,+1]
		public var NormaAx:Number = 0;
		public var NormaAy:Number = 0;
		public var NormaAz:Number = 0;
		
		// Magnetic sensor raw values normalized [-1,+1]
		public var NormaMx:Number = 0;
		public var NormaMy:Number = 0;
		public var NormaMz:Number = 0;
		
		//Array that hold the acumulated roll and heading difference for dumping purposes
		private var rollvalues:Array = new Array(SAMPLEMEAN);
		private var headvalues:Array = new Array(SAMPLEMEAN);
		
		public var diffHeadAverage:Number = 0;
		public var rollAverage:Number = 0;
		
		//Current counter of the heading and roll
		private static var counterH:Number = 0;
		private static var counterR:Number = 0;
		
		private var validRoll:Boolean = false;
		private var validHead:Boolean = false;
		
		//Table of the variation of the magnetic field for Roll different from horizontal (each 10 degress, 0 - 360)
		public var ajustTildedHeading:ajusteRoll = new ajusteRoll();
		
		//Set offset vlaues for the videos
		public var offSet:ImageOffsets = new ImageOffsets();
		
		//Y offset for the background image
		public var MIDDLEHOLDERY:int = -520;
		
		//Number of pixels per degrees moved on the x axis
		public var RATIODEGRESSX:Number = 10;
		
		//Number of pixels per degrees moved on the y axis
		public var RATIODEGRESSY:Number = 15;
		
		// Screensaver delay: 300 seconds, 5 min
		private static const SCREENTIME:Number = 300000;	
		
		// IMAGES OVER DELAY 
		private static const DELAY:Number = 5000;
		
		//Number of samples to calculate the mean value
		public var SAMPLEMEAN:Number = 20;
		
		//Minimal value of difference of heading to be counted as movement
		public var MOVE_THRESHOLD:Number = 0.25;
		
		
		
		// ---  STATE  ---
		
		//The current active state in the FMS
		private var state:Number = 0;// 7 states: 0 to 6
		
		//Only calls the state change once inside the main loop
		private var firstCallState:Boolean = true;
		
		//If we had succeded looking all the actions in one scene
		private var allVisited:Boolean = false;
		
		//Previous time, for running the scrensaver on idle
		public var prevTime:int = 0;
		public var oldWorldTime:int = 0;
		public var oldActivityTime:int = 0;
		public var initialTimeInfo:int = 0;
		
		public var previousLocation:Number = 1;
		public var previousActivity:Number = 0;
		
		public var animation1:Boolean = false;
		public var animation2:Boolean = false;
		public var animation3:Boolean = false;
		public var animation4:Boolean = false;
		public var animation5:Boolean = false;
		public var showInfo:Number = 0;
		
		//Central screen rectangule, to check if intersected with the objected of the scene
		private var centralCross:Rectangle = new Rectangle(590, 350, 100, 100);// (1280/2) => 640 - 50 (100/2) = 462
		
		//Texfield for the HUD
		public var infoTextInfo:TextField = new TextField();
		public var infoTextOver:TextField = new TextField();
		public var perLoaded:TextField = new TextField();
		
		//Text format for the textfields
		public var textFormat1:TextFormat = new TextFormat("myFont", 23);
		
		public var textFormat2:TextFormat = new TextFormat("myFont", 60);
	
		public var starting:Boolean = true;
		
		// FER
		public var configurando:Boolean = false;
		public var console:TextField = new TextField();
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
		
		public var confState:Number = 0;
		
		public var configMatrix:Vector.<Number> = new Vector.<Number>(48);
		public var so:SharedObject;
		
		public function ferCargarConfiguracion():void {
			so = SharedObject.getLocal("userData");
			if (so==null) {
				trace("so == null");
				ferResetConfiguracion();
				// guardar config, para tener instancia (aunque sea la inicial)
				ferGuardarConfiguracion();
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
			}
		}
		
		public function ferGuardarConfiguracion():void {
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
			so.flush();
		}

		public function ferResetConfiguracion() {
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
		}
		// -- FER
		
		
		public function Observatori()
		{
			// FER -- Cargar configuracion
			configurando=false;
			ferCargarConfiguracion();
			stage.addEventListener(KeyboardEvent.KEY_DOWN, teclaConfiguracion);
			
			//IMPORTANT PERFORMACE SETUP!!!
			loadersContext.imageDecodingPolicy = ImageDecodingPolicy.ON_LOAD;
			
			// Background stage settings
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.align = StageAlign.TOP_LEFT;
			stage.scaleMode = StageScaleMode.NO_SCALE;
			Mouse.hide();
			
			//Sets the loading screen load the GIF aminations
			preLoad();
			
			//add images listeners
			addImageListeners();
			
			//Background app image settings: initial pos, scale
			backgroundImagesSetup();
			
			//Videos settings: initial pos, scale, alpha
			videosSetup();
			
			//Textfield settings: 
			texfieldsSetup();
			
			//Error info images setup
			errorSetup();
			
			//Reset array's sensor data
			initArray(rollvalues);
			initArray(headvalues);
			
			//add all the objects
			addChild(screensaverVideo);
			
			addChild(holder_world);
			addChild(holder_scene1);
			addChild(holder_scene2);
			addChild(holder_scene3);
			addChild(holder_scene4);
			addChild(holder_scene5);
			
			addChild(world_1);
			addChild(world_2);
			addChild(world_3);
			addChild(world_4);
			addChild(world_5);
			
			addChild(world_1_over);
			addChild(world_2_over);
			addChild(world_3_over);
			addChild(world_4_over);
			addChild(world_5_over);
			
			addChild(scene1_1);
			addChild(scene1_2);
			addChild(scene1_3);
			addChild(scene1_4);
			addChild(scene1_5);
			addChild(scene2_1);
			addChild(scene2_2);
			addChild(scene2_3);
			addChild(scene2_4);
			addChild(scene2_5);
			addChild(scene3_1);
			addChild(scene3_2);
			addChild(scene3_3);
			addChild(scene3_4);
			addChild(scene3_5);
			addChild(scene4_1);
			addChild(scene4_2);
			addChild(scene4_3);
			addChild(scene4_4);
			addChild(scene4_5);
			addChild(scene5_1);
			addChild(scene5_2);
			addChild(scene5_3);
			addChild(scene5_4);
			addChild(scene5_5);
			
			addChild(world_1p_over);
			addChild(world_2p_over);
			addChild(world_3p_over);
			addChild(world_4p_over);
			addChild(world_5p_over);
			
			addChild(world_1p);
			addChild(world_2p);
			addChild(world_3p);
			addChild(world_4p);
			addChild(world_5p);
			
			addChild(scene1_1p);
			addChild(scene1_2p);
			addChild(scene1_3p);
			addChild(scene1_4p);
			addChild(scene1_5p);
			addChild(scene2_1p);
			addChild(scene2_2p);
			addChild(scene2_3p);
			addChild(scene2_4p);
			addChild(scene2_5p);
			addChild(scene3_1p);
			addChild(scene3_2p);
			addChild(scene3_3p);
			addChild(scene3_4p);
			addChild(scene3_5p);
			addChild(scene4_1p);
			addChild(scene4_2p);
			addChild(scene4_3p);
			addChild(scene4_4p);
			addChild(scene4_5p);
			addChild(scene5_1p);
			addChild(scene5_2p);
			addChild(scene5_3p);
			addChild(scene5_4p);
			addChild(scene5_5p);
			
			addChild(mask_Image);
			addChild(infoTextInfo);
			addChild(infoTextOver);
			
			addChild(info11_Image);
			addChild(info12_Image);
			addChild(info13_Image);
			addChild(info14_Image);
			addChild(info15_Image);
			addChild(info21_Image);
			addChild(info22_Image);
			addChild(info23_Image);
			addChild(info24_Image);
			addChild(info25_Image);
			addChild(info31_Image);
			addChild(info32_Image);
			addChild(info33_Image);
			addChild(info34_Image);
			addChild(info35_Image);
			addChild(info41_Image);
			addChild(info42_Image);
			addChild(info43_Image);
			addChild(info44_Image);
			addChild(info45_Image);
			addChild(info51_Image);
			addChild(info52_Image);
			addChild(info53_Image);
			addChild(info54_Image);
			addChild(info55_Image);
			
			addChild(infoCompete1);
			addChild(infoCompete2);
			addChild(infoCompete3);
			addChild(infoCompete4);
			addChild(infoCompete5);
			
			addChild(errorSensor);
			addChild(errorAngles);
			addChild(errorHorizontal);
			
			addChild(loading_Image); 
			addChild(perLoaded);

			loading_Image.visible = true;
			
			addChild(console);
			//Run the sever that captures the sensor values
			initServer();  
			
			//Connect to the data sever
			runComms();
			
			// Use a frame rate for the application
			stage.frameRate = 26;
			
			// Choose 12.5 updates per second
			var updateInterval:int = 80;
			var myTimer:Timer = new Timer(updateInterval, 0);
			myTimer.addEventListener(TimerEvent.TIMER, updateControls);
			myTimer.start();
			prevTime = getTimer();
		}
		
		// --- LOADER HANDLERS ---
		
		private function worldLoaded(event:Event):void
		{
			//Load 2 images the first one: sets on x = 0, the second one: sets on x = first image x size
			//Sets both images onto aSprite tha acts as holder and is this holder who is added to the stage
			var image1:Bitmap = (Bitmap)(loader_world.content);
			var image2:Bitmap = new Bitmap(image1.bitmapData.clone());
			holder_world.addChild(image1);
			holder_world.addChild(image2);
			image1.x = 0;
			image2.x = image1.width;	
			holder_world.x = 0;
			holder_world.y = MIDDLEHOLDERY;	
			loader_world.contentLoaderInfo.removeEventListener(Event.COMPLETE, worldLoaded);
		}
		
		private function scene1Loaded(event:Event):void
		{
			var image3:Bitmap = (Bitmap)(loader_scene1.content);
			var image4:Bitmap = new Bitmap(image3.bitmapData.clone());
			holder_scene1.addChild(image3);
			holder_scene1.addChild(image4);
			image3.x = 0;
			image4.x = image3.width;	
			holder_scene1.x = 0;
			holder_scene1.y = MIDDLEHOLDERY;
			loader_scene1.contentLoaderInfo.removeEventListener(Event.COMPLETE, scene1Loaded);
		}
		
		private function scene2Loaded(event:Event):void
		{
			var image5:Bitmap = (Bitmap)(loader_scene2.content);
			var image6:Bitmap = new Bitmap(image5.bitmapData.clone());
			holder_scene2.addChild(image5);
			holder_scene2.addChild(image6);
			image5.x = 0;
			image6.x = image5.width;	
			holder_scene2.x = 0;
			holder_scene2.y = MIDDLEHOLDERY;
			loader_scene2.contentLoaderInfo.removeEventListener(Event.COMPLETE, scene2Loaded);
		}
		
		private function scene3Loaded(event:Event):void
		{
			var image7:Bitmap = (Bitmap)(loader_scene3.content);
			var image8:Bitmap = new Bitmap(image7.bitmapData.clone());
			holder_scene3.addChild(image7);
			holder_scene3.addChild(image8);
			image7.x = 0;
			image8.x = image8.width;	
			holder_scene3.x = 0;
			holder_scene3.y = MIDDLEHOLDERY;	
			loader_scene3.contentLoaderInfo.removeEventListener(Event.COMPLETE, scene3Loaded);
		}
		
		private function scene4Loaded(event:Event):void
		{
			var image9:Bitmap = (Bitmap)(loader_scene4.content);
			var image10:Bitmap = new Bitmap(image9.bitmapData.clone());
			holder_scene4.addChild(image9);
			holder_scene4.addChild(image10);
			image9.x = 0;
			image10.x = image9.width;	
			holder_scene4.x = 0;
			holder_scene4.y = MIDDLEHOLDERY;	
			loader_scene4.contentLoaderInfo.removeEventListener(Event.COMPLETE, scene4Loaded);
		}
		
		private function scene5Loaded(event:Event):void
		{
			var image11:Bitmap = (Bitmap)(loader_scene5.content);
			var image12:Bitmap = new Bitmap(image11.bitmapData.clone());
			holder_scene5.addChild(image11);
			holder_scene5.addChild(image12);
			image11.x = 0;
			image12.x = image11.width;	
			holder_scene5.x = 0;
			holder_scene5.y = MIDDLEHOLDERY;
			loader_scene5.contentLoaderInfo.removeEventListener(Event.COMPLETE, scene5Loaded);
		}
		
		private function onLoadLOADING(event:Event):void
		{
			//Set the loading screen
			loading_Image.addChild(loader_Loading.content);
			loader_Loading.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadLOADING);
			//Load just the first GIF
			scene1_1.load( new URLRequest(VIDEO_SCENE1_1) );
		}
			
		//Load every GIF animation(each take several seconds to be processed) and show its percentage on screen
		private function loadAnimations():void
		{
			var per:Number = GIFPlayer.getLoaded()*2;
			perLoaded.text = per + " %";
			
			if(per == 2)
			{
				scene1_2.load( new URLRequest(VIDEO_SCENE1_2) );
			}
			
			if(per == 4)
			{
				scene1_3.load( new URLRequest(VIDEO_SCENE1_3) );
			}
			
			if(per == 6)
			{
				scene1_4.load( new URLRequest(VIDEO_SCENE1_4) );
			}
			
			if(per == 8)
			{
				scene1_5.load( new URLRequest(VIDEO_SCENE1_5) );
			}
			
			if(per == 10)
			{
				scene1_1p.load( new URLRequest(VIDEO_SCENE1_1) );
			}
			
			if(per == 12)
			{
				scene1_2p.load( new URLRequest(VIDEO_SCENE1_2) );
			}
			if(per == 14)
			{
				scene1_3p.load( new URLRequest(VIDEO_SCENE1_3) );
			}
			
			if(per == 16)
			{
				scene1_4p.load( new URLRequest(VIDEO_SCENE1_4) );
			}
			
			if(per == 18)
			{
				scene1_5p.load( new URLRequest(VIDEO_SCENE1_5) );
			}
			
			if(per == 20)
			{
				scene2_1.load( new URLRequest(VIDEO_SCENE2_1) );
			}
			
			if(per == 22)
			{
				scene2_2.load( new URLRequest(VIDEO_SCENE2_2) );
			}
			
			if(per == 24)
			{
				scene2_3.load( new URLRequest(VIDEO_SCENE2_3) );
			}
			
			if(per == 26)
			{
				scene2_4.load( new URLRequest(VIDEO_SCENE2_4) );
			}
			
			if(per == 28)
			{
				scene2_5.load( new URLRequest(VIDEO_SCENE2_5) );
			}
			
			if(per == 30)
			{
				scene2_1p.load( new URLRequest(VIDEO_SCENE2_1) );
			}
			
			if(per == 32)
			{
				scene2_2p.load( new URLRequest(VIDEO_SCENE2_2) );
			}
			
			if(per == 34)
			{
				scene2_3p.load( new URLRequest(VIDEO_SCENE2_3) );
			}
			
			if(per == 36)
			{
				scene2_4p.load( new URLRequest(VIDEO_SCENE2_4) );
			}
			
			if(per == 38)
			{
				scene2_5p.load( new URLRequest(VIDEO_SCENE2_5) );
			}
			
			if(per == 40)
			{
				scene3_1.load( new URLRequest(VIDEO_SCENE3_1) );
			}
			
			if(per == 42)
			{
				scene3_2.load( new URLRequest(VIDEO_SCENE3_2) );
			}
			
			if(per == 44)
			{
				scene3_3.load( new URLRequest(VIDEO_SCENE3_3) );
			}
			
			if(per == 46)
			{
				scene3_4.load( new URLRequest(VIDEO_SCENE3_4) );
			}
			
			if(per == 48)
			{
				scene3_5.load( new URLRequest(VIDEO_SCENE3_5) );
			}
			
			if(per == 50)
			{
				scene3_1p.load( new URLRequest(VIDEO_SCENE3_1) );
			}
			
			if(per == 52)
			{
				scene3_2p.load( new URLRequest(VIDEO_SCENE3_2) );
			}
			
			if(per == 54)
			{
				scene3_3p.load( new URLRequest(VIDEO_SCENE3_3) );
			}
			
			if(per == 56)
			{
				scene3_4p.load( new URLRequest(VIDEO_SCENE3_4) );
			}
			
			if(per == 58)
			{
				scene3_5p.load( new URLRequest(VIDEO_SCENE3_5) );
			}
			
			if(per == 60)
			{
				scene4_1.load( new URLRequest(VIDEO_SCENE4_1) );
			}
			
			if(per == 62)
			{
				scene4_2.load( new URLRequest(VIDEO_SCENE4_2) );
			}
			
			if(per == 64)
			{
				scene4_3.load( new URLRequest(VIDEO_SCENE4_3) );
			}
			
			if(per == 66)
			{
				scene4_4.load( new URLRequest(VIDEO_SCENE4_4) );
			}
			
			if(per == 68)
			{
				scene4_5.load( new URLRequest(VIDEO_SCENE4_5) );
			}
			
			if(per == 70)
			{
				scene4_1p.load( new URLRequest(VIDEO_SCENE4_1) );
			}
			
			if(per == 72)
			{
				scene4_2p.load( new URLRequest(VIDEO_SCENE4_2) );
			}
			
			if(per == 74)
			{
				scene4_3p.load( new URLRequest(VIDEO_SCENE4_3) );
			}
			
			if(per == 76)
			{
				scene4_4p.load( new URLRequest(VIDEO_SCENE4_4) );
			}
			
			if(per == 78)
			{
				scene4_5p.load( new URLRequest(VIDEO_SCENE4_5) );
			}
			
			if(per == 80)
			{
				scene5_1.load( new URLRequest(VIDEO_SCENE5_1) );
			}
			
			if(per == 82)
			{
				scene5_2.load( new URLRequest(VIDEO_SCENE5_2) );
			}
			
			if(per == 84)
			{
				scene5_3.load( new URLRequest(VIDEO_SCENE5_3) );
			}
			
			if(per == 86)
			{
				scene5_4.load( new URLRequest(VIDEO_SCENE5_4) );
			}
			
			if(per == 88)
			{
				scene5_5.load( new URLRequest(VIDEO_SCENE5_5) );
			}
			
			if(per == 90)
			{
				scene5_1p.load( new URLRequest(VIDEO_SCENE5_1) );
			}
			
			if(per == 92)
			{
				scene5_2p.load( new URLRequest(VIDEO_SCENE5_2) );
			}
			
			if(per == 94)
			{
				scene5_3p.load( new URLRequest(VIDEO_SCENE5_3) );
			}
			
			if(per == 96)
			{
				scene5_4p.load( new URLRequest(VIDEO_SCENE5_4) );
			}
			
			if(per == 98)
			{
				scene5_5p.load( new URLRequest(VIDEO_SCENE5_5) );
			}
		}
		
		private function onLoadMask(event:Event):void
		{
			mask_Image.addChild(loader_Mask.content);
			loader_Mask.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadMask);
		}
		
		private function onLoadInfo11(event:Event):void
		{
			info11_Image.addChild(loader_info11.content);
			loader_info11.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo11);
		}
		
		private function onLoadInfo12(event:Event):void
		{
			info12_Image.addChild(loader_info12.content);
			loader_info12.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo12);
		}
		
		private function onLoadInfo13(event:Event):void
		{
			info13_Image.addChild(loader_info13.content);
			loader_info13.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo13);
		}
		
		private function onLoadInfo14(event:Event):void
		{
			info14_Image.addChild(loader_info14.content);
			loader_info14.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo14);
		}
		
		private function onLoadInfo15(event:Event):void
		{
			info15_Image.addChild(loader_info15.content);
			loader_info15.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo15);
		}
		
		private function onLoadInfo21(event:Event):void
		{
			info21_Image.addChild(loader_info21.content);
			loader_info21.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo21);
		}
		
		private function onLoadInfo22(event:Event):void
		{
			info22_Image.addChild(loader_info22.content);
			loader_info22.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo22);
		}
		
		private function onLoadInfo23(event:Event):void
		{
			info23_Image.addChild(loader_info23.content);
			loader_info23.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo23);
		}
		
		private function onLoadInfo24(event:Event):void
		{
			info24_Image.addChild(loader_info24.content);
			loader_info24.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo24);
		}
		
		private function onLoadInfo25(event:Event):void
		{
			info25_Image.addChild(loader_info25.content);
			loader_info25.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo25);
		}
		
		private function onLoadInfo31(event:Event):void
		{
			info31_Image.addChild(loader_info31.content);
			loader_info31.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo31);
		}
		
		private function onLoadInfo32(event:Event):void
		{
			info32_Image.addChild(loader_info32.content);
			loader_info32.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo32);
		}
		
		private function onLoadInfo33(event:Event):void
		{
			info33_Image.addChild(loader_info33.content);
			loader_info33.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo33);
		}
		
		private function onLoadInfo34(event:Event):void
		{
			info34_Image.addChild(loader_info34.content);
			loader_info34.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo34);
		}
		
		private function onLoadInfo35(event:Event):void
		{
			info35_Image.addChild(loader_info35.content);
			loader_info35.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo35);
		}
		
		private function onLoadInfo41(event:Event):void
		{
			info41_Image.addChild(loader_info41.content);
			loader_info41.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo41);
		}
		
		private function onLoadInfo42(event:Event):void
		{
			info42_Image.addChild(loader_info42.content);
			loader_info42.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo42);
		}
		
		private function onLoadInfo43(event:Event):void
		{
			info43_Image.addChild(loader_info43.content);
			loader_info43.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo43);
		}
		
		private function onLoadInfo44(event:Event):void
		{
			info44_Image.addChild(loader_info44.content);
			loader_info44.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo44);
		}
		
		private function onLoadInfo45(event:Event):void
		{
			info45_Image.addChild(loader_info45.content);
			loader_info45.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo45);
		}
		
		private function onLoadInfo51(event:Event):void
		{
			info51_Image.addChild(loader_info51.content);
			loader_info51.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo51);
		}
		
		private function onLoadInfo52(event:Event):void
		{
			info52_Image.addChild(loader_info52.content);
			loader_info52.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo52);
		}
		
		private function onLoadInfo53(event:Event):void
		{
			info53_Image.addChild(loader_info53.content);
			loader_info53.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo53);
		}
		
		private function onLoadInfo54(event:Event):void
		{
			info54_Image.addChild(loader_info54.content);
			loader_info54.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo54);
		}
		
		private function onLoadInfo55(event:Event):void
		{
			info55_Image.addChild(loader_info55.content);
			loader_info55.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadInfo55);
		}
		
		private function onLoadComplete1(event:Event):void
		{
			infoCompete1.addChild(loader_complete1.content);
			loader_complete1.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadComplete1);
		}
		
		private function onLoadComplete2(event:Event):void
		{
			infoCompete2.addChild(loader_complete2.content);
			loader_complete2.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadComplete2);
		}
		
		private function onLoadComplete3(event:Event):void
		{
			infoCompete3.addChild(loader_complete3.content);
			loader_complete3.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadComplete3);
		}
		
		private function onLoadComplete4(event:Event):void
		{
			infoCompete4.addChild(loader_complete4.content);
			loader_complete4.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadComplete4);
		}
		
		private function onLoadComplete5(event:Event):void
		{
			infoCompete5.addChild(loader_complete5.content);
			loader_complete5.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadComplete5);
		}
		
		//-------------------------------
		
		private function onLoadWorld_1(event:Event):void
		{
			world_1.addChild(loader_world_1.content);
			loader_world_1.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_1);
		}
		
		private function onLoadWorld_2(event:Event):void
		{
			world_2.addChild(loader_world_2.content);
			loader_world_2.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_2);
		}
		
		private function onLoadWorld_3(event:Event):void
		{
			world_3.addChild(loader_world_3.content);
			loader_world_3.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_3);
		}
		
		private function onLoadWorld_4(event:Event):void
		{
			world_4.addChild(loader_world_4.content);
			loader_world_4.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_4);
		}
		
		private function onLoadWorld_5(event:Event):void
		{
			world_5.addChild(loader_world_5.content);
			loader_world_5.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_5);
		}
		
		private function onLoadWorld_1_over(event:Event):void
		{
			world_1_over.addChild(loader_world_1_over.content);
			loader_world_1_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_1_over);
		}
		
		private function onLoadWorld_2_over(event:Event):void
		{
			world_2_over.addChild(loader_world_2_over.content);
			loader_world_2_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_2_over);
		}
		
		private function onLoadWorld_3_over(event:Event):void
		{
			world_3_over.addChild(loader_world_3_over.content);
			loader_world_3_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_3_over);
		}
		
		private function onLoadWorld_4_over(event:Event):void
		{
			world_4_over.addChild(loader_world_4_over.content);
			loader_world_4_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_4_over);
		}
		
		private function onLoadWorld_5_over(event:Event):void
		{
			world_5_over.addChild(loader_world_5_over.content);
			loader_world_5_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_5_over);
		}
		
		private function onLoadWorld_1p(event:Event):void
		{
			world_1p.addChild(loader_world_1p.content);
			loader_world_1p.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_1p);
		}
		
		private function onLoadWorld_2p(event:Event):void
		{
			world_2p.addChild(loader_world_2p.content);
			loader_world_2p.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_2p);
		}
		
		private function onLoadWorld_3p(event:Event):void
		{
			world_3p.addChild(loader_world_3p.content);
			loader_world_3p.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_3p);
		}
		
		private function onLoadWorld_4p(event:Event):void
		{
			world_4p.addChild(loader_world_4p.content);
			loader_world_4p.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_4p);
		}
		
		private function onLoadWorld_5p(event:Event):void
		{
			world_5p.addChild(loader_world_5p.content);
			loader_world_5p.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_5p);
		}
		
		private function onLoadWorld_1p_over(event:Event):void
		{
			world_1p_over.addChild(loader_world_1p_over.content);
			loader_world_1_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_1p_over);
		}
		
		private function onLoadWorld_2p_over(event:Event):void
		{
			world_2p_over.addChild(loader_world_2p_over.content);
			loader_world_2_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_2p_over);
		}
		
		private function onLoadWorld_3p_over(event:Event):void
		{
			world_3p_over.addChild(loader_world_3p_over.content);
			loader_world_3_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_3p_over);
		}
		
		private function onLoadWorld_4p_over(event:Event):void
		{
			world_4p_over.addChild(loader_world_4p_over.content);
			loader_world_4_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_4p_over);
		}
		
		private function onLoadWorld_5p_over(event:Event):void
		{
			world_5p_over.addChild(loader_world_5p_over.content);
			loader_world_5_over.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadWorld_5p_over);
		}
		
		private function onLoadErrorSensor(event:Event):void
		{
			errorSensor.addChild(loader_errorSensor.content);
			loader_errorSensor.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadErrorSensor);
		}
		
		private function onLoadErrorAngles(event:Event):void
		{
			errorAngles.addChild(loader_errorAngles.content);
			loader_errorAngles.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadErrorAngles);
		}
		
		private function onLoadErrorHorizontal(event:Event):void
		{
			errorHorizontal.addChild(loader_errorHorizontal.content);
			loader_errorHorizontal.contentLoaderInfo.removeEventListener(Event.COMPLETE, onLoadErrorHorizontal);
		}
		
		// --- MAIN LOOP STATE MACHINE ---
		
		private function updateControls(e:TimerEvent):void
		{		
			//If the program if starting /loading its assets, we dont go to the main loop until everething its loades
			if(starting)
			{
				loadAnimations();
				
				//If all GIF/Images loaded, remove loading info.
				if( (configurando) || ((GIFPlayer.getLoaded()*2)==100) ) // -fer-
				{
					removeChild(loading_Image);
					removeChild(perLoaded);
					starting = false;
				}
			}
			else
			{
				// Update controls here; Force the controls to be updated on screen
				enterFrameHandler();
			}
			
			e.updateAfterEvent();
		}
		
		
		private function enterFrameHandler():void
		{
			// --fer--
			this.panelConfiguracion();
			
			//Get Time
			if( ( (getTimer() - prevTime) > SCREENTIME) && (state != 0) )
			{
				firstCallState = true;
				state = 0;
			}
			
			if ( (state == 0) || (state == 1) || (state == 2) || (state == 3) || (state == 4) || (state == 5) || (state == 6)  )
			{
				UpdateSensorData();
				//screensaver
				if(state == 0)
				{
					if(firstCallState)
					{	
						hideAllMedia();
						screensaverVideo.visible = true;
						screensaverVideo.load( new URLRequest(VIDEO1));
						firstCallState = false;
					}
					
					if( diffHeadAverage > MOVE_THRESHOLD )
					{
						resetMainTimers();
						screensaverVideo.unloadAndStop(false);
						firstCallState = true;
						state = 1;
					}
				}
				
				//World selection
				if(state == 1)
				{
					if(firstCallState)
					{
						hideAllMedia();
						mask_Image.visible = true;
						holder_world.visible = true;
						infoTextInfo.visible = true;
						infoTextOver.visible = true;
						firstCallState = false;
						previousLocation = 1;
						previousActivity = 0;
						resetMainTimers();
					}
					updateScreen(holder_world);
					checkWorldTime(checkWorldSelection());
				}
				
				//Scene #1 selection
				if(state == 2)
				{
					if(allVisited)
					{
						infoCompete1.visible = true;
						
						if( (getTimer() - prevTime) > DELAY )
						{
							state = 1;
							firstCallState = true;
							allVisited = false;
						}
					}
					else
					{
						if(firstCallState)
						{
							hideAllMedia();
							mask_Image.visible = true;
							holder_scene1.visible = true;
							infoTextInfo.visible = true;
							infoTextOver.visible = true;
							playScene1();
							firstCallState = false;
							resetCount();
							resetMainTimers();
						}
						
						if(showInfo == 0)
						{
							updateScreen(holder_scene1);
							checkSceneTime(checkSceneAction());
							updateHUD();
						}
						else
						{
							resetMainTimers();
							swichtImageVisibility(showInfo, true);
							
							if( (getTimer() - initialTimeInfo) > DELAY )//After 5 secs hide the info image
							{
								swichtImageVisibility(showInfo, false);
								showInfo = 0;
								checkComplete();
							}
						}
					}
				}
				
				//Scene #2 selection
				if(state == 3)
				{
					//First: check if we had visited all the actions in the scene
					if(allVisited)
					{
						infoCompete2.visible = true;
						//If so we show a message during 5 secs
						if( (getTimer() - prevTime) > DELAY )
						{
							state = 1;
							firstCallState = true;
							allVisited = false;
						}
					}
						//If still remains scenes to visit
					else
					{
						//Called once when we enter in this state for another state, basic state setting
						if(firstCallState)
						{
							hideAllMedia();
							mask_Image.visible = true;
							holder_scene2.visible = true;
							infoTextInfo.visible = true;
							infoTextOver.visible = true;
							playScene2();
							firstCallState = false;
							resetCount();
							resetMainTimers();
						}
						
						//If we do not have to show info from an action image from the scene:
						//Update graphics: Images, videos, HUD
						//Check if we are over an action image
						if(showInfo == 0)
						{
							updateScreen(holder_scene2);
							checkSceneTime(checkSceneAction());
							updateHUD();
						}
						else
						{
							//Show info image about the action we were focus on
							resetMainTimers();
							swichtImageVisibility(showInfo, true);
							
							//After 5 secs hide the info image
							if( (getTimer() - initialTimeInfo) > DELAY )
							{
								swichtImageVisibility(showInfo, false);
								showInfo = 0;
								//Check if we are done with this scene (5 action images watched)
								checkComplete();
							}
						}
					}
				}
				
				//Scene #3 selection
				if(state == 4)
				{
					if(allVisited)
					{
						infoCompete3.visible = true;
						
						if( (getTimer() - prevTime) > DELAY )
						{
							state = 1;
							firstCallState = true;
							allVisited = false;
						}
					}
					else
					{
						if(firstCallState)
						{
							hideAllMedia();
							mask_Image.visible = true;
							holder_scene3.visible = true;
							infoTextInfo.visible = true;
							infoTextOver.visible = true;
							playScene3();
							firstCallState = false;
							resetCount();
							resetMainTimers();
						}
						
						if(showInfo == 0)
						{
							updateScreen(holder_scene3);
							checkSceneTime(checkSceneAction());
							updateHUD();
						}
						else
						{
							resetMainTimers();
							swichtImageVisibility(showInfo, true);
							
							if( (getTimer() - initialTimeInfo) > DELAY )//After 5 secs hide the info image
							{
								swichtImageVisibility(showInfo, false);
								showInfo = 0;
								checkComplete();
							}
						}
					}
				}
				
				//Scene #4 selection
				if(state == 5)
				{
					if(allVisited)
					{
						infoCompete4.visible = true;
						
						if( (getTimer() - prevTime) > DELAY )
						{
							state = 1;
							firstCallState = true;
							allVisited = false;
						}
					}
					else
					{
						if(firstCallState)
						{
							hideAllMedia();
							mask_Image.visible = true;
							holder_scene4.visible = true;
							infoTextInfo.visible = true;
							infoTextOver.visible = true;
							playScene4();
							firstCallState = false;
							resetCount();
							resetMainTimers();
						}
						
						if(showInfo == 0)
						{
							updateScreen(holder_scene4);
							checkSceneTime(checkSceneAction());
							updateHUD();
						}
						else
						{
							resetMainTimers();
							swichtImageVisibility(showInfo, true);
							
							if( (getTimer() - initialTimeInfo) > DELAY )//After 5 secs hide the info image
							{
								swichtImageVisibility(showInfo, false);
								showInfo = 0;
								checkComplete();
							}
						}
					}
				}
				
				//Scene #5 selection
				if(state == 6)
				{
					if(allVisited)
					{
						infoCompete5.visible = true;
						
						if( (getTimer() - prevTime) > DELAY )
						{
							state = 1;
							firstCallState = true;
							allVisited = false;
						}
					}
					else
					{
						if(firstCallState)
						{
							hideAllMedia();
							mask_Image.visible = true;
							holder_scene5.visible = true;
							infoTextInfo.visible = true;
							infoTextOver.visible = true;
							playScene5();
							firstCallState = false;
							resetCount();
							resetMainTimers();
						}
						
						if(showInfo == 0)
						{
							updateScreen(holder_scene5);
							checkSceneTime(checkSceneAction());
							updateHUD();
						}
						else
						{
							resetMainTimers();
							swichtImageVisibility(showInfo, true);
							
							if( (getTimer() - initialTimeInfo) > DELAY )//After 5 secs hide the info image
							{
								swichtImageVisibility(showInfo, false);
								showInfo = 0;
								checkComplete();
							}
						}
					}
				}
				
			}
			else
			{
				trace("Bad stage transition")
			}
			
		}
		
		// --- MAIN LOOP FUCNTIONS ---
		
		//Resets or Updates to the current time all the timers holders.
		private function resetMainTimers():void
		{
			prevTime = getTimer();
			oldWorldTime = prevTime;
			oldActivityTime = prevTime;
		}
		
		//Change the visivility of the info image, depending of the state and the image on the panorama select the proper image to treat.
		private function swichtImageVisibility(item:Number, on:Boolean):void
		{
			if(state == 2)
			{
				if(item == 1)
				{
					info11_Image.visible = on;
				}
				if(item == 2)
				{
					info12_Image.visible = on;
				}
				if(item == 3)
				{
					info13_Image.visible = on;
				}
				if(item == 4)
				{
					info14_Image.visible = on;
				}
				if(item == 5)
				{
					info15_Image.visible = on;
				}
			}
			if(state == 3)
			{
				if(item == 1)
				{
					info21_Image.visible = on;
				}
				if(item == 2)
				{
					info22_Image.visible = on;
				}
				if(item == 3)
				{
					info23_Image.visible = on;
				}
				if(item == 4)
				{
					info24_Image.visible = on;
				}
				if(item == 5)
				{
					info25_Image.visible = on;
				}
			}
			if(state == 4)
			{
				if(item == 1)
				{
					info31_Image.visible = on;
				}
				if(item == 2)
				{
					info32_Image.visible = on;
				}
				if(item == 3)
				{
					info33_Image.visible = on;
				}
				if(item == 4)
				{
					info34_Image.visible = on;
				}
				if(item == 5)
				{
					info35_Image.visible = on;
				}
			}
			if(state == 5)
			{
				if(item == 1)
				{
					info41_Image.visible = on;
				}
				if(item == 2)
				{
					info42_Image.visible = on;
				}
				if(item == 3)
				{
					info43_Image.visible = on;
				}
				if(item == 4)
				{
					info44_Image.visible = on;
				}
				if(item == 5)
				{
					info45_Image.visible = on;
				}
			}
			if(state == 6)
			{
				if(item == 1)
				{
					info51_Image.visible = on;
				}
				if(item == 2)
				{
					info52_Image.visible = on;
				}
				if(item == 3)
				{
					info53_Image.visible = on;
				}
				if(item == 4)
				{
					info54_Image.visible = on;
				}
				if(item == 5)
				{
					info55_Image.visible = on;
				}
			}
		}
		
		
		//Check whether the visitor had been focused in the same activity (at least) 5 consecutive seconds
		private function checkSceneTime(overItem:Number):void
		{
			showInfo = 0;
			if(overItem != 0)
			{
				if( previousActivity == overItem )
				{
					//check over time
					if( (getTimer() - oldActivityTime) > DELAY)
					{
						if( (overItem == 1) && (!animation1) )
						{
							animation1 = true;//Sets flag that show that animation1 of the current scene had been visited 
							showInfo = 1;
						}	
						
						if( (overItem == 2) && (!animation2) )
						{
							animation2 = true;
							showInfo = 2;
						}
						
						if( (overItem == 3) && (!animation3) )
						{
							animation3 = true;
							showInfo = 3;
						}
						
						if( (overItem == 4) && (!animation4) )
						{
							animation4 = true;
							showInfo = 4;
						}
						
						if( (overItem == 5) && (!animation5) )
						{
							animation5 = true;
							showInfo = 5;
						}
						
						previousActivity = 0;
						resetMainTimers();
						initialTimeInfo = getTimer();
					}
				}
				else
				{
					resetMainTimers();
					previousActivity = overItem;
				}
			}
			else
			{
				//No scene selected, reset the activity selection timer
				oldActivityTime = getTimer();
				oldWorldTime = getTimer();
			}
			
		}
		
		//Gets the world location selected by the user in the middle of the screen
		private function checkSceneAction():Number
		{
			var image1:Rectangle = null;
			var image2:Rectangle = null;
			var image3:Rectangle = null;
			var image4:Rectangle = null;
			var image5:Rectangle = null;
			
			var image1p:Rectangle = null;
			var image2p:Rectangle = null;
			var image3p:Rectangle = null;
			var image4p:Rectangle = null;
			var image5p:Rectangle = null;
			
			var out:Number = 0;
			
			if(state == 2)
			{
				image1 = scene1_1.getBounds(stage);
				image2 = scene1_2.getBounds(stage);
				image3 = scene1_3.getBounds(stage);
				image4 = scene1_4.getBounds(stage);
				image5 = scene1_5.getBounds(stage);
				
				image1p = scene1_1p.getBounds(stage);
				image2p = scene1_2p.getBounds(stage);
				image3p = scene1_3p.getBounds(stage);
				image4p = scene1_4p.getBounds(stage);
				image5p = scene1_5p.getBounds(stage);
			}
			
			if(state == 3)
			{
				image1 = scene2_1.getBounds(stage);
				image2 = scene2_2.getBounds(stage);
				image3 = scene2_3.getBounds(stage);
				image4 = scene2_4.getBounds(stage);
				image5 = scene2_5.getBounds(stage);
				
				image1p = scene2_1p.getBounds(stage);
				image2p = scene2_2p.getBounds(stage);
				image3p = scene2_3p.getBounds(stage);
				image4p = scene2_4p.getBounds(stage);
				image5p = scene2_5p.getBounds(stage);
			}
			
			if(state == 4)
			{
				image1 = scene3_1.getBounds(stage);
				image2 = scene3_2.getBounds(stage);
				image3 = scene3_3.getBounds(stage);
				image4 = scene3_4.getBounds(stage);
				image5 = scene3_5.getBounds(stage);
				
				image1p = scene3_1p.getBounds(stage);
				image2p = scene3_2p.getBounds(stage);
				image3p = scene3_3p.getBounds(stage);
				image4p = scene3_4p.getBounds(stage);
				image5p = scene3_5p.getBounds(stage);
			}
			
			if(state == 5)
			{
				image1 = scene4_1.getBounds(stage);
				image2 = scene4_2.getBounds(stage);
				image3 = scene4_3.getBounds(stage);
				image4 = scene4_4.getBounds(stage);
				image5 = scene4_5.getBounds(stage);
				
				image1p = scene4_1p.getBounds(stage);
				image2p = scene4_2p.getBounds(stage);
				image3p = scene4_3p.getBounds(stage);
				image4p = scene4_4p.getBounds(stage);
				image5p = scene4_5p.getBounds(stage);
			}
			
			if(state == 6)
			{
				image1 = scene5_1.getBounds(stage);
				image2 = scene5_2.getBounds(stage);
				image3 = scene5_3.getBounds(stage);
				image4 = scene5_4.getBounds(stage);
				image5 = scene5_5.getBounds(stage);
				
				image1p = scene5_1p.getBounds(stage);
				image2p = scene5_2p.getBounds(stage);
				image3p = scene5_3p.getBounds(stage);
				image4p = scene5_4p.getBounds(stage);
				image5p = scene5_5p.getBounds(stage);
			}
			
			if(  (image1 != null) && (image2 != null) && (image3 != null) && (image4 != null) && (image5 != null) &&
				(image1p != null) && (image2p != null) && (image3p != null) && (image4p != null) && (image5p != null) 	)
			{
				infoTextOver.text = "No Accion";
				
				if( centralCross.intersects(image1) || centralCross.intersects(image1p) )
				{
					out = 1;
					infoTextOver.text = "Accion 1";
				}
				
				if( centralCross.intersects(image2) || centralCross.intersects(image2p) )
				{
					out = 2;
					infoTextOver.text = "Accion 2";
				}
				
				if( centralCross.intersects(image3) || centralCross.intersects(image3p) )
				{
					out = 3;
					infoTextOver.text = "Accion 3";
				}
				
				if( centralCross.intersects(image4) || centralCross.intersects(image4p) )
				{
					out = 4;
					infoTextOver.text = "Accion 4";
				}
				
				if( centralCross.intersects(image5) || centralCross.intersects(image5p) )
				{
					out = 5;
					infoTextOver.text = "Accion 5";
				}
			}
			else
			{
				trace("Null scene video rectangle");
			}
			return out;
		}
		
		//Check wheter the visitor had been focused in the same location (at least) 5 consecutive seconds
		private function checkWorldTime(selectedScene:Number):void
		{
			if(selectedScene != 1)
			{
				//If still in the over the same location
				if( previousLocation == selectedScene )
				{
					//check time
					if( (getTimer() - oldWorldTime) > DELAY)
					{
						previousLocation = 1;
						state = selectedScene;
						firstCallState = true;
					}
				}
				else
				{
					resetMainTimers();
					previousLocation = selectedScene;
				}
			}
			else
			{
				//No scene selected, reset the world selection timer
				oldWorldTime = getTimer();
			}
		}
		
		//Gets the world location selected by the user in the middle of the screen
		private function checkWorldSelection():Number
		{		
			var image1:Rectangle = world_1.getBounds(stage);
			var image2:Rectangle = world_2.getBounds(stage);
			var image3:Rectangle = world_3.getBounds(stage);
			var image4:Rectangle = world_4.getBounds(stage);
			var image5:Rectangle = world_5.getBounds(stage);
			
			var image1p:Rectangle = world_1p.getBounds(stage);
			var image2p:Rectangle = world_2p.getBounds(stage);
			var image3p:Rectangle = world_3p.getBounds(stage);
			var image4p:Rectangle = world_4p.getBounds(stage);
			var image5p:Rectangle = world_5p.getBounds(stage);
			
			
			var out:Number = 1;
			
			infoTextInfo.text = "Apunta a una ciudad";
			
			if(  (image1 != null) && (image2 != null) && (image3 != null) && (image4 != null) && (image5 != null) && 
				(image1p != null) && (image2p != null) && (image3p != null) && (image4p != null) && (image5p != null) 	)
			{
				if( centralCross.intersects(image1) || centralCross.intersects(image1p) )
				{
					out = 2;
					world_1.visible = false;
					world_1p.visible = false;
					world_1_over.visible = true;
					world_1p_over.visible = true;
				}	
				else
				{
					world_1.visible = true;
					world_1p.visible = true;
					world_1_over.visible = false;
					world_1p_over.visible = false;
				}
				
				if( centralCross.intersects(image2) || centralCross.intersects(image2p) )
				{
					out = 3;
					world_2.visible = false;
					world_2p.visible = false;
					world_2_over.visible = true;
					world_2p_over.visible = true;
				}
				else
				{
					world_2.visible = true;
					world_2p.visible = true;
					world_2_over.visible = false;
					world_2p_over.visible = false;
				}
				
				if( centralCross.intersects(image3) || centralCross.intersects(image3p) )
				{
					out = 4;
					world_3.visible = false;
					world_3p.visible = false;
					world_3_over.visible = true;
					world_3p_over.visible = true;
				}
				else
				{
					world_3.visible = true;
					world_3p.visible = true;
					world_3_over.visible = false;
					world_3p_over.visible = false;
				}
				
				if( centralCross.intersects(image4) || centralCross.intersects(image4p) )
				{
					out = 5;
					world_4.visible = false;
					world_4p.visible = false;
					world_4_over.visible = true;
					world_4p_over.visible = true;
				}
				else
				{
					world_4.visible = true;
					world_4p.visible = true;
					world_4_over.visible = false;
					world_4p_over.visible = false;
				}
				
				if( centralCross.intersects(image5) || centralCross.intersects(image5p) )
				{
					out = 6;
					world_5.visible = false;
					world_5p.visible = false;
					world_5_over.visible = true;
					world_5p_over.visible = true;
				}
				else
				{
					world_5.visible = true;
					world_5p.visible = true;
					world_5_over.visible = false;
					world_5p_over.visible = false;
				}
			}
			else
			{
				trace("Null world video rectangle");
			}
			
			return out;
		}
		
		//Reset the all the visited activities
		private function resetCount():void
		{
			animation1 = false;
			animation2 = false;
			animation3 = false;
			animation4 = false;
			animation5 = false;
		}
		
		//Check if all the activity on a current scene had been visitited
		private function checkComplete():void
		{
			if( animation1 && animation2 && animation3  && animation4 && animation5 )
			{
				resetCount();
				resetMainTimers();
				allVisited = true;
			}
		}
		
		//Update the msg on the founded activities
		private function updateHUD():void
		{
			if(allVisited)
			{
				infoTextInfo.text = "Escena completada";
			}
			else
			{
				var leftDissplayItems:Number = 5;
				
				if(animation1)
				{
					leftDissplayItems = leftDissplayItems -1;
				}
				if(animation2)
				{
					leftDissplayItems = leftDissplayItems -1;
				}
				if(animation3)
				{
					leftDissplayItems = leftDissplayItems -1;
				}
				if(animation4)
				{
					leftDissplayItems = leftDissplayItems -1;
				}
				if(animation5)
				{
					leftDissplayItems = leftDissplayItems -1;
				}
				
				if(leftDissplayItems != 0)
				{
					infoTextInfo.text = "Te quedan aun: " +  leftDissplayItems +" elementos por ver";
				}
			}
		}
		
		//Set to 0s the data dumped values array 
		private function initArray(ar:Array):void
		{
			for(var i:Number=0; i<SAMPLEMEAN; i++)
			{
				ar[i] = 0;
			}
		}
		
		
		//Sets all images on the world selection
		public function playWorld():void
		{
			world_1.visible = true;
			world_2.visible = true;
			world_3.visible = true;
			world_4.visible = true;
			world_5.visible = true;
			
			world_1p.visible = true;
			world_2p.visible = true;
			world_3p.visible = true;
			world_4p.visible = true;
			world_5p.visible = true;
			
			world_1_over.visible = false;
			world_2_over.visible = false;
			world_3_over.visible = false;
			world_4_over.visible = false;
			world_5_over.visible = false;
			
			world_1p_over.visible = false;
			world_2p_over.visible = false;
			world_3p_over.visible = false;
			world_4p_over.visible = false;
			world_5p_over.visible = false;
			
		}
		
		//Run all the GIFs videos on scene 1
		public function playScene1():void
		{
			scene1_1.visible = true;
			scene1_2.visible = true;
			scene1_3.visible = true;
			scene1_4.visible = true;
			scene1_5.visible = true;
			scene1_1p.visible = true;
			scene1_2p.visible = true;
			scene1_3p.visible = true;
			scene1_4p.visible = true;
			scene1_5p.visible = true;
		}
		
		//Run all the GIFs videos on scene 1
		public function playScene2():void
		{
			scene2_1.visible = true;
			scene2_2.visible = true;
			scene2_3.visible = true;
			scene2_4.visible = true;
			scene2_5.visible = true;
			scene2_1p.visible = true;
			scene2_2p.visible = true;
			scene2_3p.visible = true;
			scene2_4p.visible = true;
			scene2_5p.visible = true;
		}
		
		//Run all the GIFs on scene 3
		public function playScene3():void
		{
			scene3_1.visible = true;
			scene3_2.visible = true;
			scene3_3.visible = true;
			scene3_4.visible = true;
			scene3_5.visible = true;
			scene3_1p.visible = true;
			scene3_2p.visible = true;
			scene3_3p.visible = true;
			scene3_4p.visible = true;
			scene3_5p.visible = true;
		}
		
		//Run all the GIFs on scene 4
		public function playScene4():void
		{
			scene4_1.visible = true;
			scene4_2.visible = true;
			scene4_3.visible = true;
			scene4_4.visible = true;
			scene4_5.visible = true;
			scene4_1p.visible = true;
			scene4_2p.visible = true;
			scene4_3p.visible = true;
			scene4_4p.visible = true;
			scene4_5p.visible = true;
		}
		
		//Run all the GIFs videos on scene 5
		public function playScene5():void
		{
			scene5_1.visible = true;
			scene5_2.visible = true;
			scene5_3.visible = true;
			scene5_4.visible = true;
			scene5_5.visible = true;
			scene5_1p.visible = true;
			scene5_2p.visible = true;
			scene5_3p.visible = true;
			scene5_4p.visible = true;
			scene5_5p.visible = true;
		}
		
		
		//Hides all the visible stuff from the stage
		public function hideAllMedia():void
		{
			//images
			holder_world.visible = false;
			holder_scene1.visible = false;
			holder_scene2.visible = false;
			holder_scene3.visible = false;
			holder_scene4.visible = false;
			holder_scene5.visible = false;
			mask_Image.visible = false;
			
			info11_Image.visible = false;
			info12_Image.visible = false;
			info13_Image.visible = false;
			info14_Image.visible = false;
			info15_Image.visible = false;
			info21_Image.visible = false;
			info22_Image.visible = false;
			info23_Image.visible = false;
			info24_Image.visible = false;
			info25_Image.visible = false;
			info31_Image.visible = false;
			info32_Image.visible = false;
			info33_Image.visible = false;
			info34_Image.visible = false;
			info35_Image.visible = false;
			info41_Image.visible = false;
			info42_Image.visible = false;
			info43_Image.visible = false;
			info44_Image.visible = false;
			info45_Image.visible = false;
			info51_Image.visible = false;
			info52_Image.visible = false;
			info53_Image.visible = false;
			info54_Image.visible = false;
			info55_Image.visible = false;
			
			infoCompete1.visible = false;
			infoCompete2.visible = false;
			infoCompete3.visible = false;
			infoCompete4.visible = false;
			infoCompete5.visible = false;
			
			//videos
			screensaverVideo.visible = false;
			world_1.visible = false;
			world_2.visible = false;
			world_3.visible = false;
			world_4.visible = false;
			world_5.visible = false;
			world_1p.visible = false;
			world_2p.visible = false;
			world_3p.visible = false;
			world_4p.visible = false;
			world_5p.visible = false;
			world_1_over.visible = false;
			world_2_over.visible = false;
			world_3_over.visible = false;
			world_4_over.visible = false;
			world_5_over.visible = false;
			world_1p_over.visible = false;
			world_2p_over.visible = false;
			world_3p_over.visible = false;
			world_4p_over.visible = false;
			world_5p_over.visible = false;
			
			
			scene1_1.visible = false;
			scene1_2.visible = false;
			scene1_3.visible = false;
			scene1_4.visible = false;
			scene1_5.visible = false;
			scene2_1.visible = false;
			scene2_2.visible = false;
			scene2_3.visible = false;
			scene2_4.visible = false;
			scene2_5.visible = false;
			scene3_1.visible = false;
			scene3_2.visible = false;
			scene3_3.visible = false;
			scene3_4.visible = false;
			scene3_5.visible = false;
			scene4_1.visible = false;
			scene4_2.visible = false;
			scene4_3.visible = false;
			scene4_4.visible = false;
			scene4_5.visible = false;
			scene5_1.visible = false;
			scene5_2.visible = false;
			scene5_3.visible = false;
			scene5_4.visible = false;
			scene5_5.visible = false;
			
			scene1_1p.visible = false;
			scene1_2p.visible = false;
			scene1_3p.visible = false;
			scene1_4p.visible = false;
			scene1_5p.visible = false;
			scene2_1p.visible = false;
			scene2_2p.visible = false;
			scene2_3p.visible = false;
			scene2_4p.visible = false;
			scene2_5p.visible = false;
			scene3_1p.visible = false;
			scene3_2p.visible = false;
			scene3_3p.visible = false;
			scene3_4p.visible = false;
			scene3_5p.visible = false;
			scene4_1p.visible = false;
			scene4_2p.visible = false;
			scene4_3p.visible = false;
			scene4_4p.visible = false;
			scene4_5p.visible = false;
			scene5_1p.visible = false;
			scene5_2p.visible = false;
			scene5_3p.visible = false;
			scene5_4p.visible = false;
			scene5_5p.visible = false;
			
			//textfields
			infoTextOver.text = "";
			infoTextInfo.text = "";
		}
		
		private function updateScreen(myHolder:Sprite):void
		{
			myHolder.x = myHolder.x - (diffHeadAverage * RATIODEGRESSX); // Holder minus heading, turns on the handler move	
			
			myHolder.y = MIDDLEHOLDERY - (rollAverage * RATIODEGRESSY); // Holder minus Roll, rolls on the handler move	
			
			//Move the panorama 360 degress over the x axis
			if (myHolder.x > 0)
			{
				myHolder.x= -myHolder.width/2;
			}
			else if (myHolder.x < stage.stageWidth - myHolder.width)
			{
				myHolder.x= stage.stageWidth - myHolder.width/2;
			}
			
			//Moves all the foreground images / videos relative to the background panorama position.
			setOffset(myHolder);
			
			
			//Check move on the sensor to run the screensaver
			if( diffHeadAverage > MOVE_THRESHOLD )
			{
				prevTime = getTimer();
			}
		}
		
		// --- UPDATE PANORAMA HEADING AND ROLL ---
		
		private function UpdateSensorData():void
		{
			var lastHeading:Number = Heading;
			
			diffHeadAverage = 0;
			rollAverage = 0;
			
			acotarValores();
			normaAcc();
			normaMag();
			
			Pitch = Math.asin(-NormaAx);                //Pitch value in RAD 
			Roll = Math.asin(NormaAy/Math.cos(Pitch));	//Roll value in RAD
			
			Pitch = ((Pitch * 180) / Math.PI);     //Pitch value in DEG   
			Roll = ((Roll * 180) / Math.PI);       //Roll value in DEG
			
			checkPitch(Pitch);  
			validRoll = checkRoll(Roll);
			
			if( (Mx != 0) && validRoll )
			{
				//prevents division by 0
				Heading = Math.atan(My / Mx);
				
				//cuts the sensor invalid values for the atan => [-p1/2,pi/2]
				if( (Heading <= (Math.PI/2)) || (Heading >= (-Math.PI/2)) )
				{
					Heading = getRealHeading(Heading);     //Heading value in RAD
					Heading = ((Heading * 180) / Math.PI); //Heading value in DEG
					
					console.text=console.text+"\n\nHeading: "+Heading;  // -fer-
					
					Heading = Heading + ajustTildedHeading.checkAngleDiff(Roll, Heading);
					if(Heading > 360)
					{
						Heading = Heading - 360;
					}
					if(Heading < 0)
					{
						Heading = Heading + 360;
					}
					
					//Calutate the panorama offset in the X axis
					var diffHead:Number = 0;
										
					if ( (getCuadrant(Heading) == 1) &&	(getCuadrant(lastHeading) == 4) )
					{
						diffHead = Heading + (360 - lastHeading);
					}
						
					else if ( (getCuadrant(Heading) == 4) && (getCuadrant(lastHeading) == 1) )
					{
						diffHead = -(lastHeading + (360 - Heading));
					}
					else
					{
						diffHead = Heading - lastHeading;
					}
					
					//Offset panorama en X con amortiguacion
					if(diffHead != 0)
					{
						headvalues[counterH] = diffHead;
						
						if(counterH == SAMPLEMEAN)
						{
							counterH = 0;
						}
						else
						{
							counterH = counterH + 1;
						}
						
						diffHeadAverage = dumpValues(headvalues);
					}
					
					//Offset panorama en Y con amortiguacion
					if(Roll != 0)
					{
						rollvalues[counterR] = Roll;
						
						if(counterR == SAMPLEMEAN)
						{
							counterR = 0;
						}
						else
						{
							counterR = counterR + 1;
						}
						
						rollAverage = dumpValues(rollvalues);
					}	
				}
			}
			
			//Set to make smooth move up/down arround the edge of +/- 15 degres, so it can be moved upt to 15, 
			//the visor  must be limited physicaly in the range +/- 15 degres
			if(!validRoll)
			{
				rollvalues[counterR] = Roll;
				
				if(counterR == SAMPLEMEAN)
				{
					counterR = 0;
				}
				else
				{
					counterR = counterR + 1;
				}
				
				rollAverage = dumpValues(rollvalues);
			}
			
			//Captura datos
			if(canConect)
			{
				socket.writeUTFBytes("Get data" + charBuffer + "\n");
				socket.flush();
				errorSensor.visible = false;
			}
			else
			{
				errorSensor.visible = true;
			}
			
		}
		
		//  --- SENSOR DATA MODELING ---
		
		private function getRealHeading(oldHead:Number):Number
		{
			//From +- 90 -> +- 0 to +0 -> 360
			var out:Number;
			out = oldHead;
			
			//Sensor con el chip en horizontal y chip mirando hacia arriba	Mz < 0, por defecto
			
			//Primer Cuadrante
			if((Mx >= 0) && (My <= 0))
			{
				out = (Math.PI/2) + oldHead;//rad
			}
			
			//Segundo Cuadrante
			if((Mx >= 0) && (My >= 0))
			{
				out = (Math.PI/2) + (oldHead/2);//rad
			}
			
			//Tercer Cuadrante
			if((Mx < 0) && (My >= 0))
			{
				out = Math.PI + (Math.PI/4) + oldHead;//rad
			}
			
			//Cuarto Cuadrante
			if((Mx < 0) && (My <= 0))
			{
				out = ((5/4) * Math.PI ) + ((3/2) * (oldHead) );//rad
			}
			
			return out;
		}
		
		//  --- SENSOR DATA READING ---
		
		private function getSensorData(data:String):void 
		{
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
			fMx=((fMx+configMatrix[CONFSTATE_MX_O])*configMatrix[CONFSTATE_MX_S])+(tMx*(1-configMatrix[CONFSTATE_MX_S]));
			var fMy:Number= Mx*configMatrix[CONFSTATE_MY_MX]+My*configMatrix[CONFSTATE_MY_MY]+Mz*configMatrix[CONFSTATE_MY_MZ];
			fMy=fMy+Ax*configMatrix[CONFSTATE_MY_AX]+Ay*configMatrix[CONFSTATE_MY_AY]+Az*configMatrix[CONFSTATE_MY_AZ];
			fMy=((fMy+configMatrix[CONFSTATE_MY_O])*configMatrix[CONFSTATE_MY_S])+(tMx*(1-configMatrix[CONFSTATE_MY_S]));		
			var fMz:Number= Mx*configMatrix[CONFSTATE_MZ_MX]+My*configMatrix[CONFSTATE_MZ_MY]+Mz*configMatrix[CONFSTATE_MZ_MZ];
			fMz=fMz+Ax*configMatrix[CONFSTATE_MZ_AX]+Ay*configMatrix[CONFSTATE_MZ_AY]+Az*configMatrix[CONFSTATE_MZ_AZ];
			fMz=((fMz+configMatrix[CONFSTATE_MZ_O])*configMatrix[CONFSTATE_MZ_S])+(tMx*(1-configMatrix[CONFSTATE_MZ_S]));
			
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
				
				console.appendText("\n\n");
				console.appendText("Mx: "+Mx.toFixed(3)+", "+My.toFixed(3)+", "+Mz.toFixed(3)+"\n");
				console.appendText("Ax: "+Ax.toFixed(3)+", "+Ay.toFixed(3)+", "+Az.toFixed(3)+"\n");
			}
		}
		
		public function teclaConfiguracion(e:KeyboardEvent):void {
			if (e.keyCode==Keyboard.SPACE) {
				configurando=!configurando;
				if (configurando){
					console.visible=true;
					console.multiline=true;
					console.width=500; //this.width*0.1;
					console.height=200; //this.height*0.1;
					console.defaultTextFormat=new TextFormat("Tahoma");
					console.textColor=0xFFFFFF;
					console.background=true;
					console.backgroundColor=0x0000FF;
				} else {
					console.visible=false;
					this.ferGuardarConfiguracion();
				}
			}
			if (configurando) {
				if (e.keyCode==Keyboard.RIGHT) confState++;
				if (e.keyCode==Keyboard.LEFT) confState--;
				if (e.keyCode==Keyboard.DOWN) confState+=8;
				if (e.keyCode==Keyboard.UP) confState-=8;
				if (confState<0) confState+=48;
				if (confState>47) confState-=48;
				if (String.fromCharCode(e.charCode)=="+") {
					if (configMatrix[confState]<10) configMatrix[confState]+=0.02;
				}
				if (String.fromCharCode(e.charCode)=="-") {
					if (configMatrix[confState]>-10) configMatrix[confState]-=0.02;
				}
			}
		}
		
		//  --- SENSOR DATA CHECKING ---
		
		public function checkPitch(p:Number):Boolean
		{
			var ok:Boolean = true;
			
			if( (p > 1) || (p < - 1) )
			{	
				errorHorizontal.visible = true;
				ok = false;
			}
			else
			{
				errorHorizontal.visible = false;
			}
			
			return ok;
		}
		
		public function checkRoll(r:Number):Boolean
		{
			var ok:Boolean = false;
			
			if( (r <= 7.5) && (r >= -7.5) )
			{
				ok = true;
				errorAngles.visible = false;
			}
			else
			{
				//If the roll is bigger than +7.5 degres (15º real degres) or lower than -7.5 degres(-15º real degres)
				if(r > 7.5)
				{
					//+15º >
					//rollAverage = 7.5;
					Roll = 7.5;
				}
				
				if(r < -7.5)
				{
					//-15º <
					Roll = -7.5;
				}
				errorAngles.visible = true;
				ok = false;
			}
			return ok;
		}
		
		// --- CONECTION SETUP ---
		
		public function initServer():void
		{
			if(NativeProcess.isSupported)
			{
				var file:File = File.desktopDirectory;
				file = file.resolvePath(SERVERPATH);
				
				var nativeProcessStartupInfo:NativeProcessStartupInfo = new NativeProcessStartupInfo();
				nativeProcessStartupInfo.executable = file;
				
				var process:NativeProcess = new NativeProcess();
				process.start(nativeProcessStartupInfo);
				errorSensor.visible = false;
			}
			else
			{
				errorSensor.visible = true;
				//Server program can not be stated
			}
		}
		
		private function runComms():void
		{
			socket.addEventListener(Event.CONNECT, onConnect);
			socket.addEventListener(Event.CLOSE, onClose);
			socket.addEventListener(IOErrorEvent.IO_ERROR, onError);
			socket.addEventListener(ProgressEvent.SOCKET_DATA, onResponse);
			socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR, onSecError);
			socket.connect(LOCALIP, PORT);
		}
		
		//  --- SENSOR COMMS HANDLERS ---
		
		private function onConnect(e:Event):void 
		{
			canConect = true;
			socket.writeUTFBytes("Start Comms\n");
			socket.flush();
		}
		
		private function onClose(e:Event):void 
		{
			canConect = false;
			socket.close();
		}
		
		private function onError(e:IOErrorEvent):void 
		{ 
			//Flash Input/Output error
			canConect = false;
		}
		
		private function onSecError(e:SecurityErrorEvent):void 
		{
			//Flash security error
			canConect = false;
		}
		
		private function onResponse(e:ProgressEvent):void 
		{
			if (socket.bytesAvailable > 0) 
			{
				sensorData = socket.readUTFBytes(socket.bytesAvailable);
				getSensorData(sensorData);
			}
		}
		
		//  --- AUX MATH FUNCTIONS ---
		
		public function getCuadrant(heading_Rad:Number):Number
		{
			var temp:Number = 0;
			var out:Number = 0;
			temp = heading_Rad;
			
			if((temp >= 0) && (temp <= 90))
			{
				out = 1;
			}
			else if((temp > 90) && (temp <= 180))
			{
				out = 2;
			}
			else if((temp > 180) && (temp <= 270))
			{
				out = 3;
			}
			else if((temp > 270) && (temp < 360))
			{
				out = 4;
			}
			return out;
		}
		
		public function dumpValues(arrVals:Array):Number
		{
			var out:Number = 0;
			
			for(var i:Number=0; i < SAMPLEMEAN; i++)
			{
				out = out + arrVals[i];
			}
			out = out/SAMPLEMEAN;
			return out;
		}
		
		private function acotarValores():void
		{
			if(Ax < -2)
			{
				Ax = -2;
			}
			
			if(Ax > 2)
			{
				Ax = 2;
			}
			
			if(Ay < -2)
			{
				Ay = -2;
			}
			
			if(Ay > 2)
			{
				Ay = 2;
			}
			
			if(Az > 2)
			{
				Az = 2;
			}
			
			if(Az < -2)
			{
				Az = -2;
			}
			
			if(Mx > 2.5)
			{
				Mx = 2.5;
			}
			
			if(Mx < -2.5)
			{
				Mx = -2.5;
			}
			
			if(My > 2.5)
			{
				My = 2.5;
			}
			
			if(My < -2.5)
			{
				My = -2.5;
			}
			
			if(Mz > 2)
			{
				Mz = 2.5;
			}
			if(Mz < -2.5)
			{
				Mz = -2.5;
			}
		}
		
		private function normaAcc():void
		{
			//Normalizo los valores acelerometro de -2 -> +2 al rango -1 -> +1
			NormaAx = (((2 * Ax) + 4)/4) - 1;
			
			NormaAy = (((2 * Ay) + 4)/4) - 1;
			
			NormaAz = (((2 * Az) + 4)/4) - 1;
		}
		
		private function normaMag():void
		{
			//Normalizo los valores magneticos de -2,5 -> 2,5 al rango -1 -> +1
			NormaMx = (((2.5 * Mx) + 5)/5) - 1;
			
			NormaMy = (((2.5 * My) + 5)/5) - 1;
			
			NormaMz = (((2.5 * Mz) + 5)/5) - 1;
		}
		
		// --- VIDEOS(SWF and FVL) SETUP ---
		
		private function videosSetup():void
		{
			world_1.x = 0;
			world_1.y = 0;
			world_1.visible = false;
			
			world_2.x = 0;
			world_2.y = 0;
			world_2.visible = false;
			
			world_3.x = 0;
			world_3.y = 0;
			world_3.visible = false;
			
			world_4.x = 0;
			world_4.y = 0;
			world_4.visible = false;
			
			world_5.x = 0;
			world_5.y = 0;
			world_5.visible = false;
			
			world_1p.x = 0;
			world_1p.y = 0;
			world_1p.visible = false;
			
			world_2p.x = 0;
			world_2p.y = 0;
			world_2p.visible = false;
			
			world_3p.x = 0;
			world_3p.y = 0;
			world_3p.visible = false;
			
			world_4p.x = 0;
			world_4p.y = 0;
			world_4p.visible = false;
			
			world_5p.x = 0;
			world_5p.y = 0;
			world_5p.visible = false;
			
			world_1_over.x = 0;
			world_1_over.y = 0;
			world_1_over.visible = false;
			
			world_2_over.x = 0;
			world_2_over.y = 0;
			world_2_over.visible = false;
			
			world_3_over.x = 0;
			world_3_over.y = 0;
			world_3_over.visible = false;
			
			world_4_over.x = 0;
			world_4_over.y = 0;
			world_4_over.visible = false;
			
			world_5_over.x = 0;
			world_5_over.y = 0;
			world_5_over.visible = false;
			
			world_1p_over.x = 0;
			world_1p_over.y = 0;
			world_1p_over.visible = false;
			
			world_2p_over.x = 0;
			world_2p_over.y = 0;
			world_2p_over.visible = false;
			
			world_3p_over.x = 0;
			world_3p_over.y = 0;
			world_3p_over.visible = false;
			
			world_4p_over.x = 0;
			world_4p_over.y = 0;
			world_4p_over.visible = false;
			
			world_5p_over.x = 0;
			world_5p_over.y = 0;
			world_5p_over.visible = false;
			
			/////////////////////
			
			scene1_1.x = 0;
			scene1_1.y = 0;
			scene1_1.visible = false;
			
			scene1_2.x = 0;
			scene1_2.y = 0;
			scene1_2.visible = false;
			
			scene1_3.x = 0;
			scene1_3.y = 0;
			scene1_3.visible = false;
			
			scene1_4.x = 0;
			scene1_4.y = 0;
			scene1_4.visible = false;
			
			scene1_5.x = 0;
			scene1_5.y = 0;
			scene1_5.visible = false;
			
			scene2_1.x = 0;
			scene2_1.y = 0;
			scene2_1.visible = false;
			
			scene2_2.x = 0;
			scene2_2.y = 0;
			scene2_2.visible = false;
			
			scene2_3.x = 0;
			scene2_3.y = 0;
			scene2_3.visible = false;
			
			scene2_4.x = 0;
			scene2_4.y = 0;
			scene2_4.visible = false;
			
			scene2_5.x = 0;
			scene2_5.y = 0;
			scene2_5.visible = false;
			
			scene3_1.x = 0;
			scene3_1.y = 0;
			scene3_1.visible = false;
			
			scene3_2.x = 0;
			scene3_2.y = 0;
			scene3_2.visible = false;
			
			scene3_3.x = 0;
			scene3_3.y = 0;
			scene3_3.visible = false;
			
			scene3_4.x = 0;
			scene3_4.y = 0;
			scene3_4.visible = false;
			
			scene3_5.x = 0;
			scene3_5.y = 0;
			scene3_5.visible = false;
			
			scene4_1.x = 0;
			scene4_1.y = 0;
			scene4_1.visible = false;
			
			scene4_2.x = 0;
			scene4_2.y = 0;
			scene4_2.visible = false;
			
			scene4_3.x = 0;
			scene4_3.y = 0;
			scene4_3.visible = false;
			
			scene4_4.x = 0;
			scene4_4.y = 0;
			scene4_4.visible = false;
			
			scene4_5.x = 0;
			scene4_5.y = 0;
			scene4_5.visible = false;
			
			scene5_1.x = 0;
			scene5_1.y = 0;
			scene5_1.visible = false;
			
			scene5_2.x = 0;
			scene5_2.y = 0;
			scene5_2.visible = false;
			
			scene5_3.x = 0;
			scene5_3.y = 0;
			scene5_3.visible = false;
			
			scene5_4.x = 0;
			scene5_4.y = 0;
			scene5_4.visible = false;
			
			scene5_5.x = 0;
			scene5_5.y = 0;
			scene5_5.visible = false;
			
			//////////////////////////////////////////////////
			
			scene1_1p.x = 0;
			scene1_1p.y = 0;
			scene1_1p.visible = false;
			
			scene1_2p.x = 0;
			scene1_2p.y = 0;
			scene1_2p.visible = false;
			
			scene1_3p.x = 0;
			scene1_3p.y = 0;
			scene1_3p.visible = false;
			
			scene1_4p.x = 0;
			scene1_4p.y = 0;
			scene1_4p.visible = false;
			
			scene1_5p.x = 0;
			scene1_5p.y = 0;
			scene1_5p.visible = false;
			
			scene2_1p.x = 0;
			scene2_1p.y = 0;
			scene2_1p.visible = false;
			
			scene2_2p.x = 0;
			scene2_2p.y = 0;
			scene2_2p.visible = false;
			
			scene2_3p.x = 0;
			scene2_3p.y = 0;
			scene2_3p.visible = false;
			
			scene2_4p.x = 0;
			scene2_4p.y = 0;
			scene2_4p.visible = false;
			
			scene2_5p.x = 0;
			scene2_5p.y = 0;
			scene2_5p.visible = false;
			
			scene3_1p.x = 0;
			scene3_1p.y = 0;
			scene3_1p.visible = false;
			
			scene3_2p.x = 0;
			scene3_2p.y = 0;
			scene3_2p.visible = false;
			
			scene3_3p.x = 0;
			scene3_3p.y = 0;
			scene3_3p.visible = false;
			
			scene3_4p.x = 0;
			scene3_4p.y = 0;
			scene3_4p.visible = false;
			
			scene3_5p.x = 0;
			scene3_5p.y = 0;
			scene3_5p.visible = false;
			
			scene4_1p.x = 0;
			scene4_1p.y = 0;
			scene4_1p.visible = false;
			
			scene4_2p.x = 0;
			scene4_2p.y = 0;
			scene4_2p.visible = false;
			
			scene4_3p.x = 0;
			scene4_3p.y = 0;
			scene4_3p.visible = false;
			
			scene4_4p.x = 0;
			scene4_4p.y = 0;
			scene4_4p.visible = false;
			
			scene4_5p.x = 0;
			scene4_5p.y = 0;
			scene4_5p.visible = false;
			
			scene5_1p.x = 0;
			scene5_1p.y = 0;
			scene5_1p.visible = false;
			
			scene5_2p.x = 0;
			scene5_2p.y = 0;
			scene5_2p.visible = false;
			
			scene5_3p.x = 0;
			scene5_3p.y = 0;
			scene5_3p.visible = false;
			
			scene5_4p.x = 0;
			scene5_4p.y = 0;
			scene5_4p.visible = false;
			
			scene5_5p.x = 0;
			scene5_5p.y = 0;
			scene5_5p.visible = false;
			
			errorSensor.x = 0;
			errorSensor.y = 0;
			errorSensor.visible = false;
			
			errorAngles.x = 0;
			errorAngles.y = 0;
			errorAngles.visible = false;
			
			errorHorizontal.x = 0;
			errorHorizontal.y = 0;
			errorHorizontal.visible = false;
		}
		
		//Updates the objects in the  differents locations
		private function setOffset(mH:Sprite):void
		{
			if(state == 1)
			{
				world_1.x = mH.x + offSet.OFF_W1_0X;
				world_1p.x = mH.x + offSet.OFF_W1_1X;
				world_1.y = mH.y + offSet.OFF_W1_Y;
				world_1p.y = mH.y + offSet.OFF_W1_Y;
				
				world_2.x = mH.x + offSet.OFF_W2_0X;
				world_2p.x = mH.x + offSet.OFF_W2_1X;
				world_2.y = mH.y + offSet.OFF_W2_Y;
				world_2p.y = mH.y + offSet.OFF_W2_Y;
				
				world_3.x = mH.x + offSet.OFF_W3_0X;
				world_3p.x = mH.x + offSet.OFF_W3_1X;
				world_3.y = mH.y + offSet.OFF_W3_Y;
				world_3p.y = mH.y + offSet.OFF_W3_Y;
				
				world_4.x = mH.x + offSet.OFF_W4_0X;
				world_4p.x = mH.x + offSet.OFF_W4_1X;
				world_4.y = mH.y + offSet.OFF_W4_Y;
				world_4p.y = mH.y + offSet.OFF_W4_Y;
				
				world_5.x = mH.x + offSet.OFF_W5_0X;
				world_5p.x = mH.x + offSet.OFF_W5_1X;
				world_5.y = mH.y + offSet.OFF_W5_Y;
				world_5p.y = mH.y + offSet.OFF_W5_Y;
				
				world_1_over.x = mH.x + offSet.OFF_W1_0X;
				world_1p_over.x = mH.x + offSet.OFF_W1_1X;
				world_1_over.y = mH.y + offSet.OFF_W1_Y;
				world_1p_over.y = mH.y + offSet.OFF_W1_Y;
				
				world_2_over.x = mH.x + offSet.OFF_W2_0X;
				world_2p_over.x = mH.x + offSet.OFF_W2_1X;
				world_2_over.y = mH.y + offSet.OFF_W2_Y;
				world_2p_over.y = mH.y + offSet.OFF_W2_Y;
				
				world_3_over.x = mH.x + offSet.OFF_W3_0X;
				world_3p_over.x = mH.x + offSet.OFF_W3_1X;
				world_3_over.y = mH.y + offSet.OFF_W3_Y;
				world_3p_over.y = mH.y + offSet.OFF_W3_Y;
				
				world_4_over.x = mH.x + offSet.OFF_W4_0X;
				world_4p_over.x = mH.x + offSet.OFF_W4_1X;
				world_4_over.y = mH.y + offSet.OFF_W4_Y;
				world_4p_over.y = mH.y + offSet.OFF_W4_Y;
				
				world_5_over.x = mH.x + offSet.OFF_W5_0X;
				world_5p_over.x = mH.x + offSet.OFF_W5_1X;
				world_5_over.y = mH.y + offSet.OFF_W5_Y;
				world_5p_over.y = mH.y + offSet.OFF_W5_Y;
			}
			
			if(state == 2)
			{
				scene1_1.x = mH.x + offSet.OFF_S11_0X;
				scene1_1p.x = mH.x + offSet.OFF_S11_1X;
				scene1_1.y = mH.y + offSet.OFF_S11_Y;
				scene1_1p.y = mH.y + offSet.OFF_S11_Y;
				
				scene1_2.x = mH.x + offSet.OFF_S12_0X;
				scene1_2p.x = mH.x + offSet.OFF_S12_1X;
				scene1_2.y = mH.y + offSet.OFF_S12_Y;
				scene1_2p.y = mH.y + offSet.OFF_S12_Y;
				
				scene1_3.x = mH.x + offSet.OFF_S13_0X;
				scene1_3p.x = mH.x + offSet.OFF_S13_1X;
				scene1_3.y = mH.y + offSet.OFF_S13_Y;
				scene1_3p.y = mH.y + offSet.OFF_S13_Y;
				
				scene1_4.x = mH.x + offSet.OFF_S14_0X;
				scene1_4p.x = mH.x + offSet.OFF_S14_1X;
				scene1_4.y = mH.y + offSet.OFF_S14_Y;
				scene1_4p.y = mH.y + offSet.OFF_S14_Y;
				
				scene1_5.x = mH.x + offSet.OFF_S15_0X;
				scene1_5p.x = mH.x + offSet.OFF_S15_1X;
				scene1_5.y = mH.y + offSet.OFF_S15_Y;
				scene1_5p.y = mH.y + offSet.OFF_S15_Y;
			}
			
			if(state == 3)
			{
				scene2_1.x = mH.x + offSet.OFF_S21_0X;
				scene2_1p.x = mH.x + offSet.OFF_S21_1X;
				scene2_1.y = mH.y + offSet.OFF_S21_Y;
				scene2_1p.y = mH.y + offSet.OFF_S21_Y;
				
				scene2_2.x = mH.x + offSet.OFF_S22_0X;
				scene2_2p.x = mH.x + offSet.OFF_S22_1X;
				scene2_2.y = mH.y + offSet.OFF_S22_Y;
				scene2_2p.y = mH.y + offSet.OFF_S22_Y;
				
				scene2_3.x = mH.x + offSet.OFF_S23_0X;
				scene2_3p.x = mH.x + offSet.OFF_S23_1X;
				scene2_3.y = mH.y + offSet.OFF_S23_Y;
				scene2_3p.y = mH.y + offSet.OFF_S23_Y;
				
				scene2_4.x = mH.x + offSet.OFF_S24_0X;
				scene2_4p.x = mH.x + offSet.OFF_S24_1X;
				scene2_4.y = mH.y + offSet.OFF_S24_Y;
				scene2_4p.y = mH.y + offSet.OFF_S24_Y;
				
				scene2_5.x = mH.x + offSet.OFF_S25_0X;
				scene2_5p.x = mH.x + offSet.OFF_S25_1X;
				scene2_5.y = mH.y + offSet.OFF_S25_Y;
				scene2_5p.y = mH.y + offSet.OFF_S25_Y;
			}
			
			if(state == 4)
			{
				scene3_1.x = mH.x + offSet.OFF_S31_0X;
				scene3_1p.x = mH.x + offSet.OFF_S31_1X;
				scene3_1.y = mH.y + offSet.OFF_S31_Y;
				scene3_1p.y = mH.y + offSet.OFF_S31_Y;
				
				scene3_2.x = mH.x + offSet.OFF_S32_0X;
				scene3_2p.x = mH.x + offSet.OFF_S32_1X;
				scene3_2.y = mH.y + offSet.OFF_S32_Y;
				scene3_2p.y = mH.y + offSet.OFF_S32_Y;
				
				scene3_3.x = mH.x + offSet.OFF_S33_0X;
				scene3_3p.x = mH.x + offSet.OFF_S33_1X;
				scene3_3.y = mH.y + offSet.OFF_S33_Y;
				scene3_3p.y = mH.y + offSet.OFF_S33_Y;
				
				scene3_4.x = mH.x + offSet.OFF_S34_0X;
				scene3_4p.x = mH.x + offSet.OFF_S34_1X;
				scene3_4.y = mH.y + offSet.OFF_S34_Y;
				scene3_4p.y = mH.y + offSet.OFF_S34_Y;
				
				scene3_5.x = mH.x + offSet.OFF_S35_0X;
				scene3_5p.x = mH.x + offSet.OFF_S35_1X;
				scene3_5.y = mH.y + offSet.OFF_S35_Y;
				scene3_5p.y = mH.y + offSet.OFF_S35_Y;
			}
			
			if(state == 5)
			{
				scene4_1.x = mH.x + offSet.OFF_S41_0X;
				scene4_1p.x = mH.x + offSet.OFF_S41_1X;
				scene4_1.y = mH.y + offSet.OFF_S41_Y;
				scene4_1p.y = mH.y + offSet.OFF_S41_Y;
				
				scene4_2.x = mH.x + offSet.OFF_S42_0X;
				scene4_2p.x = mH.x + offSet.OFF_S42_1X;
				scene4_2.y = mH.y + offSet.OFF_S42_Y;
				scene4_2p.y = mH.y + offSet.OFF_S42_Y;
				
				scene4_3.x = mH.x + offSet.OFF_S43_0X;
				scene4_3p.x = mH.x + offSet.OFF_S43_1X;
				scene4_3.y = mH.y + offSet.OFF_S43_Y;
				scene4_3p.y = mH.y + offSet.OFF_S43_Y;
				
				scene4_4.x = mH.x + offSet.OFF_S44_0X;
				scene4_4p.x = mH.x + offSet.OFF_S44_1X;
				scene4_4.y = mH.y + offSet.OFF_S44_Y;
				scene4_4p.y = mH.y + offSet.OFF_S44_Y;
				
				scene4_5.x = mH.x + offSet.OFF_S45_0X;
				scene4_5p.x = mH.x + offSet.OFF_S45_1X;
				scene4_5.y = mH.y + offSet.OFF_S45_Y;
				scene4_5p.y = mH.y + offSet.OFF_S45_Y;
			}
			
			if(state == 6)
			{
				scene5_1.x = mH.x + offSet.OFF_S51_0X;
				scene5_1p.x = mH.x + offSet.OFF_S51_1X;
				scene5_1.y = mH.y + offSet.OFF_S51_Y;
				scene5_1p.y = mH.y + offSet.OFF_S51_Y;
				
				scene5_2.x = mH.x + offSet.OFF_S52_0X;
				scene5_2p.x = mH.x + offSet.OFF_S52_1X;
				scene5_2.y = mH.y + offSet.OFF_S52_Y;
				scene5_2p.y = mH.y + offSet.OFF_S52_Y;
				
				scene5_3.x = mH.x + offSet.OFF_S53_0X;
				scene5_3p.x = mH.x + offSet.OFF_S53_1X;
				scene5_3.y = mH.y + offSet.OFF_S53_Y;
				scene5_3p.y = mH.y + offSet.OFF_S53_Y;
				
				scene5_4.x = mH.x + offSet.OFF_S54_0X;
				scene5_4p.x = mH.x + offSet.OFF_S54_1X;
				scene5_4.y = mH.y + offSet.OFF_S54_Y;
				scene5_4p.y = mH.y + offSet.OFF_S54_Y;
				
				scene5_5.x = mH.x + offSet.OFF_S55_0X;
				scene5_5p.x = mH.x + offSet.OFF_S55_1X;
				scene5_5.y = mH.y + offSet.OFF_S55_Y;
				scene5_5p.y = mH.y + offSet.OFF_S55_Y;
			}
		}
		
		// --- BACKGROUND IMAGES SETTINGS ---
		
		private function backgroundImagesSetup():void
		{
			holder_world.x = 0;
			holder_world.y = 0; 
			holder_world.width = stage.height-1;
			holder_world.height = stage.width-1;
			holder_world.visible = false;
			
			holder_scene1.x = 0;
			holder_scene1.y = 0; 
			holder_scene1.width = stage.height-1;
			holder_scene1.height = stage.width-1;
			holder_scene1.visible = false;
			
			holder_scene2.x = 0;
			holder_scene2.y = 0; 
			holder_scene2.width = stage.height-1;
			holder_scene2.height = stage.width-1;
			holder_scene2.visible = false;
			
			holder_scene3.x = 0;
			holder_scene3.y = 0; 
			holder_scene3.width = stage.height-1;
			holder_scene3.height = stage.width-1;
			holder_scene3.visible = false;
			
			holder_scene4.x = 0;
			holder_scene4.y = 0; 
			holder_scene4.width = stage.height-1;
			holder_scene4.height = stage.width-1;
			holder_scene4.visible = false;
			
			holder_scene5.x = 0;
			holder_scene5.y = 0; 
			holder_scene5.width = stage.height-1;
			holder_scene5.height = stage.width-1;
			holder_scene5.visible = false;
			
			mask_Image.x = 0;
			mask_Image.y = 0; 
			mask_Image.width = stage.height-1;
			mask_Image.height = stage.width-1;
			mask_Image.visible = false;
			
			info11_Image.x = 340;
			info11_Image.y = 246; 
			info11_Image.width = stage.height-1;
			info11_Image.height = stage.width-1;
			info11_Image.visible = false;
			
			info12_Image.x = 340;
			info12_Image.y = 246; 
			info12_Image.width = stage.height-1;
			info12_Image.height = stage.width-1;
			info12_Image.visible = false;
			
			info13_Image.x = 340;
			info13_Image.y = 246; 
			info13_Image.width = stage.height-1;
			info13_Image.height = stage.width-1;
			info13_Image.visible = false;
			
			info14_Image.x = 340;
			info14_Image.y = 246; 
			info14_Image.width = stage.height-1;
			info14_Image.height = stage.width-1;
			info14_Image.visible = false;
			
			info15_Image.x = 340;
			info15_Image.y = 246; 
			info15_Image.width = stage.height-1;
			info15_Image.height = stage.width-1;
			info15_Image.visible = false;
			
			info21_Image.x = 340;
			info21_Image.y = 246; 
			info21_Image.width = stage.height-1;
			info21_Image.height = stage.width-1;
			info21_Image.visible = false;
			
			info22_Image.x = 340;
			info22_Image.y = 246; 
			info22_Image.width = stage.height-1;
			info22_Image.height = stage.width-1;
			info22_Image.visible = false;
			
			info23_Image.x = 340;
			info23_Image.y = 246; 
			info23_Image.width = stage.height-1;
			info23_Image.height = stage.width-1;
			info23_Image.visible = false;
			
			info24_Image.x = 340;
			info24_Image.y = 246; 
			info24_Image.width = stage.height-1;
			info24_Image.height = stage.width-1;
			info24_Image.visible = false;
			
			info25_Image.x = 340;
			info25_Image.y = 246; 
			info25_Image.width = stage.height-1;
			info25_Image.height = stage.width-1;
			info25_Image.visible = false;
			
			info31_Image.x = 340;
			info31_Image.y = 246; 
			info31_Image.width = stage.height-1;
			info31_Image.height = stage.width-1;
			info31_Image.visible = false;
			
			info32_Image.x = 340;
			info32_Image.y = 246; 
			info32_Image.width = stage.height-1;
			info32_Image.height = stage.width-1;
			info32_Image.visible = false;
			
			info33_Image.x = 340;
			info33_Image.y = 246; 
			info33_Image.width = stage.height-1;
			info33_Image.height = stage.width-1;
			info33_Image.visible = false;
			
			info34_Image.x = 340;
			info34_Image.y = 246; 
			info34_Image.width = stage.height-1;
			info34_Image.height = stage.width-1;
			info34_Image.visible = false;
			
			info35_Image.x = 340;
			info35_Image.y = 246; 
			info35_Image.width = stage.height-1;
			info35_Image.height = stage.width-1;
			info35_Image.visible = false;
			
			info41_Image.x = 340;
			info41_Image.y = 246; 
			info41_Image.width = stage.height-1;
			info41_Image.height = stage.width-1;
			info41_Image.visible = false;
			
			info42_Image.x = 340;
			info42_Image.y = 246; 
			info42_Image.width = stage.height-1;
			info42_Image.height = stage.width-1;
			info42_Image.visible = false;
			
			info43_Image.x = 340;
			info43_Image.y = 246; 
			info43_Image.width = stage.height-1;
			info43_Image.height = stage.width-1;
			info43_Image.visible = false;
			
			info44_Image.x = 340;
			info44_Image.y = 246; 
			info44_Image.width = stage.height-1;
			info44_Image.height = stage.width-1;
			info44_Image.visible = false;
			
			info45_Image.x = 340;
			info45_Image.y = 246; 
			info45_Image.width = stage.height-1;
			info45_Image.height = stage.width-1;
			info45_Image.visible = false;
			
			info51_Image.x = 340;
			info51_Image.y = 246; 
			info51_Image.width = stage.height-1;
			info51_Image.height = stage.width-1;
			info51_Image.visible = false;
			
			info52_Image.x = 340;
			info52_Image.y = 246; 
			info52_Image.width = stage.height-1;
			info52_Image.height = stage.width-1;
			info52_Image.visible = false;
			
			info53_Image.x = 340;
			info53_Image.y = 246; 
			info53_Image.width = stage.height-1;
			info53_Image.height = stage.width-1;
			info53_Image.visible = false;
			
			info54_Image.x = 340;
			info54_Image.y = 246; 
			info54_Image.width = stage.height-1;
			info54_Image.height = stage.width-1;
			info54_Image.visible = false;
			
			info55_Image.x = 340;
			info55_Image.y = 246; 
			info55_Image.width = stage.height-1;
			info55_Image.height = stage.width-1;
			info55_Image.visible = false;
			
			infoCompete1.x = 0;
			infoCompete1.y = 0; 
			infoCompete1.width = stage.height-1;
			infoCompete1.height = stage.width-1;
			infoCompete1.visible = false;
			
			infoCompete2.x = 0;
			infoCompete2.y = 0; 
			infoCompete2.width = stage.height-1;
			infoCompete2.height = stage.width-1;
			infoCompete2.visible = false;
			
			infoCompete3.x = 0;
			infoCompete3.y = 0; 
			infoCompete3.width = stage.height-1;
			infoCompete3.height = stage.width-1;
			infoCompete3.visible = false;
			
			infoCompete4.x = 0;
			infoCompete4.y = 0; 
			infoCompete4.width = stage.height-1;
			infoCompete4.height = stage.width-1;
			infoCompete4.visible = false;
			
			infoCompete5.x = 0;
			infoCompete5.y = 0; 
			infoCompete5.width = stage.height-1;
			infoCompete5.height = stage.width-1;
			infoCompete5.visible = false;
		}
		
		// --- TEXTFIELDS ---
		private function texfieldsSetup():void
		{
			infoTextInfo.x = 60;
			infoTextInfo.y = 100;
			infoTextInfo.width = 12; 
			infoTextInfo.embedFonts = true; // very important to set
			infoTextInfo.autoSize = TextFieldAutoSize.LEFT;
			infoTextInfo.defaultTextFormat = textFormat1;
			infoTextInfo.visible = false;
			infoTextInfo.multiline = false;
			infoTextInfo.text = "";
			infoTextInfo.textColor = 0xFFFFFF;
			
			infoTextOver.x = 60;
			infoTextOver.y = 400;
			infoTextOver.width = 12; 
			infoTextOver.embedFonts = true; // very important to set
			infoTextOver.autoSize = TextFieldAutoSize.LEFT;
			infoTextOver.defaultTextFormat = textFormat1;
			infoTextOver.visible = false;
			infoTextOver.multiline = false;
			infoTextOver.text = "";
			infoTextOver.textColor = 0xFF0000;
		}
		
		private function preLoad():void
		{
			perLoaded.text = "0 %";
			perLoaded.textColor = 0xFF0000;
			perLoaded.embedFonts = true;
			perLoaded.autoSize = TextFieldAutoSize.LEFT;
			perLoaded.defaultTextFormat = textFormat2;
			perLoaded.x = 600;
			perLoaded.y = 370;
			perLoaded.width = 12; 

			//Loading bck screen
			loader_Loading.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadLOADING);
			loader_Loading.load(new URLRequest(LOADING), loadersContext); 
		}
		
		
		private function addImageListeners():void
		{
			//Get the all images by using loaders
			// ---  BACK IMAGES
			loader_world.contentLoaderInfo.addEventListener(Event.COMPLETE, worldLoaded);
			loader_world.load(new URLRequest(PAN_WORLD), loadersContext);
			
			loader_scene1.contentLoaderInfo.addEventListener(Event.COMPLETE, scene1Loaded);
			loader_scene1.load(new URLRequest(PAN_SCENE1), loadersContext);
			
			loader_scene2.contentLoaderInfo.addEventListener(Event.COMPLETE, scene2Loaded);
			loader_scene2.load(new URLRequest(PAN_SCENE2), loadersContext);
			
			loader_scene3.contentLoaderInfo.addEventListener(Event.COMPLETE, scene3Loaded);
			loader_scene3.load(new URLRequest(PAN_SCENE3), loadersContext);
			
			loader_scene4.contentLoaderInfo.addEventListener(Event.COMPLETE, scene4Loaded);
			loader_scene4.load(new URLRequest(PAN_SCENE4), loadersContext);
			
			loader_scene5.contentLoaderInfo.addEventListener(Event.COMPLETE, scene5Loaded);
			loader_scene5.load(new URLRequest(PAN_SCENE5), loadersContext);
			
			// ---  MASK 
			loader_Mask.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadMask);
			loader_Mask.load(new URLRequest(MASK), loadersContext); 
			
			
			// ---  INFO SUCCESS IMAGES
			loader_info11.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo11);
			loader_info11.load(new URLRequest(IMAGE_INFO11), loadersContext); 
			
			loader_info12.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo12);
			loader_info12.load(new URLRequest(IMAGE_INFO12), loadersContext);
			
			loader_info13.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo13);
			loader_info13.load(new URLRequest(IMAGE_INFO13), loadersContext);
			
			loader_info14.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo14);
			loader_info14.load(new URLRequest(IMAGE_INFO14), loadersContext);
			
			loader_info15.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo15);
			loader_info15.load(new URLRequest(IMAGE_INFO15), loadersContext);
			
			loader_info21.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo21);
			loader_info21.load(new URLRequest(IMAGE_INFO21), loadersContext); 
			
			loader_info22.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo22);
			loader_info22.load(new URLRequest(IMAGE_INFO22), loadersContext);
			
			loader_info23.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo23);
			loader_info23.load(new URLRequest(IMAGE_INFO23), loadersContext);
			
			loader_info24.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo24);
			loader_info24.load(new URLRequest(IMAGE_INFO24), loadersContext);
			
			loader_info25.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo25);
			loader_info25.load(new URLRequest(IMAGE_INFO25), loadersContext);
			
			loader_info31.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo31);
			loader_info31.load(new URLRequest(IMAGE_INFO31), loadersContext); 
			
			loader_info32.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo32);
			loader_info32.load(new URLRequest(IMAGE_INFO32), loadersContext);
			
			loader_info33.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo33);
			loader_info33.load(new URLRequest(IMAGE_INFO33), loadersContext);
			
			loader_info34.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo34);
			loader_info34.load(new URLRequest(IMAGE_INFO34), loadersContext);
			
			loader_info35.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo35);
			loader_info35.load(new URLRequest(IMAGE_INFO35), loadersContext);
			
			loader_info41.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo41);
			loader_info41.load(new URLRequest(IMAGE_INFO41), loadersContext); 
			
			loader_info42.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo42);
			loader_info42.load(new URLRequest(IMAGE_INFO42), loadersContext);
			
			loader_info43.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo43);
			loader_info43.load(new URLRequest(IMAGE_INFO43), loadersContext);
			
			loader_info44.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo44);
			loader_info44.load(new URLRequest(IMAGE_INFO44), loadersContext);
			
			loader_info45.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo45);
			loader_info45.load(new URLRequest(IMAGE_INFO45), loadersContext);
			
			loader_info51.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo51);
			loader_info51.load(new URLRequest(IMAGE_INFO51), loadersContext); 
			
			loader_info52.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo52);
			loader_info52.load(new URLRequest(IMAGE_INFO52), loadersContext);
			
			loader_info53.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo53);
			loader_info53.load(new URLRequest(IMAGE_INFO53), loadersContext);
			
			loader_info54.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo54);
			loader_info54.load(new URLRequest(IMAGE_INFO54), loadersContext);
			
			loader_info55.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadInfo55);
			loader_info55.load(new URLRequest(IMAGE_INFO55), loadersContext);
			
			loader_complete1.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadComplete1);
			loader_complete1.load(new URLRequest(IMAGE_COMPLETE1), loadersContext);
			
			loader_complete2.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadComplete2);
			loader_complete2.load(new URLRequest(IMAGE_COMPLETE2), loadersContext);
			
			loader_complete3.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadComplete3);
			loader_complete3.load(new URLRequest(IMAGE_COMPLETE3), loadersContext);
			
			loader_complete4.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadComplete4);
			loader_complete4.load(new URLRequest(IMAGE_COMPLETE4), loadersContext);
			
			loader_complete5.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadComplete5);
			loader_complete5.load(new URLRequest(IMAGE_COMPLETE5), loadersContext);
			
			//--- BCK IMAGES WORLD, includes OVER
			
			loader_world_1.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_1);
			loader_world_1.load(new URLRequest(VIDEO_WORLD1), loadersContext);
			
			loader_world_2.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_2);
			loader_world_2.load(new URLRequest(VIDEO_WORLD2), loadersContext);
			
			loader_world_3.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_3);
			loader_world_3.load(new URLRequest(VIDEO_WORLD3), loadersContext);
			
			loader_world_4.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_4);
			loader_world_4.load(new URLRequest(VIDEO_WORLD4), loadersContext);
			
			loader_world_5.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_5);
			loader_world_5.load(new URLRequest(VIDEO_WORLD5), loadersContext);
			
			loader_world_1p.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_1p);
			loader_world_1p.load(new URLRequest(VIDEO_WORLD1), loadersContext);
			
			loader_world_2p.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_2p);
			loader_world_2p.load(new URLRequest(VIDEO_WORLD2), loadersContext);
			
			loader_world_3p.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_3p);
			loader_world_3p.load(new URLRequest(VIDEO_WORLD3), loadersContext);
			
			loader_world_4p.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_4p);
			loader_world_4p.load(new URLRequest(VIDEO_WORLD4), loadersContext);
			
			loader_world_5p.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_5p);
			loader_world_5p.load(new URLRequest(VIDEO_WORLD5_OVER), loadersContext);
			
			loader_world_1_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_1_over);
			loader_world_1_over.load(new URLRequest(VIDEO_WORLD1_OVER), loadersContext);
			
			loader_world_2_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_2_over);
			loader_world_2_over.load(new URLRequest(VIDEO_WORLD2_OVER), loadersContext);
			
			loader_world_3_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_3_over);
			loader_world_3_over.load(new URLRequest(VIDEO_WORLD3_OVER), loadersContext);
			
			loader_world_4_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_4_over);
			loader_world_4_over.load(new URLRequest(VIDEO_WORLD4_OVER), loadersContext);
			
			loader_world_5_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_5_over);
			loader_world_5_over.load(new URLRequest(VIDEO_WORLD5_OVER), loadersContext);
			
			loader_world_1p_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_1p_over);
			loader_world_1p_over.load(new URLRequest(VIDEO_WORLD1_OVER), loadersContext);
			
			loader_world_2p_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_2p_over);
			loader_world_2p_over.load(new URLRequest(VIDEO_WORLD2_OVER), loadersContext);
			
			loader_world_3p_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_3p_over);
			loader_world_3p_over.load(new URLRequest(VIDEO_WORLD3_OVER), loadersContext);
			
			loader_world_4p_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_4p_over);
			loader_world_4p_over.load(new URLRequest(VIDEO_WORLD4_OVER), loadersContext);
			
			loader_world_5p_over.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadWorld_5p_over);
			loader_world_5p_over.load(new URLRequest(VIDEO_WORLD5_OVER), loadersContext);
			
			//--- ERROR MESSAGES
			
			loader_errorSensor.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadErrorSensor);
			loader_errorSensor.load(new URLRequest(IMAGE_ERROR_1), loadersContext);
			
			loader_errorAngles.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadErrorAngles);
			loader_errorAngles.load(new URLRequest(IMAGE_ERROR_2), loadersContext);
			
			loader_errorHorizontal.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadErrorHorizontal);
			loader_errorHorizontal.load(new URLRequest(IMAGE_ERROR_3), loadersContext);	
		}
		
		//Set error info values on the screen
		private function errorSetup():void
		{
			errorSensor.x = 10;
			errorSensor.y = 10;
			
			errorAngles.x = 650;
			errorAngles.y = 10;
			
			errorHorizontal.x = 10; 
			errorHorizontal.y = 700;
		}
		
	}
}

