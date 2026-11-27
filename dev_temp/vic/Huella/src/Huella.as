package
{
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.display.Loader;
	import flash.display.Sprite;
	import flash.display.StageAlign;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.events.Event;
	import flash.events.IOErrorEvent;
	import flash.events.MouseEvent;
	import flash.net.URLRequest;
	import flash.system.LoaderContext;
	import flash.ui.Mouse;
	import flash.utils.getTimer;
	
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;
	import flash.text.TextFieldType;
	import flash.text.TextFormat;
	import flash.text.TextFormatAlign;
	
	[SWF(width="1280", height="1024")]
	public class Huella extends Sprite
	{	
		[Embed(source="/GFM_____.pfb", fontName = "myFont", mimeType = "application/x-font", fontWeight="normal", fontStyle="normal", 
		unicodeRange='U+0020-U+007A,U+0041-U+0059,U+0030-U+0039,U+002C,U+003A,U+00F1,U+003B,U+002E,U+00E0,U+00E8,U+00F2,U+00E1,U+00E9,U+00ED,U+00F3,U+00FA',
		advancedAntiAliasing="true", embedAsCFF="false")]public var myFont:String;  
		
		//Videos string path
		private static const VIDEO0:String = "screenSaver.swf";
		private static const VIDEO1:String = "info_Huella_ES.flv";
		private static const VIDEO2:String = "info_Huella_VC.flv";
		
		//Images string path	
		private static const BCK_LANG:String = "00_back_lang.jpg";
		private static const BCK_AGE:String = "01_back_age.jpg";
		private static const BCK_AGE2:String = "02_back_age.jpg";
		private static const BCK_ADULT1_ES:String = "03_back_adult1.jpg";
		private static const BCK_ADULT2_ES:String = "04_back_adult2.jpg";
		private static const BCK_ADULT3_ES:String = "05_back_adult3.jpg";
		private static const BCK_ADULT4_ES:String = "06_back_adult4.jpg";
		private static const BCK_ADULT5_ES:String = "07_back_adult5.jpg";
		private static const BCK_ADULT1_VC:String = "08_back_adult6.jpg";
		private static const BCK_ADULT2_VC:String = "09_back_adult7.jpg";
		private static const BCK_ADULT3_VC:String = "10_back_adult8.jpg";
		private static const BCK_ADULT4_VC:String = "11_back_adult9.jpg";
		private static const BCK_ADULT5_VC:String = "12_back_adult10.jpg";
		private static const BCK_CHILD1_ES:String = "13_back_child1.jpg";
		private static const BCK_CHILD2_ES:String = "14_back_child2.jpg";
		private static const BCK_CHILD3_ES:String = "15_back_child3.jpg";
		private static const BCK_CHILD4_ES:String = "16_back_child4.jpg";
		private static const BCK_CHILD1_VC:String = "17_back_child5.jpg";
		private static const BCK_CHILD2_VC:String = "18_back_child6.jpg";
		private static const BCK_CHILD3_VC:String = "19_back_child7.jpg";
		private static const BCK_CHILD4_VC:String = "20_back_child8.jpg";
		
		private static const BCK_RESULT_ADULT1_ES:String = "21_back_result.jpg";
		private static const BCK_RESULT_ADULT2_ES:String = "22_back_result.jpg";
		private static const BCK_RESULT_ADULT3_ES:String = "23_back_result.jpg";
		private static const BCK_RESULT_ADULT1_VC:String = "24_back_result.jpg";
		private static const BCK_RESULT_ADULT2_VC:String = "25_back_result.jpg";
		private static const BCK_RESULT_ADULT3_VC:String = "26_back_result.jpg";
		
		private static const TUB_ES:String = "27_tub1.png";
		private static const TUB_VC:String = "28_tub2.png";
		private static const SHOWER_ES:String = "29_shower1.png";
		private static const SHOWER_VC:String = "30_shower2.png";
		
		private static const ES_FLAG:String = "31_SP.png";
		private static const VC_FLAG:String = "32_VC.png";
		private static const ES_FLAG_PRESS:String = "33_SP_Press.png";
		private static const VC_FLAG_PRESS:String = "34_VC_Press.png";
		private static const SKIP:String = "35_Skip.png";
		private static const SKIP_PRESS:String = "36_Skip_Press.png";
		private static const SKIP_OFF:String  = "45_Skip_Off.png";
		private static const CHILD:String = "37_Child.png";
		private static const CHILD_PRESS:String = "38_Child_Press.png";
		private static const ADULT:String = "39_Adult.png";
		private static const ADULT_PRESS:String = "40_Adult_Press.png";
		private static const RADIO:String = "41_Radio.png"
		private static const RADIO_PRESS:String = "42_Radio_Press.png"
		private static const CHECK:String = "43_Check.png";
		private static const CHECK_PRESS:String = "44_Check_Press.png";
		private static const RESET:String = "46_Reset.png";
		private static const RESET_PRESS:String = "47_Reset_Press.png";
		
		//The loaders of the looped videos
		private var screensaverVideo:Loader = new Loader();
		
		//The FLV player for the non looped videos
		public var player:FlvPlayer = new FlvPlayer(1280, 1024);
		public var player2:FlvPlayer = new FlvPlayer(1280, 1024);
		
		//BITMAP images
		
		//Background
		public var backLANGUAGE:Sprite = new Sprite();
		public var backAGE:Sprite = new Sprite();
		public var backAGE2:Sprite = new Sprite();
		
		public var backADULT1ES:Sprite = new Sprite();
		public var backADULT2ES:Sprite = new Sprite();
		public var backADULT3ES:Sprite = new Sprite();
		public var backADULT4ES:Sprite = new Sprite();
		public var backADULT5ES:Sprite = new Sprite();
		
		public var backADULT1VC:Sprite = new Sprite();
		public var backADULT2VC:Sprite = new Sprite();
		public var backADULT3VC:Sprite = new Sprite();
		public var backADULT4VC:Sprite = new Sprite();
		public var backADULT5VC:Sprite = new Sprite();
		
		public var backCHILD1ES:Sprite = new Sprite();
		public var backCHILD2ES:Sprite = new Sprite();
		public var backCHILD3ES:Sprite = new Sprite();
		public var backCHILD4ES:Sprite = new Sprite();
		
		public var backCHILD1VC:Sprite = new Sprite();
		public var backCHILD2VC:Sprite = new Sprite();
		public var backCHILD3VC:Sprite = new Sprite();
		public var backCHILD4VC:Sprite = new Sprite();
		
		public var backRESULT1ES:Sprite = new Sprite();
		public var backRESULT2ES:Sprite = new Sprite();
		public var backRESULT3ES:Sprite = new Sprite();
		
		public var backRESULT1VC:Sprite = new Sprite();
		public var backRESULT2VC:Sprite = new Sprite();
		public var backRESULT3VC:Sprite = new Sprite();
		
		public var tub_ES:Sprite = new Sprite();
		public var tub_VC:Sprite = new Sprite();
		public var shower_ES:Sprite = new Sprite();
		public var shower_VC:Sprite = new Sprite();
		
		//Image buttons
		public var SP_Image:Sprite = new Sprite();
		public var SP_Image_Press:Sprite = new Sprite();
		public var VC_Image:Sprite = new Sprite();
		public var VC_Image_Press:Sprite = new Sprite();
		public var skip_Image:Sprite = new Sprite();
		public var skip_Image_Press:Sprite = new Sprite();
		public var skip_Image_Off:Sprite = new Sprite();
		public var Child_Image:Sprite = new Sprite();
		public var Child_Image_Press:Sprite = new Sprite();
		public var Adult_Image:Sprite = new Sprite();
		public var Adult_Image_Press:Sprite = new Sprite();
		public var Reset_Image:Sprite = new Sprite();
		public var Reset_Image_Press:Sprite = new Sprite();
		
		//Child image buttons
		
		public var C11_Image:Sprite = new Sprite();
		public var C11_Image_Press:Sprite = new Sprite();
		public var C12_Image:Sprite = new Sprite();
		public var C12_Image_Press:Sprite = new Sprite();
		public var C13_Image:Sprite = new Sprite();
		public var C13_Image_Press:Sprite = new Sprite();
		public var C14_Image:Sprite = new Sprite();
		public var C14_Image_Press:Sprite = new Sprite();
		public var C21_Image:Sprite = new Sprite();
		public var C21_Image_Press:Sprite = new Sprite();
		public var C22_Image:Sprite = new Sprite();
		public var C22_Image_Press:Sprite = new Sprite();
		public var C23_Image:Sprite = new Sprite();
		public var C23_Image_Press:Sprite = new Sprite();
		public var C31_Image:Sprite = new Sprite();
		public var C31_Image_Press:Sprite = new Sprite();
		public var C32_Image:Sprite = new Sprite();
		public var C32_Image_Press:Sprite = new Sprite();
		public var C41_Image:Sprite = new Sprite();
		public var C41_Image_Press:Sprite = new Sprite();
		public var C42_Image:Sprite = new Sprite();
		public var C42_Image_Press:Sprite = new Sprite();
		public var C43_Image:Sprite = new Sprite();
		public var C43_Image_Press:Sprite = new Sprite();		
		public var C51_Image:Sprite = new Sprite();
		public var C51_Image_Press:Sprite = new Sprite();
		public var C52_Image:Sprite = new Sprite();
		public var C52_Image_Press:Sprite = new Sprite();
		public var C53_Image:Sprite = new Sprite();
		public var C53_Image_Press:Sprite = new Sprite();
		public var C54_Image:Sprite = new Sprite();
		public var C54_Image_Press:Sprite = new Sprite();
		public var C55_Image:Sprite = new Sprite();
		public var C55_Image_Press:Sprite = new Sprite();
		public var C56_Image:Sprite = new Sprite();
		public var C56_Image_Press:Sprite = new Sprite();
		
		//Common image buttons
		public var CA_01_Image:Sprite = new Sprite();
		public var CA_01_Image_Press:Sprite = new Sprite();
		public var CA_02_Image:Sprite = new Sprite();
		public var CA_02_Image_Press:Sprite = new Sprite();
		public var CA_03_Image:Sprite = new Sprite();
		public var CA_03_Image_Press:Sprite = new Sprite();
		public var CA_04_Image:Sprite = new Sprite();
		public var CA_04_Image_Press:Sprite = new Sprite();
		public var CA_05_Image:Sprite = new Sprite();
		public var CA_05_Image_Press:Sprite = new Sprite();
		public var CA_06_Image:Sprite = new Sprite();
		public var CA_06_Image_Press:Sprite = new Sprite();
		public var CA_07_Image:Sprite = new Sprite();
		public var CA_07_Image_Press:Sprite = new Sprite();
		public var CA_08_Image:Sprite = new Sprite();
		public var CA_08_Image_Press:Sprite = new Sprite();
		public var CA_09_Image:Sprite = new Sprite();
		public var CA_09_Image_Press:Sprite = new Sprite();
		public var CA_10_Image:Sprite = new Sprite();
		public var CA_10_Image_Press:Sprite = new Sprite();
		public var CA_11_Image:Sprite = new Sprite();
		public var CA_11_Image_Press:Sprite = new Sprite();
		public var CA_12_Image:Sprite = new Sprite();
		public var CA_12_Image_Press:Sprite = new Sprite();
		public var CA_13_Image:Sprite = new Sprite();
		public var CA_13_Image_Press:Sprite = new Sprite();
		public var CA_14_Image:Sprite = new Sprite();
		public var CA_14_Image_Press:Sprite = new Sprite();
		public var CA_15_Image:Sprite = new Sprite();
		public var CA_15_Image_Press:Sprite = new Sprite();
		public var CA_16_Image:Sprite = new Sprite();
		public var CA_16_Image_Press:Sprite = new Sprite();
		public var CA_17_Image:Sprite = new Sprite();
		public var CA_17_Image_Press:Sprite = new Sprite();
		public var CA_18_Image:Sprite = new Sprite();
		public var CA_18_Image_Press:Sprite = new Sprite();
		public var CA_19_Image:Sprite = new Sprite();
		public var CA_19_Image_Press:Sprite = new Sprite();
		public var CA_20_Image:Sprite = new Sprite();
		public var CA_20_Image_Press:Sprite = new Sprite();
		public var CA_21_Image:Sprite = new Sprite();
		public var CA_21_Image_Press:Sprite = new Sprite();
		public var CA_22_Image:Sprite = new Sprite();
		public var CA_22_Image_Press:Sprite = new Sprite();
		public var CA_23_Image:Sprite = new Sprite();
		public var CA_23_Image_Press:Sprite = new Sprite();
		public var CA_24_Image:Sprite = new Sprite();
		public var CA_24_Image_Press:Sprite = new Sprite();
		public var CA_25_Image:Sprite = new Sprite();
		public var CA_25_Image_Press:Sprite = new Sprite();
		public var CA_26_Image:Sprite = new Sprite();
		public var CA_26_Image_Press:Sprite = new Sprite();
		public var CA_27_Image:Sprite = new Sprite();
		public var CA_27_Image_Press:Sprite = new Sprite();
		public var CA_28_Image:Sprite = new Sprite();
		public var CA_28_Image_Press:Sprite = new Sprite();
		
		//Adult image buttons
		public var A11_Image:Sprite = new Sprite();
		public var A11_Image_Press:Sprite = new Sprite();
		public var A12_Image:Sprite = new Sprite();
		public var A12_Image_Press:Sprite = new Sprite();
		public var A13_Image:Sprite = new Sprite();
		public var A13_Image_Press:Sprite = new Sprite();
		public var A21_Image:Sprite = new Sprite();
		public var A21_Image_Press:Sprite = new Sprite();
		public var A22_Image:Sprite = new Sprite();
		public var A22_Image_Press:Sprite = new Sprite();
		public var A23_Image:Sprite = new Sprite();
		public var A23_Image_Press:Sprite = new Sprite();
		public var A24_Image:Sprite = new Sprite();
		public var A24_Image_Press:Sprite = new Sprite();
		public var A31_Image:Sprite = new Sprite();
		public var A31_Image_Press:Sprite = new Sprite();
		public var A32_Image:Sprite = new Sprite();
		public var A32_Image_Press:Sprite = new Sprite();
		
		public var A41_Image:Sprite = new Sprite();
		public var A41_Image_Press:Sprite = new Sprite();
		public var A42_Image:Sprite = new Sprite();
		public var A42_Image_Press:Sprite = new Sprite();
		public var A43_Image:Sprite = new Sprite();
		public var A43_Image_Press:Sprite = new Sprite();
		public var A44_Image:Sprite = new Sprite();
		public var A44_Image_Press:Sprite = new Sprite();
		public var A51_Image:Sprite = new Sprite();
		public var A51_Image_Press:Sprite = new Sprite();
		public var A52_Image:Sprite = new Sprite();
		public var A52_Image_Press:Sprite = new Sprite();
		public var A53_Image:Sprite = new Sprite();
		public var A53_Image_Press:Sprite = new Sprite();
		public var A61_Image:Sprite = new Sprite();
		public var A61_Image_Press:Sprite = new Sprite();
		public var A62_Image:Sprite = new Sprite();
		public var A62_Image_Press:Sprite = new Sprite();
		public var A63_Image:Sprite = new Sprite();
		public var A63_Image_Press:Sprite = new Sprite();
		public var A64_Image:Sprite = new Sprite();
		public var A64_Image_Press:Sprite = new Sprite();
		public var A65_Image:Sprite = new Sprite();
		public var A65_Image_Press:Sprite = new Sprite();

		public var A8_1_Image:Sprite = new Sprite();
		public var A8_1_Image_Press:Sprite = new Sprite();
		public var A8_2_Image:Sprite = new Sprite();
		public var A8_2_Image_Press:Sprite = new Sprite();
		public var A8_3_Image:Sprite = new Sprite();
		public var A8_3_Image_Press:Sprite = new Sprite();
		public var A8_4_Image:Sprite = new Sprite();
		public var A8_4_Image_Press:Sprite = new Sprite();
		public var A8_5_Image:Sprite = new Sprite();
		public var A8_5_Image_Press:Sprite = new Sprite();
		public var A8_6_Image:Sprite = new Sprite();
		public var A8_6_Image_Press:Sprite = new Sprite();
		public var A8_7_Image:Sprite = new Sprite();
		public var A8_7_Image_Press:Sprite = new Sprite();
		public var A8_8_Image:Sprite = new Sprite();
		public var A8_8_Image_Press:Sprite = new Sprite();
		public var A8_9_Image:Sprite = new Sprite();
		public var A8_9_Image_Press:Sprite = new Sprite();
		public var A8_10_Image:Sprite = new Sprite();
		public var A8_10_Image_Press:Sprite = new Sprite();
		public var A8_11_Image:Sprite = new Sprite();
		public var A8_11_Image_Press:Sprite = new Sprite();
		public var A8_12_Image:Sprite = new Sprite();
		public var A8_12_Image_Press:Sprite = new Sprite();
		
		//Hold the current image path readed
		private var path:String = new String();
		
		//Contains a list of all image's paths 
		private var pathArray:Array = new Array();
		
		//Contains all the image loaded as sprites sorted by name
		private var ArraySprites:Array = new Array();
		
		//The loaders of the videos
		private var loaderVideo1:Loader = new Loader();
		
		//Mouse state
		private var _mouseClicked:Boolean = false;
		
		//The language selected
		private var lang_selected:Number = 0;// 0 for spanish, 1 for valencian
		
		//The current active state in the FMS
		private var state:Number = 0;// 16 states: 0 to 15
		
		//Only calls the state change once inside the main loop
		private var firstCallState:Boolean = true;
		
		//Number of images loaded
		private var NumImages:Number = 0;
		
		//0 for kids, 1 for adults
		private var age:Number = 0;
		
		//Previous time, for running the scrensaver on idle
		private var prevTime:int = 0;
		
		// Screensaver delay
		private static const screenTime:Number = 300000;
		
		//Save the values of the selected answers
		private var child:Array = new Array(6); // Child answer for questions 0 to 5
		private var adult:Array = new Array(8); // Adult answer for questions 0 to 7
		
		//Save the values of the selected answers
		private var rides:Array = new Array(7); // Adult/Child answers for tranport question
		private var travels:Array = new Array(3); // Adult answer for travel question
		
		//True if the question # is answered
		private var allDoneA1:Boolean = false;
		private var allDoneA2:Boolean = false;
		private var allDoneA3:Boolean = false;
		private var allDoneA4:Boolean = false;
		private var allDoneA5:Boolean = false;
		private var allDoneC1:Boolean = false;
		private var allDoneC2:Boolean = false;
		private var allDoneC3:Boolean = false;
		private var allDoneC4:Boolean = false;
		
		//Check response for the bike/on foot question
		private var bike:Boolean = false;
		private var feet:Boolean = false;
		
		//Page Fields texts
		public var resultPolution:TextField = new TextField();
		
		//Text format for the textfields
		public var textFormat1:TextFormat = new TextFormat("myFont", 100);

		public function Huella()
		{
			if (stage) 
			{
				init();
			}
			else 
			{
				addEventListener(Event.ADDED_TO_STAGE, init);
			}
			
			// Background stage settings
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.align = StageAlign.TOP_LEFT;
			stage.scaleMode = StageScaleMode.NO_SCALE;
			//stage.scaleMode = StageScaleMode.SHOW_ALL;
			
			//Mouse hide
			Mouse.hide();
			
			//Background app image settings: initial pos, scale, alpha
			backgroundImagesSetup();
			
			//Sprites settings: initial pos, scale, alpha
			regularImagesSetup();
			
			//Videos settings: initial pos, scale, alpha
			videosSetup();
			
			//Get all the images's path into a path's array
			setAssetsPaths();
			
			//Load all the images passed as elements in an array of URIs
			loadSprites(pathArray);	
			
			texfieldsSetup();
			
			//Add the videos
			addChild(screensaverVideo);
			addChild(player);
			addChild(player2);
			
			addChild(backLANGUAGE);
			addChild(backAGE);
			addChild(backAGE2);
			addChild(backADULT1ES);
			addChild(backADULT2ES);
			addChild(backADULT3ES);
			addChild(backADULT4ES);
			addChild(backADULT5ES);
			addChild(backADULT1VC);
			addChild(backADULT2VC);
			addChild(backADULT3VC);
			addChild(backADULT4VC);
			addChild(backADULT5VC);
			addChild(backCHILD1ES);
			addChild(backCHILD2ES);
			addChild(backCHILD3ES);
			addChild(backCHILD4ES);
			addChild(backCHILD1VC);
			addChild(backCHILD2VC);
			addChild(backCHILD3VC);
			addChild(backCHILD4VC);
			
			addChild(backRESULT1ES);
			addChild(backRESULT2ES);
			addChild(backRESULT3ES);
			addChild(backRESULT1VC);
			addChild(backRESULT2VC);
			addChild(backRESULT3VC);
			
			addChild(tub_ES);
			addChild(tub_VC);
			addChild(shower_ES);
			addChild(shower_VC);
			
			//Add all the graphical elements to the display list
			addChild(SP_Image);
			addChild(VC_Image);
			addChild(SP_Image_Press);
			addChild(VC_Image_Press);
			addChild(skip_Image);
			addChild(skip_Image_Press);
			addChild(skip_Image_Off);
			addChild(Child_Image);
			addChild(Child_Image_Press);
			addChild(Adult_Image);
			addChild(Adult_Image_Press);
			addChild(Reset_Image);
			addChild(Reset_Image_Press);
			
			//Children page 1
			addChild(C11_Image);
			addChild(C11_Image_Press);
			addChild(C12_Image);
			addChild(C12_Image_Press);
			addChild(C13_Image);
			addChild(C13_Image_Press);
			addChild(C14_Image);
			addChild(C14_Image_Press);
			addChild(C21_Image);
			addChild(C21_Image_Press);
			addChild(C22_Image);
			addChild(C22_Image_Press);
			addChild(C23_Image);
			addChild(C23_Image_Press);
			
			//Children page 2
			addChild(C31_Image);
			addChild(C31_Image_Press);
			addChild(C32_Image);
			addChild(C32_Image_Press);
			addChild(C41_Image);
			addChild(C41_Image_Press);
			addChild(C42_Image);
			addChild(C42_Image_Press);
			addChild(C43_Image);
			addChild(C43_Image_Press);
			
			//Children page 3
			addChild(C51_Image);
			addChild(C51_Image_Press);
			addChild(C52_Image);
			addChild(C52_Image_Press);
			addChild(C53_Image);
			addChild(C53_Image_Press);
			addChild(C54_Image);
			addChild(C54_Image_Press);
			addChild(C55_Image);
			addChild(C55_Image_Press);
			addChild(C56_Image);
			addChild(C56_Image_Press);
			
			//Children page 4 && Adult page 4 
			addChild(CA_01_Image);
			addChild(CA_01_Image_Press);
			addChild(CA_02_Image);
			addChild(CA_02_Image_Press);
			addChild(CA_03_Image);
			addChild(CA_03_Image_Press);
			addChild(CA_04_Image);
			addChild(CA_04_Image_Press);
			addChild(CA_05_Image);
			addChild(CA_05_Image_Press);
			addChild(CA_06_Image);
			addChild(CA_06_Image_Press);
			addChild(CA_07_Image);
			addChild(CA_07_Image_Press);
			addChild(CA_08_Image);
			addChild(CA_08_Image_Press);
			addChild(CA_09_Image);
			addChild(CA_09_Image_Press);
			addChild(CA_10_Image);
			addChild(CA_10_Image_Press);
			addChild(CA_11_Image);
			addChild(CA_11_Image_Press);
			addChild(CA_12_Image);
			addChild(CA_12_Image_Press);
			addChild(CA_13_Image);
			addChild(CA_13_Image_Press);
			addChild(CA_14_Image);
			addChild(CA_14_Image_Press);
			addChild(CA_15_Image);
			addChild(CA_15_Image_Press);
			addChild(CA_16_Image);
			addChild(CA_16_Image_Press);
			addChild(CA_17_Image);
			addChild(CA_17_Image_Press);
			addChild(CA_18_Image);
			addChild(CA_18_Image_Press);
			addChild(CA_19_Image);
			addChild(CA_19_Image_Press);
			addChild(CA_20_Image);
			addChild(CA_20_Image_Press);
			addChild(CA_21_Image);
			addChild(CA_21_Image_Press);
			addChild(CA_22_Image);
			addChild(CA_22_Image_Press);
			addChild(CA_23_Image);
			addChild(CA_23_Image_Press);
			addChild(CA_24_Image);
			addChild(CA_24_Image_Press);	
			addChild(CA_25_Image);
			addChild(CA_25_Image_Press);
			addChild(CA_26_Image);
			addChild(CA_26_Image_Press);
			addChild(CA_27_Image);
			addChild(CA_27_Image_Press);
			addChild(CA_28_Image);
			addChild(CA_28_Image_Press);
			
			//Adult page 1
			addChild(A11_Image);
			addChild(A11_Image_Press);
			addChild(A12_Image);
			addChild(A12_Image_Press);
			addChild(A13_Image);
			addChild(A13_Image_Press);
			addChild(A21_Image);
			addChild(A21_Image_Press);
			addChild(A22_Image);
			addChild(A22_Image_Press);
			addChild(A23_Image);
			addChild(A23_Image_Press);
			addChild(A24_Image);
			addChild(A24_Image_Press);
			
			//Adult page 2
			addChild(A31_Image);
			addChild(A31_Image_Press);
			addChild(A32_Image);
			addChild(A32_Image_Press);
			
			//-- shower or tub
			addChild(A41_Image);
			addChild(A41_Image_Press);
			addChild(A42_Image);
			addChild(A42_Image_Press);
			addChild(A43_Image);
			addChild(A43_Image_Press);
			addChild(A44_Image);
			addChild(A44_Image_Press);
			
			//Adult page 3
			addChild(A51_Image);
			addChild(A51_Image_Press);
			addChild(A52_Image);
			addChild(A52_Image_Press);
			addChild(A53_Image);
			addChild(A53_Image_Press);
			addChild(A61_Image);
			addChild(A61_Image_Press);
			addChild(A62_Image);
			addChild(A62_Image_Press);
			addChild(A63_Image);
			addChild(A63_Image_Press);
			addChild(A64_Image);
			addChild(A64_Image_Press);
			addChild(A65_Image);
			addChild(A65_Image_Press);
			
			//Adult page 5
			addChild(A8_1_Image);
			addChild(A8_1_Image_Press);
			addChild(A8_2_Image);
			addChild(A8_2_Image_Press);
			addChild(A8_1_Image);
			addChild(A8_3_Image_Press);
			addChild(A8_3_Image);
			addChild(A8_4_Image_Press);
			addChild(A8_4_Image);
			addChild(A8_5_Image_Press);
			addChild(A8_5_Image);
			addChild(A8_6_Image_Press);
			addChild(A8_6_Image);
			addChild(A8_7_Image_Press);
			addChild(A8_7_Image);
			addChild(A8_8_Image);
			addChild(A8_8_Image_Press);
			addChild(A8_9_Image);
			addChild(A8_9_Image_Press);
			addChild(A8_10_Image);
			addChild(A8_10_Image_Press);
			addChild(A8_11_Image);
			addChild(A8_11_Image_Press);
			addChild(A8_12_Image);
			addChild(A8_12_Image_Press);
			
			addChild(resultPolution);
			
			stage.addEventListener(Event.ENTER_FRAME, enterFrameHandler);
			stage.addEventListener(MouseEvent.MOUSE_UP, onMouseUpHandler);
			stage.addEventListener(MouseEvent.MOUSE_DOWN, onMouseDownHandler);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, onMouseMove);
			
			prevTime = getTimer();
		}
		
		//FINITE MACHINE STATE MAIN LOOP
		private function enterFrameHandler(event:Event):void
		{
			//Get time
			var currTime:int = getTimer();
			if((currTime - prevTime > screenTime) && (state != 0))
			{
				firstCallState = true;
				state = 0;
			}
			
			if ( (state == 0) || (state == 1) || (state == 2) || (state == 3) || (state == 4) || (state == 5) || (state == 6) || (state == 7) 
				|| (state == 8) || (state == 9) || (state == 10) || (state == 11) || (state == 12) || (state == 13) || (state == 14) || (state == 15)   ) 
			{
				//Screensaver
				if(state == 0)
				{
					if(firstCallState)
					{
						hideAllMedia();
						//If the player were running they will be stoped
						player.stop();					
						player2.stop(); 
						resetAnswerValues();
						removeMediaListeners();
						screensaverVideo.visible = true;
						screensaverVideo.load( new URLRequest(VIDEO0));
						screensaverVideo.addEventListener(MouseEvent.CLICK, clickScrSaver);	
						firstCallState = false;
					}
				}
				
				//Language selection
				if(state == 1)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						backLANGUAGE.visible = true;
						SP_Image.visible = true;
						VC_Image.visible = true;
						SP_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedEs);
						SP_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedEs);
						VC_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedVc);
						VC_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedVc);
						firstCallState = false;
					}
				}
				
				//video intro
				if(state == 2)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipVideo);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipVideo);
						
						if(lang_selected == 0)
						{
							player.visible = true;
							player.play();
						}
						
						if(lang_selected == 1)
						{
							player2.visible = true;
							player2.play();
						}
						
						firstCallState = false;
					}
				}
				
				//Seleccion age page 
				if(state == 3)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						
						if(lang_selected == 0)
						{
							backAGE.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backAGE2.visible = true;
						}
						
						Adult_Image.visible = true;
						Child_Image.visible = true;
						
						Child_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedChild);
						Child_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedChild);
						
						Adult_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedAdult);
						Adult_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedAdult);
						
						firstCallState = false;
					}
				}
				//Adult question page #1
				if(state == 4)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA1);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipA1);
						
						setAdultPage1();
						
						if(lang_selected == 0)
						{
							backADULT1ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backADULT1VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Adult question page #2
				if(state == 5)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA2);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipA2);
						
						setAdultPage2();
						
						if(lang_selected == 0)
						{
							backADULT2ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backADULT2VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Adult question page #3
				if(state == 6)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA3);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipA3);
						
						setAdultPage3();
						
						if(lang_selected == 0)
						{
							backADULT3ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backADULT3VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Adult question page #4
				if(state == 7)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA4);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipA4);
						
						setPageAC();
						
						if(lang_selected == 0)
						{
							backADULT4ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backADULT4VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Adult question page #5
				if(state == 8)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA5);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipA5);
						
						setAdultPage5();
						
						if(lang_selected == 0)
						{
							backADULT5ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backADULT5VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Child question page #1
				if(state == 9)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC1);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipC1);
						
						setChildPage1();
						
						if(lang_selected == 0)
						{
							backCHILD1ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backCHILD1VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Child question page #2
				if(state == 10)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC2);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipC2);
						
						setChildPage2();
						
						if(lang_selected == 0)
						{
							backCHILD2ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backCHILD2VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Child question page #3
				if(state == 11)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC3);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipC3);
						
						setChildPage3();
						
						if(lang_selected == 0)
						{
							backCHILD3ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backCHILD3VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Child question page #4
				if(state == 12)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC4);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkipC4);
						
						setPageAC();
						
						if(lang_selected == 0)
						{
							backCHILD4ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backCHILD4VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Result page #1 both adult/child 
				if(state == 13)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						
						Reset_Image.visible = true;
						Reset_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
						Reset_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedReset);
						
						
						resultPolution.visible = true;
						
						if(lang_selected == 0)
						{
							backRESULT1ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backRESULT1VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Result page #2 both adult/child
				if(state == 14)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						
						Reset_Image.visible = true;
						Reset_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
						Reset_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedReset);
						
						
						resultPolution.visible = true;
						
						if(lang_selected == 0)
						{
							backRESULT2ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backRESULT2VC.visible = true;
						}
						
						firstCallState = false;
					}
				}
				//Result page #3 both adult/child
				if(state == 15)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeMediaListeners();
						
						Reset_Image.visible = true;
						Reset_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
						Reset_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedReset);
						
						
						resultPolution.visible = true;
						
						if(lang_selected == 0)
						{
							backRESULT3ES.visible = true;
						}
						
						if(lang_selected == 1)
						{
							backRESULT3VC.visible = true;
						}
						
						firstCallState = false;
					}
				}

			}
			else
			{
				trace("Bad stage transition")
			}
		}
		
		public function resetAnswerValues():void
		{
			child[0] = 0;
			child[1] = 0;
			child[2] = 0;
			child[3] = 0;
			child[4] = 0;
			child[5] = 0;
			
			adult[0] = 0;
			adult[1] = 0;
			adult[2] = 0;
			adult[3] = 0;
			adult[4] = 0;
			adult[5] = 0;
			adult[6] = 0;
			adult[7] = 0;
			
			rides[0] = 0;
			rides[1] = 0;
			rides[2] = 0;
			rides[3] = 0;
			rides[4] = 0;
			rides[5] = 0;
			rides[6] = 0;
			
			travels[0] = 0;
			travels[1] = 0;
			travels[2] = 0;
			
			bike = false;
			feet = false;
						
			resultPolution.text = "";
		}
		
		private function setAdultPage1():void 
		{
			skip_Image_Off.visible=true;
			//Question 1 buttons
			A11_Image.visible = true;
			A11_Image_Press.visible = false;
			A12_Image.visible = true;
			A12_Image_Press.visible = false;
			A13_Image.visible = true;
			A13_Image_Press.visible = false;
			
			A11_Image.addEventListener(MouseEvent.CLICK, pressedA11);
			A11_Image_Press.addEventListener(MouseEvent.CLICK, pressedA11);
			A12_Image.addEventListener(MouseEvent.CLICK, pressedA12);
			A12_Image_Press.addEventListener(MouseEvent.CLICK, pressedA12);
			A13_Image.addEventListener(MouseEvent.CLICK, pressedA13);
			A13_Image_Press.addEventListener(MouseEvent.CLICK, pressedA13);
			
			//Question 2 buttons
			A21_Image.visible = true;
			A21_Image_Press.visible = false;
			A22_Image.visible = true;
			A22_Image_Press.visible = false;
			A23_Image.visible = true;
			A23_Image_Press.visible = false;
			A24_Image.visible = true;
			A24_Image_Press.visible = false;
			
			A21_Image.addEventListener(MouseEvent.CLICK, pressedA21);
			A21_Image_Press.addEventListener(MouseEvent.CLICK, pressedA21);
			A22_Image.addEventListener(MouseEvent.CLICK, pressedA22);
			A22_Image_Press.addEventListener(MouseEvent.CLICK, pressedA22);
			A23_Image.addEventListener(MouseEvent.CLICK, pressedA23);
			A23_Image_Press.addEventListener(MouseEvent.CLICK, pressedA23);
			A24_Image.addEventListener(MouseEvent.CLICK, pressedA24);
			A24_Image_Press.addEventListener(MouseEvent.CLICK, pressedA24);
		}
		
		private function setAdultPage2():void 
		{
			skip_Image_Off.visible=true;
			//Question 3 buttons
			A31_Image.visible = true;
			A31_Image_Press.visible = false;
			A32_Image.visible = true;
			A32_Image_Press.visible = false;
			
			A31_Image.addEventListener(MouseEvent.CLICK, pressedA31);
			A31_Image_Press.addEventListener(MouseEvent.CLICK, pressedA31);
			A32_Image.addEventListener(MouseEvent.CLICK, pressedA32);
			A32_Image_Press.addEventListener(MouseEvent.CLICK, pressedA32);
			
			shower_ES.visible = false;
			shower_VC.visible = false;
			tub_ES.visible = false;
			tub_VC.visible = false;
			
			//Question 4 buttons
			A41_Image.visible = false;
			A41_Image_Press.visible = false;
			A42_Image.visible = false;
			A42_Image_Press.visible = false;
			A43_Image.visible = false;
			A43_Image_Press.visible = false;
			A44_Image.visible = false;
			A44_Image_Press.visible = false;
			
			A41_Image.addEventListener(MouseEvent.CLICK, pressedA41);
			A41_Image_Press.addEventListener(MouseEvent.CLICK, pressedA41);
			A42_Image.addEventListener(MouseEvent.CLICK, pressedA42);
			A42_Image_Press.addEventListener(MouseEvent.CLICK, pressedA42);
			A43_Image.addEventListener(MouseEvent.CLICK, pressedA43);
			A43_Image_Press.addEventListener(MouseEvent.CLICK, pressedA43);
			A44_Image.addEventListener(MouseEvent.CLICK, pressedA44);
			A44_Image_Press.addEventListener(MouseEvent.CLICK, pressedA44);
		}
		
		private function setAdultPage3():void 
		{
			skip_Image_Off.visible=true;
			//Question 5 buttons
			A51_Image.visible = true;
			A51_Image_Press.visible = false;
			A52_Image.visible = true;
			A52_Image_Press.visible = false;
			A53_Image.visible = true;
			A53_Image_Press.visible = false;
			
			A51_Image.addEventListener(MouseEvent.CLICK, pressedA51);
			A51_Image_Press.addEventListener(MouseEvent.CLICK, pressedA51);
			A52_Image.addEventListener(MouseEvent.CLICK, pressedA52);
			A52_Image_Press.addEventListener(MouseEvent.CLICK, pressedA52);
			A53_Image.addEventListener(MouseEvent.CLICK, pressedA53);
			A53_Image_Press.addEventListener(MouseEvent.CLICK, pressedA53);
			
			//Question 6 checkboxes
			A61_Image.visible = true;
			A61_Image_Press.visible = false;
			A62_Image.visible = true;
			A62_Image_Press.visible = false;
			A63_Image.visible = true;
			A63_Image_Press.visible = false;
			A64_Image.visible = true;
			A64_Image_Press.visible = false;
			A65_Image.visible = true;
			A65_Image_Press.visible = false;
			
			A61_Image.addEventListener(MouseEvent.CLICK, clickA61);
			A61_Image_Press.addEventListener(MouseEvent.CLICK, clickA61);
			A62_Image.addEventListener(MouseEvent.CLICK, clickA62);
			A62_Image_Press.addEventListener(MouseEvent.CLICK, clickA62);
			A63_Image.addEventListener(MouseEvent.CLICK, clickA63);
			A63_Image_Press.addEventListener(MouseEvent.CLICK, clickA63);
			A64_Image.addEventListener(MouseEvent.CLICK, clickA64);
			A64_Image_Press.addEventListener(MouseEvent.CLICK,clickA64);
			A65_Image.addEventListener(MouseEvent.CLICK, clickA65);
			A65_Image_Press.addEventListener(MouseEvent.CLICK, clickA65);
		}
		
		private function setAdultPage5():void 
		{
			skip_Image_Off.visible=true;
			//Question 8 radio buttons
			A8_1_Image.visible = true;
			A8_1_Image_Press.visible = false;
			A8_2_Image.visible = true;
			A8_2_Image_Press.visible = false;
			A8_3_Image.visible = true;
			A8_3_Image_Press.visible = false;
			A8_4_Image.visible = true;
			A8_4_Image_Press.visible = false;
			A8_5_Image.visible = true;
			A8_5_Image_Press.visible = false;
			A8_6_Image.visible = true;
			A8_6_Image_Press.visible = false;
			A8_7_Image.visible = true;
			A8_7_Image_Press.visible = false;
			A8_8_Image.visible = true;
			A8_8_Image_Press.visible = false;
			A8_9_Image.visible = true;
			A8_9_Image_Press.visible = false;
			A8_10_Image.visible = true;
			A8_10_Image_Press.visible = false;
			A8_11_Image.visible = true;
			A8_11_Image_Press.visible = false;
			A8_12_Image.visible = true;
			A8_12_Image_Press.visible = false;
			
			A8_1_Image.addEventListener(MouseEvent.CLICK, clickedA8_01);
			A8_1_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_01);
			A8_2_Image.addEventListener(MouseEvent.CLICK, clickedA8_02);
			A8_2_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_02);
			A8_3_Image.addEventListener(MouseEvent.CLICK, clickedA8_03);
			A8_3_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_03);
			A8_4_Image.addEventListener(MouseEvent.CLICK, clickedA8_04);
			A8_4_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_04);
			A8_5_Image.addEventListener(MouseEvent.CLICK, clickedA8_05);
			A8_5_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_05);
			A8_6_Image.addEventListener(MouseEvent.CLICK, clickedA8_06);
			A8_6_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_06)
			A8_7_Image.addEventListener(MouseEvent.CLICK, clickedA8_07);
			A8_7_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_07);
			A8_8_Image.addEventListener(MouseEvent.CLICK, clickedA8_08);
			A8_8_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_08);
			A8_9_Image.addEventListener(MouseEvent.CLICK, clickedA8_09);
			A8_9_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_09);
			A8_10_Image.addEventListener(MouseEvent.CLICK, clickedA8_10);
			A8_10_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_10);
			A8_11_Image.addEventListener(MouseEvent.CLICK, clickedA8_11);
			A8_11_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_11);
			A8_12_Image.addEventListener(MouseEvent.CLICK, clickedA8_12);
			A8_12_Image_Press.addEventListener(MouseEvent.CLICK, clickedA8_12)
		}
		
		private function setChildPage1():void 
		{
			skip_Image_Off.visible=true;
			//Question 1 checkboxes
			C11_Image.visible = true;
			C11_Image_Press.visible = false;
			C12_Image.visible = true;
			C12_Image_Press.visible = false;
			C13_Image.visible = true;
			C13_Image_Press.visible = false;
			C14_Image.visible = true;
			C14_Image_Press.visible = false;
			
			C11_Image.addEventListener(MouseEvent.CLICK, clickedC11);
			C12_Image.addEventListener(MouseEvent.CLICK, clickedC12);
			C13_Image.addEventListener(MouseEvent.CLICK, clickedC13);
			C14_Image.addEventListener(MouseEvent.CLICK, clickedC14);
			C11_Image_Press.addEventListener(MouseEvent.CLICK, clickedC11);
			C12_Image_Press.addEventListener(MouseEvent.CLICK, clickedC12);
			C13_Image_Press.addEventListener(MouseEvent.CLICK, clickedC13);
			C14_Image_Press.addEventListener(MouseEvent.CLICK, clickedC14);
			
			//Question 2 buttons
			C21_Image.visible = true;
			C21_Image_Press.visible = false;
			C22_Image.visible = true;
			C22_Image_Press.visible = false;
			C23_Image.visible = true;
			C23_Image_Press.visible = false;
			
			C21_Image.addEventListener(MouseEvent.CLICK, pressedC21);
			C21_Image_Press.addEventListener(MouseEvent.CLICK, pressedC21);
			C22_Image.addEventListener(MouseEvent.CLICK, pressedC22);
			C22_Image_Press.addEventListener(MouseEvent.CLICK, pressedC22);
			C23_Image.addEventListener(MouseEvent.CLICK, pressedC23);
			C23_Image_Press.addEventListener(MouseEvent.CLICK, pressedC23);
		}
		
		private function setChildPage2():void 
		{
			skip_Image_Off.visible=true;
			//Question 3 buttons
			C31_Image.visible = true;
			C31_Image_Press.visible = false;
			C32_Image.visible = true;
			C32_Image_Press.visible = false;
			
			C31_Image.addEventListener(MouseEvent.CLICK, pressedC31);
			C31_Image_Press.addEventListener(MouseEvent.CLICK, pressedC31);
			C32_Image.addEventListener(MouseEvent.CLICK, pressedC32);
			C32_Image_Press.addEventListener(MouseEvent.CLICK, pressedC32);
			
			//Question 4 buttons
			C41_Image.visible = true;
			C41_Image_Press.visible = false;
			C42_Image.visible = true;
			C42_Image_Press.visible = false;
			C43_Image.visible = true;
			C43_Image_Press.visible = false;
			
			C41_Image.addEventListener(MouseEvent.CLICK, pressedC41);
			C41_Image_Press.addEventListener(MouseEvent.CLICK, pressedC41);
			C42_Image.addEventListener(MouseEvent.CLICK, pressedC42);
			C42_Image_Press.addEventListener(MouseEvent.CLICK, pressedC42);
			C43_Image.addEventListener(MouseEvent.CLICK, pressedC43);
			C43_Image_Press.addEventListener(MouseEvent.CLICK, pressedC43);
		}
		
		private function setChildPage3():void 
		{
			skip_Image_Off.visible=false; // se puede continuar sin seleccinar nada
			//Question 5 checkboxes
			C51_Image.visible = true;
			C51_Image_Press.visible = false;
			C52_Image.visible = true;
			C52_Image_Press.visible = false;
			C53_Image.visible = true;
			C53_Image_Press.visible = false;
			C54_Image.visible = true;
			C54_Image_Press.visible = false;
			C55_Image.visible = true;
			C55_Image_Press.visible = false;
			C56_Image.visible = true;
			C56_Image_Press.visible = false;
			
			C51_Image.addEventListener(MouseEvent.CLICK, clickedC51);
			C52_Image.addEventListener(MouseEvent.CLICK, clickedC52);
			C53_Image.addEventListener(MouseEvent.CLICK, clickedC53);
			C54_Image.addEventListener(MouseEvent.CLICK, clickedC54);
			C55_Image.addEventListener(MouseEvent.CLICK, clickedC55);
			C56_Image.addEventListener(MouseEvent.CLICK, clickedC56);
			
			C51_Image_Press.addEventListener(MouseEvent.CLICK, clickedC51);
			C52_Image_Press.addEventListener(MouseEvent.CLICK, clickedC52);
			C53_Image_Press.addEventListener(MouseEvent.CLICK, clickedC53);
			C54_Image_Press.addEventListener(MouseEvent.CLICK, clickedC54);
			C55_Image_Press.addEventListener(MouseEvent.CLICK, clickedC55);
			C56_Image_Press.addEventListener(MouseEvent.CLICK, clickedC56);
		}
		
		private function setPageAC():void 
		{
			skip_Image_Off.visible=true;
			CA_01_Image.visible = true;
			CA_01_Image_Press.visible = false;
			CA_02_Image.visible = true;
			CA_02_Image_Press.visible = false;
			CA_03_Image.visible = true;
			CA_03_Image_Press.visible = false;
			CA_04_Image.visible = true;
			CA_04_Image_Press.visible = false;
			CA_05_Image.visible = true;
			CA_05_Image_Press.visible = false;
			CA_06_Image.visible = true;
			CA_06_Image_Press.visible = false;
			CA_07_Image.visible = true;
			CA_07_Image_Press.visible = false;
			CA_08_Image.visible = true;
			CA_08_Image_Press.visible = false;
			CA_09_Image.visible = true;
			CA_09_Image_Press.visible = false;
			CA_10_Image.visible = true;
			CA_10_Image_Press.visible = false;
			CA_11_Image.visible = true;
			CA_11_Image_Press.visible = false;
			CA_12_Image.visible = true;
			CA_12_Image_Press.visible = false;
			CA_13_Image.visible = true;
			CA_13_Image_Press.visible = false;
			CA_14_Image.visible = true;
			CA_14_Image_Press.visible = false;
			CA_15_Image.visible = true;
			CA_15_Image_Press.visible = false;
			CA_16_Image.visible = true;
			CA_16_Image_Press.visible = false;
			CA_17_Image.visible = true;
			CA_17_Image_Press.visible = false;
			CA_18_Image.visible = true;
			CA_18_Image_Press.visible = false;
			CA_19_Image.visible = true;
			CA_19_Image_Press.visible = false;
			CA_20_Image.visible = true;
			CA_20_Image_Press.visible = false;
			CA_21_Image.visible = true;
			CA_21_Image_Press.visible = false;
			CA_22_Image.visible = true;
			CA_22_Image_Press.visible = false;
			CA_23_Image.visible = true;
			CA_23_Image_Press.visible = false;
			CA_24_Image.visible = true;
			CA_24_Image_Press.visible = false;
			CA_25_Image.visible = true;
			CA_25_Image_Press.visible = false;
			CA_26_Image.visible = true;
			CA_26_Image_Press.visible = false;
			CA_27_Image.visible = true;
			CA_27_Image_Press.visible = false;
			CA_28_Image.visible = true;
			CA_28_Image_Press.visible = false;
			
			CA_01_Image.addEventListener(MouseEvent.CLICK, clickedAC_01);
			CA_01_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_01);
			CA_02_Image.addEventListener(MouseEvent.CLICK, clickedAC_02);
			CA_02_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_02);
			CA_03_Image.addEventListener(MouseEvent.CLICK, clickedAC_03);
			CA_03_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_03);
			CA_04_Image.addEventListener(MouseEvent.CLICK, clickedAC_04);
			CA_04_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_04);
			CA_05_Image.addEventListener(MouseEvent.CLICK, clickedAC_05);
			CA_05_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_05);
			CA_06_Image.addEventListener(MouseEvent.CLICK, clickedAC_06);
			CA_06_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_06);
			CA_07_Image.addEventListener(MouseEvent.CLICK, clickedAC_07);
			CA_07_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_07);
			CA_08_Image.addEventListener(MouseEvent.CLICK, clickedAC_08);
			CA_08_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_08);
			CA_09_Image.addEventListener(MouseEvent.CLICK, clickedAC_09);
			CA_09_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_09);
			CA_10_Image.addEventListener(MouseEvent.CLICK, clickedAC_10);
			CA_10_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_10);
			CA_11_Image.addEventListener(MouseEvent.CLICK, clickedAC_11);
			CA_11_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_11);
			CA_12_Image.addEventListener(MouseEvent.CLICK, clickedAC_12);
			CA_12_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_12);
			CA_13_Image.addEventListener(MouseEvent.CLICK, clickedAC_13);
			CA_13_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_13);
			CA_14_Image.addEventListener(MouseEvent.CLICK, clickedAC_14);
			CA_14_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_14);
			CA_15_Image.addEventListener(MouseEvent.CLICK, clickedAC_15);
			CA_15_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_15);
			CA_16_Image.addEventListener(MouseEvent.CLICK, clickedAC_16);
			CA_16_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_16);
			CA_17_Image.addEventListener(MouseEvent.CLICK, clickedAC_17);
			CA_17_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_17);
			CA_18_Image.addEventListener(MouseEvent.CLICK, clickedAC_18);
			CA_18_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_18);
			CA_19_Image.addEventListener(MouseEvent.CLICK, clickedAC_19);
			CA_19_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_19);
			CA_20_Image.addEventListener(MouseEvent.CLICK, clickedAC_20);
			CA_20_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_20);
			CA_21_Image.addEventListener(MouseEvent.CLICK, clickedAC_21);
			CA_21_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_21);
			CA_22_Image.addEventListener(MouseEvent.CLICK, clickedAC_22);
			CA_22_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_22);
			CA_23_Image.addEventListener(MouseEvent.CLICK, clickedAC_23);
			CA_23_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_23);
			CA_24_Image.addEventListener(MouseEvent.CLICK, clickedAC_24);
			CA_24_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_24);
			CA_25_Image.addEventListener(MouseEvent.CLICK, clickedAC_25);
			CA_25_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_25);
			CA_26_Image.addEventListener(MouseEvent.CLICK, clickedAC_26);
			CA_26_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_26);
			CA_27_Image.addEventListener(MouseEvent.CLICK, clickedAC_27);
			CA_27_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_27);
			CA_28_Image.addEventListener(MouseEvent.CLICK, clickedAC_28);
			CA_28_Image_Press.addEventListener(MouseEvent.CLICK, clickedAC_28);
		}
		
		//LOAD HANDLERS
		
		//Load the background image only once
		private function onLoadBck(e:Event = null):void 
		{
			//Remove old listeners
			e.target.removeEventListener(Event.COMPLETE, onLoadBck);
		}
		
		//MOUSE HANDLERS
		
		private function onMouseMove(e:MouseEvent):void
		{
			prevTime = getTimer();
		}
		
		//get mouse down status
		private function onMouseDownHandler(e:MouseEvent):void
		{
			_mouseClicked = true;
		}
		
		//Get mouse up status
		private function onMouseUpHandler(e:MouseEvent):void
		{
			_mouseClicked = false;
			prevTime = getTimer();
		}
		
		//MOUSE HANDLERS
		
		//Background video on click handler
		private function clickScrSaver(e:MouseEvent):void 
		{
			screensaverVideo.unloadAndStop(false);
			firstCallState = true;
			state = 1;
		}
		
		private function pressedEs(event:MouseEvent):void 
		{
			SP_Image_Press.visible = true;
			SP_Image.visible = false;
		}
		
		private function releasedEs(event:MouseEvent):void 
		{
			SP_Image.visible = true;
			SP_Image_Press.visible = false;
			lang_selected = 0;
			firstCallState = true;
			state = 2;	
		}
		
		private function pressedVc(event:MouseEvent):void 
		{
			VC_Image_Press.visible = true;
			VC_Image.visible = false;
		}
		
		private function releasedVc(event:MouseEvent):void 
		{
			VC_Image.visible = true;
			VC_Image_Press.visible = false;
			lang_selected = 1;
			firstCallState = true;
			state = 2;	
		}
		
		private function pressedSkipVideo(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
		}
		
		private function releasedSkipVideo(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			player.stop();
			player2.stop();
			firstCallState = true;
			state = 3;
		}
		
		private function pressedChild(event:MouseEvent):void 
		{
			Child_Image_Press.visible = true;
			Child_Image.visible = false;
		}
		
		private function releasedChild(event:MouseEvent):void 
		{
			Child_Image.visible = true;
			Child_Image_Press.visible = false;
			firstCallState = true;
			state = 9;	
		}
		
		private function pressedAdult(event:MouseEvent):void 
		{
			Adult_Image_Press.visible = true;
			Adult_Image.visible = false;
		}
		
		private function releasedAdult(event:MouseEvent):void 
		{
			Adult_Image.visible = true;
			Adult_Image_Press.visible = false;
			firstCallState = true;
			state = 4;	
		}
		
		private function check1A():void 
		{
			if( (adult[0] > 0) && (adult[1] > 0)  )
			{
				allDoneA1 = true;
				skip_Image_Off.visible=false;
			}
		}
		
		private function check2A():void 
		{
			if( (adult[2] >= 0) && (adult[3] > 0) )
			{
				allDoneA2 = true;
				skip_Image_Off.visible=false;
			} else skip_Image_Off.visible=true;
		}
		
		private function check3A():void 
		{
			if( adult[4] > 0 )
			{
				allDoneA3 = true;
				getAdult6Values();
				skip_Image_Off.visible=false;
			}
		}
		
		private function check4A():void 
		{
			if( (rides[0] > 0) && (rides[1] > 0) && (rides[2] > 0) && (rides[3] > 0) && (rides[4] > 0) && bike && feet )
			{
				allDoneA4 = true;
				adult[6] = rides[0] + rides[1] + rides[2] + rides[3] + rides[4];
				skip_Image_Off.visible=false;
			}
		}
		
		private function check5A():void 
		{
			if( (travels[0] > 0) && (travels[1] > 0) && (travels[2] > 0) )
			{
				allDoneA5 = true;
				adult[7] = travels[0] + travels[1] + travels[2];
				skip_Image_Off.visible=false;
			}
		}
		
		private function check1C():void 
		{
			if( child[1] > 0  )
			{
				allDoneC1 = true;
				getChild1Values();
				skip_Image_Off.visible=false;
			}
		}
		
		private function check2C():void 
		{
			if( ( (C31_Image_Press.visible == true) || (C32_Image_Press.visible == true) )&& 
				( (C41_Image_Press.visible == true) || (C42_Image_Press.visible == true) || (C43_Image_Press.visible == true) ) )
			{
				allDoneC2 = true;
				skip_Image_Off.visible=false;
			}
		}
		
		private function check3C():void 
		{
				allDoneC3 = true;
				getChild5Values();
				skip_Image_Off.visible=false;
		}
		
		private function check4C():void 
		{
			if( (rides[0] > 0) && (rides[1] > 0) && (rides[2] > 0) && (rides[3] > 0) && (rides[4] > 0) && bike && feet )
			{
				allDoneC4 = true;
				child[5] = rides[0] + rides[1] + rides[2] + rides[3] + rides[4];
				skip_Image_Off.visible=false;
			}
		}
		
		private function pressedReset(event:MouseEvent):void
		{
			Reset_Image_Press.visible=true;
			Reset_Image.visible=false;
		}
		
		private function releasedReset(event:MouseEvent):void
		{
			Reset_Image_Press.visible=false;
			Reset_Image.visible=true;
			
			firstCallState=true;
			state=1;
		}
		
		//FORMs HANDLERS
		
		private function pressedSkipA1(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check1A();
		}
		
		private function releasedSkipA1(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneA1) 
			{
				firstCallState = true;
				state = 5;
			}
		}
		
		private function pressedSkipA2(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check2A();
		}
		
		private function releasedSkipA2(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneA2)
			{
				firstCallState = true;
				state = 6;
			}
		}
		
		private function pressedSkipA3(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check3A();
		}
		
		private function releasedSkipA3(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneA3)
			{
				firstCallState = true;
				state = 7;
			}
		}
		
		private function pressedSkipA4(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check4A();
		}
		
		private function releasedSkipA4(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneA4)
			{
				firstCallState = true;
				state = 8;
			}
		}
		
		private function pressedSkipA5(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check5A();
		}
		
		private function releasedSkipA5(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneA5)
			{
				firstCallState = true;
				checkAdultResult();
			}
		}
		
		private function pressedSkipC1(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check1C();
		}
		
		private function releasedSkipC1(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneC1)
			{
				firstCallState = true;
				state = 10;
			}
		}
		
		private function pressedSkipC2(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check2C();
		}
		
		private function releasedSkipC2(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneC2)
			{
				firstCallState = true;
				state = 11;
			}
		}
		
		private function pressedSkipC3(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check3C();
		}
		
		private function releasedSkipC3(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneC3)
			{
				firstCallState = true;
				state = 12;
			}
		}
		
		private function pressedSkipC4(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
			check4C();
		}
		
		private function releasedSkipC4(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			
			if(allDoneC4)
			{
				firstCallState = true;
				checkChildResult();//language, result maths -> 13, 14, 15
			}
		}
		
		private function checkChildResult():void
		{
			var result:Number = child[0] + child[1] + child[2] + child[3] + child[4] + child[5];
			var polution:Number = getChildPolution(result);
			
			resultPolution.text = get1Decimal(polution);
			
			if(polution <= 8)
			{
				state = 13;
				firstCallState = true;
			}
			
			if( (polution >= 8) && (polution <= 14))
			{
				state = 14;
				firstCallState = true;
			}
			
			if(polution > 14)
			{
				state = 15;
				firstCallState = true;
			}
		}
		
		private function checkAdultResult():void
		{
			var result:Number = adult[0] + adult[1] + adult[2] + adult[4] + adult[3] + adult[5] + adult[6] + adult[7];
			var polution:Number = getAdultPolution(result);
			
			resultPolution.text = get1Decimal(polution);
			
			if(polution <= 8)
			{
				state = 13;
				firstCallState = true;
			}
			
			if( (polution >= 8) && (polution <= 14))
			{
				state = 14;
				firstCallState = true;
			}
			
			if(polution > 14)
			{
				state = 15;
				firstCallState = true;
			}
		}
		
		private function getChildPolution(res:Number):Number
		{
			var out:Number = 2;
			
			//result range: 336 (-100<->236) / table range: 18 (2<->20) => 336/18 = 18.6
			
			out = 100 + res;
			out = out/18.6;
			out = out + 2;
			
			if(out > 20) 
			{
				out = 20;
			}
			
			if(out < 2) 
			{
				out = 2;
			}
			
			return out;
		}
		
		private function getAdultPolution(res:Number):Number
		{
			var out:Number = 2;
			
			//result range: 738 (108<->846) / table range: 18 (2<->20) => 738/18 = 41
			out = res/41;
			out = 2 + out;
			
			if(out > 20) 
			{
				out = 20;
			}
			
			if(out < 2) 
			{
				out = 2;
			}
			
			return out;
		}
		
		private function get1Decimal(val:Number):String
		{
			var valInt:String = "";
			var valDec:String = "";
			var valStr:String = "";
			var out:String = "";
			
			valStr = val.toString(10);
			var dec:Number = valStr.indexOf(".");
			
			if( (dec) == -1 )
			{
				out = valStr + ".0";
			}
			else 
			{
				valInt = valStr.substr(0, dec);		
				valDec = valStr.substr(dec+1, 1);	
				out = valInt + "." + valDec;
			}
			
			return out;
		}
		
		///BUTTONS HANDELING
		
		private function pressedC21(event:MouseEvent):void 
		{
			C21_Image.visible = false;
			C22_Image.visible = true;
			C23_Image.visible = true;

			C21_Image_Press.visible = true;
			C22_Image_Press.visible = false;
			C23_Image_Press.visible = false;
			
			child[1] = 9;
			check1C();
		}
				
		private function pressedC22(event:MouseEvent):void 
		{
			C21_Image.visible = true;
			C22_Image.visible = false;
			C23_Image.visible = true;
			
			C21_Image_Press.visible = false;
			C22_Image_Press.visible = true;
			C23_Image_Press.visible = false;
			
			child[1] = 18;
			check1C();
		}
		
		private function pressedC23(event:MouseEvent):void 
		{
			C21_Image.visible = true;
			C22_Image.visible = true;
			C23_Image.visible = false;
			
			C21_Image_Press.visible = false;
			C22_Image_Press.visible = false;
			C23_Image_Press.visible = true;
			
			child[1] = 35;
			check1C();
		}
		
		private function pressedC31(event:MouseEvent):void 
		{
			C31_Image.visible = false;
			C32_Image.visible = true;
			
			C31_Image_Press.visible = true;
			C32_Image_Press.visible = false;
			
			child[2] = 30;
			check2C();
		}
	
		private function pressedC32(event:MouseEvent):void 
		{
			C31_Image.visible = true;
			C32_Image.visible = false;
			
			C31_Image_Press.visible = false;
			C32_Image_Press.visible = true;
			
			child[2] = 0;
			check2C();
		}
		
		private function pressedC41(event:MouseEvent):void 
		{
			C41_Image.visible = false;
			C42_Image.visible = true;
			C43_Image.visible = true;
			
			C41_Image_Press.visible = true;
			C42_Image_Press.visible = false;
			C43_Image_Press.visible = false;
			
			child[3] =  15;
			check2C();
		}
		
		private function pressedC42(event:MouseEvent):void 
		{
			C41_Image.visible = true;
			C42_Image.visible = false;
			C43_Image.visible = true;
			
			C41_Image_Press.visible = false;
			C42_Image_Press.visible = true;
			C43_Image_Press.visible = false;
			
			child[3] = 10;
			check2C();
		}
		
		private function pressedC43(event:MouseEvent):void 
		{
			C41_Image.visible = true;
			C42_Image.visible = true;
			C43_Image.visible = true;
			
			C41_Image_Press.visible = false;
			C42_Image_Press.visible = false;
			C43_Image_Press.visible = true;
			
			child[3] = 0;
			check2C();
		}
		
		private function pressedA11(event:MouseEvent):void 
		{
			A11_Image.visible = false;
			A12_Image.visible = true;
			A13_Image.visible = true;
			
			A11_Image_Press.visible = true;
			A12_Image_Press.visible = false;
			A13_Image_Press.visible = false;
			
			adult[0] = 20;
			check1A();
		}
		
		private function pressedA12(event:MouseEvent):void 
		{
			A11_Image.visible = true;
			A12_Image.visible = false;
			A13_Image.visible = true;
			
			A11_Image_Press.visible = false;
			A12_Image_Press.visible = true;
			A13_Image_Press.visible = false;
			
			adult[0] = 30;
			check1A();
		}
		
		private function pressedA13(event:MouseEvent):void 
		{
			A11_Image.visible = true;
			A12_Image.visible = true;
			A13_Image.visible = false;
			
			A11_Image_Press.visible = false;
			A12_Image_Press.visible = false;
			A13_Image_Press.visible = true;
			
			adult[0] = 40;
			check1A();
		}
		
		
		private function pressedA21(event:MouseEvent):void 
		{
			A21_Image.visible = false;
			A22_Image.visible = true;
			A23_Image.visible = true;
			A24_Image.visible = true;
			
			A21_Image_Press.visible = true;
			A22_Image_Press.visible = false;
			A23_Image_Press.visible = false;
			A24_Image_Press.visible = false;
			
			adult[1] = 5;
			check1A();
		}
		
		private function pressedA22(event:MouseEvent):void 
		{
			A21_Image.visible = true;
			A22_Image.visible = false;
			A23_Image.visible = true;
			A24_Image.visible = true;
			
			A21_Image_Press.visible = false;
			A22_Image_Press.visible = true;
			A23_Image_Press.visible = false;
			A24_Image_Press.visible = false;
			
			adult[1] = 15;
			check1A();
		}
		
		private function pressedA23(event:MouseEvent):void 
		{
			A21_Image.visible = true;
			A22_Image.visible = true;
			A23_Image.visible = false;
			A24_Image.visible = true;
			
			A21_Image_Press.visible = false;
			A22_Image_Press.visible = false;
			A23_Image_Press.visible = true;
			A24_Image_Press.visible = false;
			
			adult[1] = 25;
			check1A();
		}
		
		private function pressedA24(event:MouseEvent):void 
		{
			A21_Image.visible = true;
			A22_Image.visible = true;
			A23_Image.visible = true;
			A24_Image.visible = false;
			
			A21_Image_Press.visible = false;
			A22_Image_Press.visible = false;
			A23_Image_Press.visible = false;
			A24_Image_Press.visible = true;
			
			adult[1] = 40;
			check1A();
		}
		
		private function pressedA31(event:MouseEvent):void 
		{
			shower_ES.visible = false;
			shower_VC.visible = false;
			tub_ES.visible = false;
			tub_VC.visible = false;
			
			A31_Image.visible = false;
			A32_Image.visible = true;

			A31_Image_Press.visible = true;
			A32_Image_Press.visible = false;
			
			if(lang_selected == 0)
			{
				shower_ES.visible = true;
			}
			if(lang_selected == 1)
			{
				shower_VC.visible = true;
			}
			
			//----------------------
			A41_Image.visible = true;
			A42_Image.visible = true;
			A43_Image.visible = true;
			A44_Image.visible = true;
			
			A41_Image_Press.visible = false;
			A42_Image_Press.visible = false;
			A43_Image_Press.visible = false;
			A44_Image_Press.visible = false;
			//----------------------
	
			adult[2] = 1;
			adult[3] = 0;//Reset any selection on times of shower/tup if this were selected earlier
			check2A();
		}
		
		private function pressedA32(event:MouseEvent):void 
		{		
			shower_ES.visible = false;
			shower_VC.visible = false;
			tub_ES.visible = false;
			tub_VC.visible = false;
			
			A31_Image.visible = true;
			A32_Image.visible = false;
			
			A31_Image_Press.visible = false;
			A32_Image_Press.visible = true;
			
			if(lang_selected == 0)
			{
				tub_ES.visible = true;
			}
			if(lang_selected == 1)
			{
				tub_VC.visible = true;
			}
			
			//----------------------
			A41_Image.visible = true;
			A42_Image.visible = true;
			A43_Image.visible = true;
			A44_Image.visible = true;
			
			A41_Image_Press.visible = false;
			A42_Image_Press.visible = false;
			A43_Image_Press.visible = false;
			A44_Image_Press.visible = false;
			//----------------------
			
			adult[2] = 4;
			adult[3] = 0;
			check2A();
		}
		
		private function pressedA41(event:MouseEvent):void 
		{
			A41_Image.visible = false;
			A42_Image.visible = true;
			A43_Image.visible = true;
			A44_Image.visible = true;
			
			A41_Image_Press.visible = true;
			A42_Image_Press.visible = false;
			A43_Image_Press.visible = false;
			A44_Image_Press.visible = false;
			
			adult[3] = 1;
			check2A();
		}

		private function pressedA42(event:MouseEvent):void 
		{
			A41_Image.visible = true;
			A42_Image.visible = false;
			A43_Image.visible = true;
			A44_Image.visible = true;
			
			A41_Image_Press.visible = false;
			A42_Image_Press.visible = true;
			A43_Image_Press.visible = false;
			A44_Image_Press.visible = false;
			
			adult[3] = 3;
			check2A();
		}
		
		private function pressedA43(event:MouseEvent):void 
		{
			A41_Image.visible = true;
			A42_Image.visible = true;
			A43_Image.visible = false;
			A44_Image.visible = true;
			
			A41_Image_Press.visible = false;
			A42_Image_Press.visible = false;
			A43_Image_Press.visible = true;
			A44_Image_Press.visible = false;
			
			adult[3] = 5;
			check2A();
		}

		private function pressedA44(event:MouseEvent):void 
		{
			A41_Image.visible = true;
			A42_Image.visible = true;
			A43_Image.visible = true;
			A44_Image.visible = false;
			
			A41_Image_Press.visible = false;
			A42_Image_Press.visible = false;
			A43_Image_Press.visible = false;
			A44_Image_Press.visible = true;
			
			adult[3] = 8;
			check2A();
		}
		
		private function pressedA51(event:MouseEvent):void 
		{
			A51_Image.visible = false;
			A52_Image.visible = true;
			A53_Image.visible = true;
			
			A51_Image_Press.visible = true;
			A52_Image_Press.visible = false;
			A53_Image_Press.visible = false;
			
			adult[4] = 50;
			check3A();
		}
		
		private function pressedA52(event:MouseEvent):void 
		{
			A51_Image.visible = true;
			A52_Image.visible = false;
			A53_Image.visible = true;
			
			A51_Image_Press.visible = false;
			A52_Image_Press.visible = true;
			A53_Image_Press.visible = false;
			
			adult[4] = 30;
			check3A();
		}
		
		private function pressedA53(event:MouseEvent):void 
		{
			A51_Image.visible = true;
			A52_Image.visible = true;
			A53_Image.visible = false;
			
			A51_Image_Press.visible = false;
			A52_Image_Press.visible = false;
			A53_Image_Press.visible = true;
			
			adult[4] = 20;
			check3A();
		}
		
		///RADIO BUTTONS ARRAY HANDELING (12 elements)
		
		private function clickedA8_01(event:MouseEvent):void 
		{
			A8_1_Image.visible = false;
			A8_2_Image.visible = true;
			A8_3_Image.visible = true;
			A8_4_Image.visible = true;
			
			A8_1_Image_Press.visible = true;
			A8_2_Image_Press.visible = false;
			A8_3_Image_Press.visible = false;
			A8_4_Image_Press.visible = false;
			
			travels[0] = 20;
			check5A();
		}
		
		private function clickedA8_02(event:MouseEvent):void 
		{
			A8_1_Image.visible = true;
			A8_2_Image.visible = false;
			A8_3_Image.visible = true;
			A8_4_Image.visible = true;
			
			A8_1_Image_Press.visible = false;
			A8_2_Image_Press.visible = true;
			A8_3_Image_Press.visible = false;
			A8_4_Image_Press.visible = false;
			
			travels[0] = 40;
			check5A();
		}
		
		private function clickedA8_03(event:MouseEvent):void 
		{
			A8_1_Image.visible = true;
			A8_2_Image.visible = true;
			A8_3_Image.visible = false;
			A8_4_Image.visible = true;
			
			A8_1_Image_Press.visible = false;
			A8_2_Image_Press.visible = false;
			A8_3_Image_Press.visible = true;
			A8_4_Image_Press.visible = false;
			
			travels[0] = 60;
			check5A();
		}
		
		private function clickedA8_04(event:MouseEvent):void 
		{
			A8_1_Image.visible = true;
			A8_2_Image.visible = true;
			A8_3_Image.visible = true;
			A8_4_Image.visible = false;
			
			A8_1_Image_Press.visible = false;
			A8_2_Image_Press.visible = false;
			A8_3_Image_Press.visible = false;
			A8_4_Image_Press.visible = true;
			
			travels[0] = 80;
			check5A();
		}
		
		private function clickedA8_05(event:MouseEvent):void 
		{
			A8_5_Image.visible = false;
			A8_6_Image.visible = true;
			A8_7_Image.visible = true;
			A8_8_Image.visible = true;
			
			A8_5_Image_Press.visible = true;
			A8_6_Image_Press.visible = false;
			A8_7_Image_Press.visible = false;
			A8_8_Image_Press.visible = false;
			
			travels[1] = 40;
			check5A();
		}
		
		private function clickedA8_06(event:MouseEvent):void 
		{
			A8_5_Image.visible = true;
			A8_6_Image.visible = false;
			A8_7_Image.visible = true;
			A8_8_Image.visible = true;
			
			A8_5_Image_Press.visible = false;
			A8_6_Image_Press.visible = true;
			A8_7_Image_Press.visible = false;
			A8_8_Image_Press.visible = false;
			
			travels[1] = 80;
			check5A();
		}
		
		private function clickedA8_07(event:MouseEvent):void 
		{
			A8_5_Image.visible = true;
			A8_6_Image.visible = true;
			A8_7_Image.visible = false;
			A8_8_Image.visible = true;
			
			A8_5_Image_Press.visible = false;
			A8_6_Image_Press.visible = false;
			A8_7_Image_Press.visible = true;
			A8_8_Image_Press.visible = false;
			
			travels[1] = 120;
			check5A();
		}
		
		private function clickedA8_08(event:MouseEvent):void 
		{
			A8_5_Image.visible = true;
			A8_6_Image.visible = true;
			A8_7_Image.visible = true;
			A8_8_Image.visible = false;
			
			A8_5_Image_Press.visible = false;
			A8_6_Image_Press.visible = false;
			A8_7_Image_Press.visible = false;
			A8_8_Image_Press.visible = true;
			
			travels[1] = 180;
			check5A();
		}
		
		private function clickedA8_09(event:MouseEvent):void 
		{
			A8_9_Image.visible = false;
			A8_10_Image.visible = true;
			A8_11_Image.visible = true;
			A8_12_Image.visible = true;
			
			A8_9_Image_Press.visible = true;
			A8_10_Image_Press.visible = false;
			A8_11_Image_Press.visible = false;
			A8_12_Image_Press.visible = false;
			
			travels[2] = 90;
			check5A();
		}
		
		private function clickedA8_10(event:MouseEvent):void 
		{
			A8_9_Image.visible = true;
			A8_10_Image.visible = false;
			A8_11_Image.visible = true;
			A8_12_Image.visible = true;
			
			A8_9_Image_Press.visible = false;
			A8_10_Image_Press.visible = true;
			A8_11_Image_Press.visible = false;
			A8_12_Image_Press.visible = false;
			
			travels[2] = 180;
			check5A();
		}
		
		private function clickedA8_11(event:MouseEvent):void 
		{
			A8_9_Image.visible = true;
			A8_10_Image.visible = true;
			A8_11_Image.visible = false;
			A8_12_Image.visible = true;
			
			A8_9_Image_Press.visible = false;
			A8_10_Image_Press.visible = false;
			A8_11_Image_Press.visible = true;
			A8_12_Image_Press.visible = false;
			
			travels[2] = 210;
			check5A();
		}
		
		private function clickedA8_12(event:MouseEvent):void 
		{
			A8_9_Image.visible = true;
			A8_10_Image.visible = true;
			A8_11_Image.visible = true;
			A8_12_Image.visible = false;
			
			A8_9_Image_Press.visible = false;
			A8_10_Image_Press.visible = false;
			A8_11_Image_Press.visible = false;
			A8_12_Image_Press.visible = true;
			
			travels[2] = 360;
			check5A();
		}
		
		///RADIO BUTTONS ARRAY HANDELING (28 elements)
		
		private function clickedAC_01(event:MouseEvent):void 
		{
			CA_01_Image.visible = false;
			CA_02_Image.visible = true;
			CA_03_Image.visible = true;
			CA_04_Image.visible = true;
			
			CA_01_Image_Press.visible = true;
			CA_02_Image_Press.visible = false;
			CA_03_Image_Press.visible = false;
			CA_04_Image_Press.visible = false;
			
			rides[0] = 3;
			check4A(); check4C();
		}
		
		private function clickedAC_02(event:MouseEvent):void 
		{
			CA_01_Image.visible = true;
			CA_02_Image.visible = false;
			CA_03_Image.visible = true;
			CA_04_Image.visible = true;
			
			CA_01_Image_Press.visible = false;
			CA_02_Image_Press.visible = true;
			CA_03_Image_Press.visible = false;
			CA_04_Image_Press.visible = false;
			
			rides[0] = 6;
			check4A(); check4C();
		}
		
		private function clickedAC_03(event:MouseEvent):void 
		{
			CA_01_Image.visible = true;
			CA_02_Image.visible = true;
			CA_03_Image.visible = false;
			CA_04_Image.visible = true;
			
			CA_01_Image_Press.visible = false;
			CA_02_Image_Press.visible = false;
			CA_03_Image_Press.visible = true;
			CA_04_Image_Press.visible = false;
			
			rides[0] = 9;
			check4A(); check4C();
		}
		
		private function clickedAC_04(event:MouseEvent):void 
		{
			CA_01_Image.visible = true;
			CA_02_Image.visible = true;
			CA_03_Image.visible = true;
			CA_04_Image.visible = false;
			
			CA_01_Image_Press.visible = false;
			CA_02_Image_Press.visible = false;
			CA_03_Image_Press.visible = false;
			CA_04_Image_Press.visible = true;
			
			rides[0] = 12;
			check4A(); check4C();
		}
		
		private function clickedAC_05(event:MouseEvent):void 
		{
			CA_05_Image.visible = false;
			CA_06_Image.visible = true;
			CA_07_Image.visible = true;
			CA_08_Image.visible = true;
			
			CA_05_Image_Press.visible = true;
			CA_06_Image_Press.visible = false;
			CA_07_Image_Press.visible = false;
			CA_08_Image_Press.visible = false;
			
			rides[1] = 2;
			check4A(); check4C();
		}
		
		private function clickedAC_06(event:MouseEvent):void 
		{
			CA_05_Image.visible = true;
			CA_06_Image.visible = false;
			CA_07_Image.visible = true;
			CA_08_Image.visible = true;
			
			CA_05_Image_Press.visible = false;
			CA_06_Image_Press.visible = true;
			CA_07_Image_Press.visible = false;
			CA_08_Image_Press.visible = false;
			
			rides[1] = 4;
			check4A(); check4C();
		}
		
		private function clickedAC_07(event:MouseEvent):void 
		{
			CA_05_Image.visible = true;
			CA_06_Image.visible = true;
			CA_07_Image.visible = false;
			CA_08_Image.visible = true;
			
			CA_05_Image_Press.visible = false;
			CA_06_Image_Press.visible = false;
			CA_07_Image_Press.visible = true;
			CA_08_Image_Press.visible = false;
			
			rides[1] = 6;
			check4A(); check4C();
		}
		
		private function clickedAC_08(event:MouseEvent):void 
		{
			CA_05_Image.visible = true;
			CA_06_Image.visible = true;
			CA_07_Image.visible = true;
			CA_08_Image.visible = false;
			
			CA_05_Image_Press.visible = false;
			CA_06_Image_Press.visible = false;
			CA_07_Image_Press.visible = false;
			CA_08_Image_Press.visible = true;
			
			rides[1] = 8;
			check4A(); check4C();
		}
		
		private function clickedAC_09(event:MouseEvent):void 
		{
			CA_09_Image.visible = false;
			CA_10_Image.visible = true;
			CA_11_Image.visible = true;
			CA_12_Image.visible = true;
			
			CA_09_Image_Press.visible = true;
			CA_10_Image_Press.visible = false;
			CA_11_Image_Press.visible = false;
			CA_12_Image_Press.visible = false;
			
			rides[2] = 3;
			check4A(); check4C();
		}
		
		private function clickedAC_10(event:MouseEvent):void 
		{
			CA_09_Image.visible = true;
			CA_10_Image.visible = false;
			CA_11_Image.visible = true;
			CA_12_Image.visible = true;
			
			CA_09_Image_Press.visible = false;
			CA_10_Image_Press.visible = true;
			CA_11_Image_Press.visible = false;
			CA_12_Image_Press.visible = false;
			
			rides[2] = 6;
			check4A(); check4C();
		}
		
		private function clickedAC_11(event:MouseEvent):void 
		{
			CA_09_Image.visible = true;
			CA_10_Image.visible = true;
			CA_11_Image.visible = false;
			CA_12_Image.visible = true;
			
			CA_09_Image_Press.visible = false;
			CA_10_Image_Press.visible = false;
			CA_11_Image_Press.visible = true;
			CA_12_Image_Press.visible = false;
			
			rides[2] = 9;
			check4A(); check4C();
		}
		
		private function clickedAC_12(event:MouseEvent):void 
		{
			CA_09_Image.visible = true;
			CA_10_Image.visible = true;
			CA_11_Image.visible = true;
			CA_12_Image.visible = false;
			
			CA_09_Image_Press.visible = false;
			CA_10_Image_Press.visible = false;
			CA_11_Image_Press.visible = false;
			CA_12_Image_Press.visible = true;
			
			rides[2] = 12;
			check4A(); check4C();
		}
		
		private function clickedAC_13(event:MouseEvent):void 
		{
			CA_13_Image.visible = false;
			CA_14_Image.visible = true;
			CA_15_Image.visible = true;
			CA_16_Image.visible = true;
			
			CA_13_Image_Press.visible = true;
			CA_14_Image_Press.visible = false;
			CA_15_Image_Press.visible = false;
			CA_16_Image_Press.visible = false;
			
			rides[3] = 9;
			check4A(); check4C();
		}
		
		private function clickedAC_14(event:MouseEvent):void 
		{
			CA_13_Image.visible = true;
			CA_14_Image.visible = false;
			CA_15_Image.visible = true;
			CA_16_Image.visible = true;
			
			CA_13_Image_Press.visible = false;
			CA_14_Image_Press.visible = true;
			CA_15_Image_Press.visible = false;
			CA_16_Image_Press.visible = false;
			
			rides[3] = 18;
			check4A(); check4C();
		}
		
		private function clickedAC_15(event:MouseEvent):void 
		{
			CA_13_Image.visible = true;
			CA_14_Image.visible = true;
			CA_15_Image.visible = false;
			CA_16_Image.visible = true;
			
			CA_13_Image_Press.visible = false;
			CA_14_Image_Press.visible = false;
			CA_15_Image_Press.visible = true;
			CA_16_Image_Press.visible = false;
			
			rides[3] = 27;
			check4A(); check4C();
		}
		
		private function clickedAC_16(event:MouseEvent):void 
		{
			CA_13_Image.visible = true;
			CA_14_Image.visible = true;
			CA_15_Image.visible = true;
			CA_16_Image.visible = false;
			
			CA_13_Image_Press.visible = false;
			CA_14_Image_Press.visible = false;
			CA_15_Image_Press.visible = false;
			CA_16_Image_Press.visible = true;
			
			rides[3] = 36;
			check4A(); check4C();
		}
		
		private function clickedAC_17(event:MouseEvent):void 
		{
			CA_17_Image.visible = false;
			CA_18_Image.visible = true;
			CA_19_Image.visible = true;
			CA_20_Image.visible = true;
			
			CA_17_Image_Press.visible = true;
			CA_18_Image_Press.visible = false;
			CA_19_Image_Press.visible = false;
			CA_20_Image_Press.visible = false;
			
			rides[4] = 4;
			check4A(); check4C();
		}
		
		private function clickedAC_18(event:MouseEvent):void 
		{
			CA_17_Image.visible = true;
			CA_18_Image.visible = false;
			CA_19_Image.visible = true;
			CA_20_Image.visible = true;
			
			CA_17_Image_Press.visible = false;
			CA_18_Image_Press.visible = true;
			CA_19_Image_Press.visible = false;
			CA_20_Image_Press.visible = false;
			
			rides[4] = 8;
			check4A(); check4C();
		}
		
		private function clickedAC_19(event:MouseEvent):void 
		{
			CA_17_Image.visible = true;
			CA_18_Image.visible = true;
			CA_19_Image.visible = false;
			CA_20_Image.visible = true;
			
			CA_17_Image_Press.visible = false;
			CA_18_Image_Press.visible = false;
			CA_19_Image_Press.visible = true;
			CA_20_Image_Press.visible = false;
			
			rides[4] = 12;
			check4A(); check4C();
		}
		
		private function clickedAC_20(event:MouseEvent):void 
		{
			CA_17_Image.visible = true;
			CA_18_Image.visible = true;
			CA_19_Image.visible = true;
			CA_20_Image.visible = false;
			
			CA_17_Image_Press.visible = false;
			CA_18_Image_Press.visible = false;
			CA_19_Image_Press.visible = false;
			CA_20_Image_Press.visible = true;
			
			rides[4] = 16;
			check4A(); check4C();
		}
		
		private function clickedAC_21(event:MouseEvent):void 
		{
			CA_21_Image.visible = false;
			CA_22_Image.visible = true;
			CA_23_Image.visible = true;
			CA_24_Image.visible = true;
			
			CA_21_Image_Press.visible = true;
			CA_22_Image_Press.visible = false;
			CA_23_Image_Press.visible = false;
			CA_24_Image_Press.visible = false;
			
			bike = true;
			rides[5] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_22(event:MouseEvent):void 
		{
			CA_21_Image.visible = true;
			CA_22_Image.visible = false;
			CA_23_Image.visible = true;
			CA_24_Image.visible = true;
			
			CA_21_Image_Press.visible = false;
			CA_22_Image_Press.visible = true;
			CA_23_Image_Press.visible = false;
			CA_24_Image_Press.visible = false;
			
			bike = true;
			rides[5] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_23(event:MouseEvent):void 
		{
			CA_21_Image.visible = true;
			CA_22_Image.visible = true;
			CA_23_Image.visible = false;
			CA_24_Image.visible = true;
			
			CA_21_Image_Press.visible = false;
			CA_22_Image_Press.visible = false;
			CA_23_Image_Press.visible = true;
			CA_24_Image_Press.visible = false;
			
			bike = true;
			rides[5] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_24(event:MouseEvent):void 
		{
			CA_21_Image.visible = true;
			CA_22_Image.visible = true;
			CA_23_Image.visible = true;
			CA_24_Image.visible = false;
			
			CA_21_Image_Press.visible = false;
			CA_22_Image_Press.visible = false;
			CA_23_Image_Press.visible = false;
			CA_24_Image_Press.visible = true;
			
			bike = true;
			rides[5] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_25(event:MouseEvent):void 
		{
			CA_25_Image.visible = false;
			CA_26_Image.visible = true;
			CA_27_Image.visible = true;
			CA_28_Image.visible = true;
			
			CA_25_Image_Press.visible = true;
			CA_26_Image_Press.visible = false;
			CA_27_Image_Press.visible = false;
			CA_28_Image_Press.visible = false;
			
			feet = true;
			rides[6] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_26(event:MouseEvent):void 
		{
			CA_25_Image.visible = true;
			CA_26_Image.visible = false;
			CA_27_Image.visible = true;
			CA_28_Image.visible = true;
			
			CA_25_Image_Press.visible = false;
			CA_26_Image_Press.visible = true;
			CA_27_Image_Press.visible = false;
			CA_28_Image_Press.visible = false;
			
			feet = true;
			rides[6] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_27(event:MouseEvent):void 
		{
			CA_25_Image.visible = true;
			CA_26_Image.visible = true;
			CA_27_Image.visible = false;
			CA_28_Image.visible = true;
			
			CA_25_Image_Press.visible = false;
			CA_26_Image_Press.visible = false;
			CA_27_Image_Press.visible = true;
			CA_28_Image_Press.visible = false;
			
			feet = true;
			rides[6] = 0;
			check4A(); check4C();
		}
		
		private function clickedAC_28(event:MouseEvent):void 
		{
			CA_25_Image.visible = true;
			CA_26_Image.visible = true;
			CA_27_Image.visible = true;
			CA_28_Image.visible = false;
			
			CA_25_Image_Press.visible = false;
			CA_26_Image_Press.visible = false;
			CA_27_Image_Press.visible = false;
			CA_28_Image_Press.visible = true;
			
			feet = true;
			rides[6] = 0;
			check4A(); check4C();
		}
		
		///---------------------------
		
		private function getChild1Values():void 
		{
			child[0] = 0;
			if(C11_Image_Press.visible == true)
			{
				child[0] = child[0] + 35;
			}
			if(C12_Image_Press.visible == true)
			{
				child[0] = child[0] + 5;
			}
			if(C13_Image_Press.visible == true)
			{
				child[0] = child[0] + 7;
			}
			if(C14_Image_Press.visible == true)
			{
				child[0] = child[0] + 25;
			}
		}
		
		private function getChild5Values():void 
		{
			child[4] = 0;
			if(C51_Image_Press.visible == true)
			{
				child[4] = child[4] - 25;
			}
			if(C52_Image_Press.visible == true)
			{
				child[4] = child[4] - 15;
			}
			if(C53_Image_Press.visible == true)
			{
				child[4] = child[4] - 20;
			}
			if(C54_Image_Press.visible == true)
			{
				child[4] = child[4] - 30;
			}
			if(C55_Image_Press.visible == true)
			{
				child[4] = child[4] - 20;
			}
			if(C56_Image_Press.visible == true)
			{
				child[4] = child[4] - 20;
			}
		}
		
		private function getAdult6Values():void 
		{
			adult[5] = 0;
			if(A61_Image_Press.visible == true)
			{
				adult[5] = adult[5] - 25;
			}
			if(A62_Image_Press.visible == true)
			{
				adult[5] = adult[5] - 15;
			}
			if(A63_Image_Press.visible == true)
			{
				adult[5] = adult[5] - 20;
			}
			if(A64_Image_Press.visible == true)
			{
				adult[5] = adult[5] - 30;
			}
			if(A65_Image_Press.visible == true)
			{
				adult[5] = adult[5] - 20;
			}
		}
		
		///---------------------------
		
		///CHECKBOXES HANDELING
		
		private function clickedC11(event:MouseEvent):void 
		{
			if(C11_Image.visible == true)
			{
				C11_Image_Press.visible = true;
				C11_Image.visible = false;
			}
			else
			{
				C11_Image_Press.visible = false;
				C11_Image.visible = true;
			}
		}
		
		private function clickedC12(event:MouseEvent):void 
		{
			if(C12_Image.visible == true)
			{
				C12_Image_Press.visible = true;
				C12_Image.visible = false;
			}
			else
			{
				C12_Image_Press.visible = false;
				C12_Image.visible = true;
			}
		}
		
		private function clickedC13(event:MouseEvent):void 
		{
			if(C13_Image.visible == true)
			{
				C13_Image_Press.visible = true;
				C13_Image.visible = false;
			}
			else
			{
				C13_Image_Press.visible = false;
				C13_Image.visible = true;
			}
		}
		
		private function clickedC14(event:MouseEvent):void 
		{
			if(C14_Image.visible == true)
			{
				C14_Image_Press.visible = true;
				C14_Image.visible = false;
			}
			else
			{
				C14_Image_Press.visible = false;
				C14_Image.visible = true;
			}
		}
		
		private function clickedC51(event:MouseEvent):void 
		{
			if(C51_Image.visible == true)
			{
				C51_Image_Press.visible = true;
				C51_Image.visible = false;
			}
			else
			{
				C51_Image_Press.visible = false;
				C51_Image.visible = true;
			}
		}
		
		private function clickedC52(event:MouseEvent):void 
		{
			if(C52_Image.visible == true)
			{
				C52_Image_Press.visible = true;
				C52_Image.visible = false;
			}
			else
			{
				C52_Image_Press.visible = false;
				C52_Image.visible = true;
			}
		}
		
		private function clickedC53(event:MouseEvent):void 
		{
			if(C53_Image.visible == true)
			{
				C53_Image_Press.visible = true;
				C53_Image.visible = false;
			}
			else
			{
				C53_Image_Press.visible = false;
				C53_Image.visible = true;
			}
		}
		
		private function clickedC54(event:MouseEvent):void 
		{
			if(C54_Image.visible == true)
			{
				C54_Image_Press.visible = true;
				C54_Image.visible = false
			}
			else
			{
				C54_Image_Press.visible = false;
				C54_Image.visible = true;
			}
		}
		
		private function clickedC55(event:MouseEvent):void 
		{
			if(C55_Image.visible == true)
			{
				C55_Image_Press.visible = true;
				C55_Image.visible = false;
			}
			else
			{
				C55_Image_Press.visible = false;
				C55_Image.visible = true;
			}
		}
		
		private function clickedC56(event:MouseEvent):void 
		{
			if(C56_Image.visible == true)
			{
				C56_Image_Press.visible = true;
				C56_Image.visible = false;
			}
			else
			{
				C56_Image_Press.visible = false;
				C56_Image.visible = true;
			}
		}
		
		private function clickA61(event:MouseEvent):void 
		{
			if(A61_Image.visible == true)
			{
				A61_Image_Press.visible = true;
				A61_Image.visible = false;
			}
			else
			{
				A61_Image_Press.visible = false;
				A61_Image.visible = true;
			}
		}
		
		private function clickA62(event:MouseEvent):void 
		{
			if(A62_Image.visible == true)
			{
				A62_Image_Press.visible = true;
				A62_Image.visible = false;
			}
			else
			{
				A62_Image_Press.visible = false;
				A62_Image.visible = true;
			}
		}
		
		private function clickA63(event:MouseEvent):void 
		{
			if(A63_Image.visible == true)
			{
				A63_Image_Press.visible = true;
				A63_Image.visible = false;
			}
			else
			{
				A63_Image_Press.visible = false;
				A63_Image.visible = true;
			}
		}
		
		private function clickA64(event:MouseEvent):void 
		{
			if(A64_Image.visible == true)
			{
				A64_Image_Press.visible = true;
				A64_Image.visible = false;
			}
			else
			{
				A64_Image_Press.visible = false;
				A64_Image.visible = true;
			}
		}
		
		private function clickA65(event:MouseEvent):void 
		{
			if(A65_Image.visible == true)
			{
				A65_Image_Press.visible = true;
				A65_Image.visible = false;
			}
			else
			{
				A65_Image_Press.visible = false;
				A65_Image.visible = true;
			}
		}
		
		// --- AUX methods ---
		
		public function hideAllMedia():void
		{
			backLANGUAGE.visible = false;
			backAGE.visible = false;
			backAGE2.visible = false;
			
			backADULT1ES.visible = false;
			backADULT2ES.visible = false;
			backADULT3ES.visible = false;
			backADULT4ES.visible = false;
			backADULT5ES.visible = false;
			
			backADULT1VC.visible = false;
			backADULT2VC.visible = false;
			backADULT3VC.visible = false;
			backADULT4VC.visible = false;
			backADULT5VC.visible = false;
			
			backCHILD1ES.visible = false;
			backCHILD2ES.visible = false;
			backCHILD3ES.visible = false;
			backCHILD4ES.visible = false;
			
			backCHILD1VC.visible = false;
			backCHILD2VC.visible = false;
			backCHILD3VC.visible = false;
			backCHILD4VC.visible = false;
			
			backRESULT1ES.visible = false;
			backRESULT2ES.visible = false;
			backRESULT3ES.visible = false;
			
			backRESULT1VC.visible = false;
			backRESULT2VC.visible = false;
			backRESULT3VC.visible = false;
			
			tub_ES.visible = false;
			tub_VC.visible = false;
			shower_ES.visible = false;
			shower_VC.visible = false;
			
			SP_Image.visible = false;
			SP_Image_Press.visible = false;
			VC_Image.visible = false;
			VC_Image_Press.visible = false;
			skip_Image.visible = false;
			skip_Image_Press.visible = false;
			skip_Image_Off.visible = false;
			Child_Image.visible = false;
			Child_Image_Press.visible = false;
			Adult_Image.visible = false;
			Adult_Image_Press.visible = false;
			Reset_Image.visible = false;
			Reset_Image_Press.visible = false;
			
			C11_Image.visible = false;
			C11_Image_Press.visible = false;
			C12_Image.visible = false;
			C12_Image_Press.visible = false;
			C13_Image.visible = false;
			C13_Image_Press.visible = false;
			C14_Image.visible = false;
			C14_Image_Press.visible = false;
			C21_Image.visible = false;
			C21_Image_Press.visible = false;
			C22_Image.visible = false;
			C22_Image_Press.visible = false;
			C23_Image.visible = false;
			C23_Image_Press.visible = false;
			C31_Image.visible = false;
			C31_Image_Press.visible = false;
			C32_Image.visible = false;
			C32_Image_Press.visible = false;
			C41_Image.visible = false;
			C41_Image_Press.visible = false;
			C42_Image.visible = false;
			C42_Image_Press.visible = false;
			C43_Image.visible = false;
			C43_Image_Press.visible = false;
			C51_Image.visible = false;
			C51_Image_Press.visible = false;
			C52_Image.visible = false;
			C52_Image_Press.visible = false;
			C53_Image.visible = false;
			C53_Image_Press.visible = false;
			C54_Image.visible = false;
			C54_Image_Press.visible = false;
			C55_Image.visible = false;
			C55_Image_Press.visible = false;
			C56_Image.visible = false;
			C56_Image_Press.visible = false;
			CA_01_Image.visible = false;
			CA_01_Image_Press.visible = false;
			CA_02_Image.visible = false;
			CA_02_Image_Press.visible = false;
			CA_03_Image.visible = false;
			CA_03_Image_Press.visible = false;
			CA_04_Image.visible = false;
			CA_04_Image_Press.visible = false;
			CA_05_Image.visible = false;
			CA_05_Image_Press.visible = false;
			CA_06_Image.visible = false;
			CA_06_Image_Press.visible = false;
			CA_07_Image.visible = false;
			CA_07_Image_Press.visible = false;
			CA_08_Image.visible = false;
			CA_08_Image_Press.visible = false;
			CA_09_Image.visible = false;
			CA_09_Image_Press.visible = false;
			CA_10_Image.visible = false;
			CA_10_Image_Press.visible = false;
			CA_11_Image.visible = false;
			CA_11_Image_Press.visible = false;
			CA_12_Image.visible = false;
			CA_12_Image_Press.visible = false;
			CA_13_Image.visible = false;
			CA_13_Image_Press.visible = false;
			CA_14_Image.visible = false;
			CA_14_Image_Press.visible = false;
			CA_15_Image.visible = false;
			CA_15_Image_Press.visible = false;
			CA_16_Image.visible = false;
			CA_16_Image_Press.visible = false;
			CA_17_Image.visible = false;
			CA_17_Image_Press.visible = false;
			CA_18_Image.visible = false;
			CA_18_Image_Press.visible = false;
			CA_19_Image.visible = false;
			CA_19_Image_Press.visible = false;
			CA_20_Image.visible = false;
			CA_20_Image_Press.visible = false;
			CA_21_Image.visible = false;
			CA_21_Image_Press.visible = false;
			CA_22_Image.visible = false;
			CA_22_Image_Press.visible = false;
			CA_23_Image.visible = false;
			CA_23_Image_Press.visible = false;
			CA_24_Image.visible = false;
			CA_24_Image_Press.visible = false;
			CA_25_Image.visible = false;
			CA_25_Image_Press.visible = false;
			CA_26_Image.visible = false;
			CA_26_Image_Press.visible = false;
			CA_27_Image.visible = false;
			CA_27_Image_Press.visible = false;
			CA_28_Image.visible = false;
			CA_28_Image_Press.visible = false;
			A11_Image.visible = false;
			A11_Image_Press.visible = false;
			A12_Image.visible = false;
			A12_Image_Press.visible = false;
			A13_Image.visible = false;
			A13_Image_Press.visible = false;
			A21_Image.visible = false;
			A21_Image_Press.visible = false;
			A22_Image.visible = false;
			A22_Image_Press.visible = false;
			A23_Image.visible = false;
			A23_Image_Press.visible = false;
			A24_Image.visible = false;
			A24_Image_Press.visible = false;
			A31_Image.visible = false;
			A31_Image_Press.visible = false;
			A32_Image.visible = false;
			A32_Image_Press.visible = false;
			A41_Image.visible = false;
			A41_Image_Press.visible = false;
			A42_Image.visible = false;
			A42_Image_Press.visible = false;
			A43_Image.visible = false;
			A43_Image_Press.visible = false;
			A44_Image.visible = false;
			A44_Image_Press.visible = false;
			A51_Image.visible = false;
			A51_Image_Press.visible = false;
			A52_Image.visible = false;
			A52_Image_Press.visible = false;
			A53_Image.visible = false;
			A53_Image_Press.visible = false;
			A61_Image.visible = false;
			A61_Image_Press.visible = false;
			A62_Image.visible = false;
			A62_Image_Press.visible = false;
			A63_Image.visible = false;
			A63_Image_Press.visible = false;
			A64_Image.visible = false;
			A64_Image_Press.visible = false;
			A65_Image.visible = false;
			A65_Image_Press.visible = false;
			
			A8_1_Image.visible = false;
			A8_1_Image_Press.visible = false;
			A8_2_Image.visible = false;
			A8_2_Image_Press.visible = false;
			A8_3_Image.visible = false;
			A8_3_Image_Press.visible = false;
			A8_4_Image.visible = false;
			A8_4_Image_Press.visible = false;
			A8_5_Image.visible = false;
			A8_5_Image_Press.visible = false;
			A8_6_Image.visible = false;
			A8_6_Image_Press.visible = false;
			A8_7_Image.visible = false;
			A8_7_Image_Press.visible = false;
			A8_8_Image.visible = false;
			A8_8_Image_Press.visible = false;
			A8_9_Image.visible = false;
			A8_9_Image_Press.visible = false;
			A8_10_Image.visible = false;
			A8_10_Image_Press.visible = false;
			A8_11_Image.visible = false;
			A8_11_Image_Press.visible = false;
			A8_12_Image.visible = false;
			A8_12_Image_Press.visible = false;
			
			loaderVideo1.visible = false;
			player.visible = false;
			player2.visible = false;
			
			resultPolution.visible = false;
		}
		
		public function removeMediaListeners():void
		{			
			SP_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedEs);
			SP_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedEs);
			
			VC_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedVc);
			VC_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedVc);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipVideo);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipVideo);
			
			Child_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedChild);
			Child_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedChild);
			
			Adult_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedAdult);
			Adult_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedAdult);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA1);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipA1);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA2);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipA2);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA3);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipA3);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA4);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipA4);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipA5);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipA5);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC1);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipC1);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC2);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipC2);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC3);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipC3);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkipC4);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkipC4);
			
			A11_Image.removeEventListener(MouseEvent.CLICK, pressedA11);
			A11_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA11);
			A12_Image.removeEventListener(MouseEvent.CLICK, pressedA12);
			A12_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA12);
			A13_Image.removeEventListener(MouseEvent.CLICK, pressedA13);
			A13_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA13);
			
			A21_Image.removeEventListener(MouseEvent.CLICK, pressedA21);
			A21_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA21);
			A22_Image.removeEventListener(MouseEvent.CLICK, pressedA22);
			A22_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA22);
			A23_Image.removeEventListener(MouseEvent.CLICK, pressedA23);
			A23_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA23);
			A24_Image.removeEventListener(MouseEvent.CLICK, pressedA24);
			A24_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA24);
			
			A31_Image.removeEventListener(MouseEvent.CLICK, pressedA31);
			A31_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA31);
			A32_Image.removeEventListener(MouseEvent.CLICK, pressedA32);
			A32_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA32);
			
			A41_Image.removeEventListener(MouseEvent.CLICK, pressedA41);
			A41_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA41);
			A42_Image.removeEventListener(MouseEvent.CLICK, pressedA42);
			A42_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA42);
			A43_Image.removeEventListener(MouseEvent.CLICK, pressedA43);
			A43_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA43);
			A44_Image.removeEventListener(MouseEvent.CLICK, pressedA44);
			A44_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA44);
			
			A51_Image.removeEventListener(MouseEvent.CLICK, pressedA51);
			A51_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA51);
			A52_Image.removeEventListener(MouseEvent.CLICK, pressedA52);
			A52_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA52);
			A53_Image.removeEventListener(MouseEvent.CLICK, pressedA53);
			A53_Image_Press.removeEventListener(MouseEvent.CLICK, pressedA53);
			
			A61_Image.removeEventListener(MouseEvent.CLICK, clickA61);
			A61_Image_Press.removeEventListener(MouseEvent.CLICK, clickA61);
			A62_Image.removeEventListener(MouseEvent.CLICK, clickA62);
			A62_Image_Press.removeEventListener(MouseEvent.CLICK, clickA62);
			A63_Image.removeEventListener(MouseEvent.CLICK, clickA63);
			A63_Image_Press.removeEventListener(MouseEvent.CLICK, clickA63);
			A64_Image.removeEventListener(MouseEvent.CLICK, clickA64);
			A64_Image_Press.removeEventListener(MouseEvent.CLICK,clickA64);
			A65_Image.removeEventListener(MouseEvent.CLICK, clickA65);
			A65_Image_Press.removeEventListener(MouseEvent.CLICK, clickA65);
			
			A8_1_Image.removeEventListener(MouseEvent.CLICK, clickedA8_01);
			A8_1_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_01);
			A8_2_Image.removeEventListener(MouseEvent.CLICK, clickedA8_02);
			A8_2_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_02);
			A8_3_Image.removeEventListener(MouseEvent.CLICK, clickedA8_03);
			A8_3_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_03);
			A8_4_Image.removeEventListener(MouseEvent.CLICK, clickedA8_04);
			A8_4_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_04);
			A8_5_Image.removeEventListener(MouseEvent.CLICK, clickedA8_05);
			A8_5_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_05);
			A8_6_Image.removeEventListener(MouseEvent.CLICK, clickedA8_06);
			A8_6_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_06)
			A8_7_Image.removeEventListener(MouseEvent.CLICK, clickedA8_07);
			A8_7_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_07);
			A8_8_Image.removeEventListener(MouseEvent.CLICK, clickedA8_08);
			A8_8_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_08);
			A8_9_Image.removeEventListener(MouseEvent.CLICK, clickedA8_09);
			A8_9_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_09);
			A8_10_Image.removeEventListener(MouseEvent.CLICK, clickedA8_10);
			A8_10_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_10);
			A8_11_Image.removeEventListener(MouseEvent.CLICK, clickedA8_11);
			A8_11_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_11);
			A8_12_Image.removeEventListener(MouseEvent.CLICK, clickedA8_12);
			A8_12_Image_Press.removeEventListener(MouseEvent.CLICK, clickedA8_12)
			
			C11_Image.removeEventListener(MouseEvent.CLICK, clickedC11);
			C12_Image.removeEventListener(MouseEvent.CLICK, clickedC12);
			C13_Image.removeEventListener(MouseEvent.CLICK, clickedC13);
			C14_Image.removeEventListener(MouseEvent.CLICK, clickedC14);
			C11_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC11);
			C12_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC12);
			C13_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC13);
			C14_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC14);
			
			C21_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC21);
			C21_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC21);
			C22_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC22);
			C22_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC22);
			C23_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC23);
			C23_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC23);
			
			C31_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC31);
			C31_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC31);
			C32_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC32);
			C32_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC32);
			
			C41_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC41);
			C41_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC41);
			C42_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC42);
			C42_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC42);
			C43_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedC43);
			C43_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, pressedC43);
			
			C51_Image.removeEventListener(MouseEvent.CLICK, clickedC51);
			C52_Image.removeEventListener(MouseEvent.CLICK, clickedC52);
			C53_Image.removeEventListener(MouseEvent.CLICK, clickedC53);
			C54_Image.removeEventListener(MouseEvent.CLICK, clickedC54);
			C55_Image.removeEventListener(MouseEvent.CLICK, clickedC55);
			C56_Image.removeEventListener(MouseEvent.CLICK, clickedC56);
			C51_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC51);
			C52_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC52);
			C53_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC53);
			C54_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC54);
			C55_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC55);
			C56_Image_Press.removeEventListener(MouseEvent.CLICK, clickedC56);
			
			CA_01_Image.removeEventListener(MouseEvent.CLICK, clickedAC_01);
			CA_01_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_01);
			CA_02_Image.removeEventListener(MouseEvent.CLICK, clickedAC_02);
			CA_02_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_02);
			CA_03_Image.removeEventListener(MouseEvent.CLICK, clickedAC_03);
			CA_03_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_03);
			CA_04_Image.removeEventListener(MouseEvent.CLICK, clickedAC_04);
			CA_04_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_04);
			CA_05_Image.removeEventListener(MouseEvent.CLICK, clickedAC_05);
			CA_05_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_05);
			CA_06_Image.removeEventListener(MouseEvent.CLICK, clickedAC_06);
			CA_06_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_06);
			CA_07_Image.removeEventListener(MouseEvent.CLICK, clickedAC_07);
			CA_07_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_07);
			CA_08_Image.removeEventListener(MouseEvent.CLICK, clickedAC_08);
			CA_08_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_08);
			CA_09_Image.removeEventListener(MouseEvent.CLICK, clickedAC_09);
			CA_09_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_09);
			CA_10_Image.removeEventListener(MouseEvent.CLICK, clickedAC_10);
			CA_10_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_10);
			CA_11_Image.removeEventListener(MouseEvent.CLICK, clickedAC_11);
			CA_11_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_11);
			CA_12_Image.removeEventListener(MouseEvent.CLICK, clickedAC_12);
			CA_12_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_12);
			CA_13_Image.removeEventListener(MouseEvent.CLICK, clickedAC_13);
			CA_13_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_13);
			CA_14_Image.removeEventListener(MouseEvent.CLICK, clickedAC_14);
			CA_14_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_14);
			CA_15_Image.removeEventListener(MouseEvent.CLICK, clickedAC_15);
			CA_15_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_15);
			CA_16_Image.removeEventListener(MouseEvent.CLICK, clickedAC_16);
			CA_16_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_16);
			CA_17_Image.removeEventListener(MouseEvent.CLICK, clickedAC_17);
			CA_17_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_17);
			CA_18_Image.removeEventListener(MouseEvent.CLICK, clickedAC_18);
			CA_18_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_18);
			CA_19_Image.removeEventListener(MouseEvent.CLICK, clickedAC_19);
			CA_19_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_19);
			CA_20_Image.removeEventListener(MouseEvent.CLICK, clickedAC_20);
			CA_20_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_20);
			CA_21_Image.removeEventListener(MouseEvent.CLICK, clickedAC_20);
			CA_21_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_21);
			CA_22_Image.removeEventListener(MouseEvent.CLICK, clickedAC_21);
			CA_22_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_22);
			CA_23_Image.removeEventListener(MouseEvent.CLICK, clickedAC_23);
			CA_23_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_23);
			CA_24_Image.removeEventListener(MouseEvent.CLICK, clickedAC_24);
			CA_24_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_24);
			CA_25_Image.removeEventListener(MouseEvent.CLICK, clickedAC_25);
			CA_25_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_25);
			CA_26_Image.removeEventListener(MouseEvent.CLICK, clickedAC_26);
			CA_26_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_26);
			CA_27_Image.removeEventListener(MouseEvent.CLICK, clickedAC_27);
			CA_27_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_27);
			CA_28_Image.removeEventListener(MouseEvent.CLICK, clickedAC_28);
			CA_28_Image_Press.removeEventListener(MouseEvent.CLICK, clickedAC_28);
		}
		
		//Load all the images reading its file paths
		private function loadSprites(ArrayEnlaces:Array):void
		{  
			for (var i:int = 0; i < ArrayEnlaces.length; i++) 
			{  
				var loader:Loader = new Loader() //<--create a loader each time 
				loader.load(new URLRequest(ArrayEnlaces[i])); 
				loader.contentLoaderInfo.addEventListener(Event.COMPLETE, onLoadImage); 
			}  
		}
		
		//Insert the loaded image (COMPLETE event target) inside an array of sprites
		private function onLoadImage(e:Event):void
		{ 
			var sprite:Sprite = new Sprite() 
			
			//we actually refer to "loader.contentLoaderInfo" by e.target 
			sprite.addChild(e.target.content); 
			var b:Bitmap = Bitmap(e.target.content as Bitmap);
			if (b!=null) b.smoothing=true;
			
			//We need to know the name because the images are loaded without any order
			var nameImg:String = e.target.url;
			
			sprite.name = getNamefromPath(nameImg);// app:/1_agua.jpg -> 1_agua
			ArraySprites.push(sprite);
			NumImages++;
			
			if(NumImages == pathArray.length)
			{
				if(ArraySprites != null)
				{
					ArraySprites.sortOn("name");
				}
				
				if(backLANGUAGE.numChildren > 0)
				{
					backLANGUAGE.removeChildAt(0);
				}
				backLANGUAGE.addChild(ArraySprites[0]);
				
				if(backAGE.numChildren > 0)
				{
					backAGE.removeChildAt(0);
				}
				backAGE.addChild(ArraySprites[1]);
				
				if(backAGE2.numChildren > 0)
				{
					backAGE2.removeChildAt(0);
				}
				backAGE2.addChild(ArraySprites[2]);
				
				if(backADULT1ES.numChildren > 0)
				{
					backADULT1ES.removeChildAt(0);
				}
				backADULT1ES.addChild(ArraySprites[3]);
				
				if(backADULT2ES.numChildren > 0)
				{
					backADULT2ES.removeChildAt(0);
				}
				backADULT2ES.addChild(ArraySprites[4]);
				
				if(backADULT3ES.numChildren > 0)
				{
					backADULT3ES.removeChildAt(0);
				}
				backADULT3ES.addChild(ArraySprites[5]);
				
				if(backADULT4ES.numChildren > 0)
				{
					backADULT4ES.removeChildAt(0);
				}
				backADULT4ES.addChild(ArraySprites[6]);
				
				if(backADULT5ES.numChildren > 0)
				{
					backADULT5ES.removeChildAt(0);
				}
				backADULT5ES.addChild(ArraySprites[7]);
				
				if(backADULT1VC.numChildren > 0)
				{
					backADULT1VC.removeChildAt(0);
				}
				backADULT1VC.addChild(ArraySprites[8]);
				
				if(backADULT2VC.numChildren > 0)
				{
					backADULT2VC.removeChildAt(0);
				}
				backADULT2VC.addChild(ArraySprites[9]);
				
				if(backADULT3VC.numChildren > 0)
				{
					backADULT3VC.removeChildAt(0);
				}
				backADULT3VC.addChild(ArraySprites[10]);
				
				if(backADULT4VC.numChildren > 0)
				{
					backADULT4VC.removeChildAt(0);
				}
				backADULT4VC.addChild(ArraySprites[11]);
				
				if(backADULT5VC.numChildren > 0)
				{
					backADULT5VC.removeChildAt(0);
				}
				backADULT5VC.addChild(ArraySprites[12]);
				
				if(backCHILD1ES.numChildren > 0)
				{
					backCHILD1ES.removeChildAt(0);
				}
				backCHILD1ES.addChild(ArraySprites[13]);
				
				if(backCHILD2ES.numChildren > 0)
				{
					backCHILD2ES.removeChildAt(0);
				}
				backCHILD2ES.addChild(ArraySprites[14]);
				
				if(backCHILD3ES.numChildren > 0)
				{
					backCHILD3ES.removeChildAt(0);
				}
				backCHILD3ES.addChild(ArraySprites[15]);
				
				if(backCHILD4ES.numChildren > 0)
				{
					backCHILD4ES.removeChildAt(0);
				}
				backCHILD4ES.addChild(ArraySprites[16]);
				
				if(backCHILD1VC.numChildren > 0)
				{
					backCHILD1VC.removeChildAt(0);
				}
				backCHILD1VC.addChild(ArraySprites[17]);
				
				if(backCHILD2VC.numChildren > 0)
				{
					backCHILD2VC.removeChildAt(0);
				}
				backCHILD2VC.addChild(ArraySprites[18]);
				
				if(backCHILD3VC.numChildren > 0)
				{
					backCHILD3VC.removeChildAt(0);
				}
				backCHILD3VC.addChild(ArraySprites[19]);
				
				if(backCHILD4VC.numChildren > 0)
				{
					backCHILD4VC.removeChildAt(0);
				}
				backCHILD4VC.addChild(ArraySprites[20]);
				
				if(backRESULT1ES.numChildren > 0)
				{
					backRESULT1ES.removeChildAt(0);
				}
				backRESULT1ES.addChild(ArraySprites[21]);
				
				if(backRESULT2ES.numChildren > 0)
				{
					backRESULT2ES.removeChildAt(0);
				}
				backRESULT2ES.addChild(ArraySprites[22]);
				
				if(backRESULT3ES.numChildren > 0)
				{
					backRESULT3ES.removeChildAt(0);
				}
				backRESULT3ES.addChild(ArraySprites[23]);
				//
				if(backRESULT1VC.numChildren > 0)
				{
					backRESULT1VC.removeChildAt(0);
				}
				backRESULT1VC.addChild(ArraySprites[24]);
				
				if(backRESULT2VC.numChildren > 0)
				{
					backRESULT2VC.removeChildAt(0);
				}
				backRESULT2VC.addChild(ArraySprites[25]);
				
				if(backRESULT3VC.numChildren > 0)
				{
					backRESULT3VC.removeChildAt(0);
				}
				backRESULT3VC.addChild(ArraySprites[26]);

				if(tub_ES.numChildren > 0)
				{
					tub_ES.removeChildAt(0);
				}
				tub_ES.addChild(ArraySprites[27]);
				
				if(tub_VC.numChildren > 0)
				{
					tub_VC.removeChildAt(0);
				}
				tub_VC.addChild(ArraySprites[28]);
				
				if(shower_ES.numChildren > 0)
				{
					shower_ES.removeChildAt(0);
				}
				shower_ES.addChild(ArraySprites[29]);
				
				if(shower_VC.numChildren > 0)
				{
					shower_VC.removeChildAt(0);
				}
				shower_VC.addChild(ArraySprites[30]);
				
				if(SP_Image.numChildren > 0)
				{
					SP_Image.removeChildAt(0);
				}
				SP_Image.addChild(ArraySprites[31]);
				
				if(VC_Image.numChildren > 0)
				{
					VC_Image.removeChildAt(0);
				}
				VC_Image.addChild(ArraySprites[32]);
				
				if(SP_Image_Press.numChildren > 0)
				{
					SP_Image_Press.removeChildAt(0);
				}
				SP_Image_Press.addChild(ArraySprites[33]);
				
				if(VC_Image_Press.numChildren > 0)
				{
					VC_Image_Press.removeChildAt(0);
				}
				VC_Image_Press.addChild(ArraySprites[34]);
				
				if(skip_Image.numChildren > 0)
				{
					skip_Image.removeChildAt(0);
				}
				skip_Image.addChild(ArraySprites[35]);
				
				if(skip_Image_Press.numChildren > 0)
				{
					skip_Image_Press.removeChildAt(0);
				}
				skip_Image_Press.addChild(ArraySprites[36]);
				
				if (skip_Image_Off.numChildren > 0)
				{
					skip_Image_Off.removeChildAt(0);
				}
				skip_Image_Off.addChild(ArraySprites[45]);
				
				if (Reset_Image.numChildren > 0)
				{
					Reset_Image.removeChildAt(0);
				}
				Reset_Image.addChild(ArraySprites[46]);
				
				if (Reset_Image_Press.numChildren > 0)
				{
					Reset_Image_Press.removeChildAt(0);
				}
				Reset_Image_Press.addChild(ArraySprites[47]);
				
				
				if(Child_Image.numChildren > 0)
				{
					Child_Image.removeChildAt(0);
				}
				Child_Image.addChild(ArraySprites[37]);
				
				if(Child_Image_Press.numChildren > 0)
				{
					Child_Image_Press.removeChildAt(0);
				}
				Child_Image_Press.addChild(ArraySprites[38]);
				
				if(Adult_Image.numChildren > 0)
				{
					Adult_Image.removeChildAt(0);
				}
				Adult_Image.addChild(ArraySprites[39]);
				
				if(Adult_Image_Press.numChildren > 0)
				{
					Adult_Image_Press.removeChildAt(0);
				}
				Adult_Image_Press.addChild(ArraySprites[40]);
				
				if(C11_Image.numChildren > 0)
				{
					C11_Image.removeChildAt(0);
				}
				C11_Image.addChild( getI(ArraySprites[43], 88, 72) );
				
				if(C11_Image_Press.numChildren > 0)
				{
					C11_Image_Press.removeChildAt(0);
				}
				C11_Image_Press.addChild( getI(ArraySprites[42], 88, 72) );
				
				if(C12_Image.numChildren > 0)
				{
					C12_Image.removeChildAt(0);
				}
				C12_Image.addChild( getI(ArraySprites[43], 88, 72) );
				
				if(C12_Image_Press.numChildren > 0)
				{
					C12_Image_Press.removeChildAt(0);
				}
				C12_Image_Press.addChild( getI(ArraySprites[42], 88, 72) );
				
				if(C13_Image.numChildren > 0)
				{
					C13_Image.removeChildAt(0);
				}
				C13_Image.addChild( getI(ArraySprites[43], 88, 72) );
				
				if(C13_Image_Press.numChildren > 0)
				{
					C13_Image_Press.removeChildAt(0);
				}
				C13_Image_Press.addChild( getI(ArraySprites[42], 88, 72) );
				
				if(C14_Image.numChildren > 0)
				{
					C14_Image.removeChildAt(0);
				}
				C14_Image.addChild( getI(ArraySprites[43], 88, 72) );
				
				if(C14_Image_Press.numChildren > 0)
				{
					C14_Image_Press.removeChildAt(0);
				}
				C14_Image_Press.addChild( getI(ArraySprites[42], 88, 72) );
				
				if(C21_Image.numChildren > 0)
				{
					C21_Image.removeChildAt(0);
				}
				C21_Image.addChild(getI(ArraySprites[41], 88, 72) );
				
				if(C21_Image_Press.numChildren > 0)
				{
					C21_Image_Press.removeChildAt(0);
				}
				C21_Image_Press.addChild( getI(ArraySprites[42], 88, 72) );
				
				if(C22_Image.numChildren > 0)
				{
					C22_Image.removeChildAt(0);
				}
				C22_Image.addChild( getI(ArraySprites[41],88, 72) );
				
				if(C22_Image_Press.numChildren > 0)
				{
					C22_Image_Press.removeChildAt(0);
				}
				C22_Image_Press.addChild( getI(ArraySprites[42],88, 72) );
				
				if(C23_Image.numChildren > 0)
				{
					C23_Image.removeChildAt(0);
				}
				C23_Image.addChild(getI(ArraySprites[41],88, 72));
				
				if(C23_Image_Press.numChildren > 0)
				{
					C23_Image_Press.removeChildAt(0);
				}
				C23_Image_Press.addChild(getI(ArraySprites[42],88, 72));
				
				if(C31_Image.numChildren > 0)
				{
					C31_Image.removeChildAt(0);
				}
				C31_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(C31_Image_Press.numChildren > 0)
				{
					C31_Image_Press.removeChildAt(0);
				}
				C31_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C32_Image.numChildren > 0)
				{
					C32_Image.removeChildAt(0);
				}
				C32_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(C32_Image_Press.numChildren > 0)
				{
					C32_Image_Press.removeChildAt(0);
				}
				C32_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C41_Image.numChildren > 0)
				{
					C41_Image.removeChildAt(0);
				}
				C41_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(C41_Image_Press.numChildren > 0)
				{
					C41_Image_Press.removeChildAt(0);
				}
				C41_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C42_Image.numChildren > 0)
				{
					C42_Image.removeChildAt(0);
				}
				C42_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(C42_Image_Press.numChildren > 0)
				{
					C42_Image_Press.removeChildAt(0);
				}
				C42_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C43_Image.numChildren > 0)
				{
					C43_Image.removeChildAt(0);
				}
				C43_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(C43_Image_Press.numChildren > 0)
				{
					C43_Image_Press.removeChildAt(0);
				}
				C43_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C51_Image.numChildren > 0)
				{
					C51_Image.removeChildAt(0);
				}
				C51_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C51_Image_Press.numChildren > 0)
				{
					C51_Image_Press.removeChildAt(0);
				}
				C51_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C52_Image.numChildren > 0)
				{
					C52_Image.removeChildAt(0);
				}
				C52_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C52_Image_Press.numChildren > 0)
				{
					C52_Image_Press.removeChildAt(0);
				}
				C52_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C53_Image.numChildren > 0)
				{
					C53_Image.removeChildAt(0);
				}
				C53_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C53_Image_Press.numChildren > 0)
				{
					C53_Image_Press.removeChildAt(0);
				}
				C53_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C54_Image.numChildren > 0)
				{
					C54_Image.removeChildAt(0);
				}
				C54_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C54_Image_Press.numChildren > 0)
				{
					C54_Image_Press.removeChildAt(0);
				}
				C54_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C55_Image.numChildren > 0)
				{
					C55_Image.removeChildAt(0);
				}
				C55_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C55_Image_Press.numChildren > 0)
				{
					C55_Image_Press.removeChildAt(0);
				}
				C55_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(C56_Image.numChildren > 0)
				{
					C56_Image.removeChildAt(0);
				}
				C56_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(C56_Image_Press.numChildren > 0)
				{
					C56_Image_Press.removeChildAt(0);
				}
				C56_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_01_Image.numChildren > 0)
				{
					CA_01_Image.removeChildAt(0);
				}
				CA_01_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_01_Image_Press.numChildren > 0)
				{
					CA_01_Image_Press.removeChildAt(0);
				}
				CA_01_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_02_Image.numChildren > 0)
				{
					CA_02_Image.removeChildAt(0);
				}
				CA_02_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_02_Image_Press.numChildren > 0)
				{
					CA_02_Image_Press.removeChildAt(0);
				}
				CA_02_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_03_Image.numChildren > 0)
				{
					CA_03_Image.removeChildAt(0);
				}
				CA_03_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_03_Image_Press.numChildren > 0)
				{
					CA_03_Image_Press.removeChildAt(0);
				}
				CA_03_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_04_Image.numChildren > 0)
				{
					CA_04_Image.removeChildAt(0);
				}
				CA_04_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_04_Image_Press.numChildren > 0)
				{
					CA_04_Image_Press.removeChildAt(0);
				}
				CA_04_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_05_Image.numChildren > 0)
				{
					CA_05_Image.removeChildAt(0);
				}
				CA_05_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_05_Image_Press.numChildren > 0)
				{
					CA_05_Image_Press.removeChildAt(0);
				}
				CA_05_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_06_Image.numChildren > 0)
				{
					CA_06_Image.removeChildAt(0);
				}
				CA_06_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_06_Image_Press.numChildren > 0)
				{
					CA_06_Image_Press.removeChildAt(0);
				}
				CA_06_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_07_Image.numChildren > 0)
				{
					CA_07_Image.removeChildAt(0);
				}
				CA_07_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_07_Image_Press.numChildren > 0)
				{
					CA_07_Image_Press.removeChildAt(0);
				}
				CA_07_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_08_Image.numChildren > 0)
				{
					CA_08_Image.removeChildAt(0);
				}
				CA_08_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_08_Image_Press.numChildren > 0)
				{
					CA_08_Image_Press.removeChildAt(0);
				}
				CA_08_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_09_Image.numChildren > 0)
				{
					CA_09_Image.removeChildAt(0);
				}
				CA_09_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_09_Image_Press.numChildren > 0)
				{
					CA_09_Image_Press.removeChildAt(0);
				}
				CA_09_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_10_Image.numChildren > 0)
				{
					CA_10_Image.removeChildAt(0);
				}
				CA_10_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_10_Image_Press.numChildren > 0)
				{
					CA_10_Image_Press.removeChildAt(0);
				}
				CA_10_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_11_Image.numChildren > 0)
				{
					CA_11_Image.removeChildAt(0);
				}
				CA_11_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_11_Image_Press.numChildren > 0)
				{
					CA_11_Image_Press.removeChildAt(0);
				}
				CA_11_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_12_Image.numChildren > 0)
				{
					CA_12_Image.removeChildAt(0);
				}
				CA_12_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_12_Image_Press.numChildren > 0)
				{
					CA_12_Image_Press.removeChildAt(0);
				}
				CA_12_Image_Press.addChild( getI(ArraySprites[42], 88, 72));
				
				if(CA_13_Image.numChildren > 0)
				{
					CA_13_Image.removeChildAt(0);
				}
				CA_13_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_13_Image_Press.numChildren > 0)
				{
					CA_13_Image_Press.removeChildAt(0);
				}
				CA_13_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_14_Image.numChildren > 0)
				{
					CA_14_Image.removeChildAt(0);
				}
				CA_14_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_14_Image_Press.numChildren > 0)
				{
					CA_14_Image_Press.removeChildAt(0);
				}
				CA_14_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_15_Image.numChildren > 0)
				{
					CA_15_Image.removeChildAt(0);
				}
				CA_15_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_15_Image_Press.numChildren > 0)
				{
					CA_15_Image_Press.removeChildAt(0);
				}
				CA_15_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_16_Image.numChildren > 0)
				{
					CA_16_Image.removeChildAt(0);
				}
				CA_16_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_16_Image_Press.numChildren > 0)
				{
					CA_16_Image_Press.removeChildAt(0);
				}
				CA_16_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_17_Image.numChildren > 0)
				{
					CA_17_Image.removeChildAt(0);
				}
				CA_17_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_17_Image_Press.numChildren > 0)
				{
					CA_17_Image_Press.removeChildAt(0);
				}
				CA_17_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_18_Image.numChildren > 0)
				{
					CA_18_Image.removeChildAt(0);
				}
				CA_18_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_18_Image_Press.numChildren > 0)
				{
					CA_18_Image_Press.removeChildAt(0);
				}
				CA_18_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_19_Image.numChildren > 0)
				{
					CA_19_Image.removeChildAt(0);
				}
				CA_19_Image.addChild(getI(ArraySprites[41], 88, 72) );
				
				if(CA_19_Image_Press.numChildren > 0)
				{
					CA_19_Image_Press.removeChildAt(0);
				}
				CA_19_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_20_Image.numChildren > 0)
				{
					CA_20_Image.removeChildAt(0);
				}
				CA_20_Image.addChild(getI(ArraySprites[41], 88, 72) );
				
				if(CA_20_Image_Press.numChildren > 0)
				{
					CA_20_Image_Press.removeChildAt(0);
				}
				CA_20_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_21_Image.numChildren > 0)
				{
					CA_21_Image.removeChildAt(0);
				}
				CA_21_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_21_Image_Press.numChildren > 0)
				{
					CA_21_Image_Press.removeChildAt(0);
				}
				CA_21_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_22_Image.numChildren > 0)
				{
					CA_22_Image.removeChildAt(0);
				}
				CA_22_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_22_Image_Press.numChildren > 0)
				{
					CA_22_Image_Press.removeChildAt(0);
				}
				CA_22_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_23_Image.numChildren > 0)
				{
					CA_23_Image.removeChildAt(0);
				}
				CA_23_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_23_Image_Press.numChildren > 0)
				{
					CA_23_Image_Press.removeChildAt(0);
				}
				CA_23_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_24_Image.numChildren > 0)
				{
					CA_24_Image.removeChildAt(0);
				}
				CA_24_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_24_Image_Press.numChildren > 0)
				{
					CA_24_Image_Press.removeChildAt(0);
				}
				CA_24_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_25_Image.numChildren > 0)
				{
					CA_25_Image.removeChildAt(0);
				}
				CA_25_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_25_Image_Press.numChildren > 0)
				{
					CA_25_Image_Press.removeChildAt(0);
				}
				CA_25_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(CA_26_Image.numChildren > 0)
				{
					CA_26_Image.removeChildAt(0);
				}
				CA_26_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_26_Image_Press.numChildren > 0)
				{
					CA_26_Image_Press.removeChildAt(0);
				}
				CA_26_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_27_Image.numChildren > 0)
				{
					CA_27_Image.removeChildAt(0);
				}
				CA_27_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_27_Image_Press.numChildren > 0)
				{
					CA_27_Image_Press.removeChildAt(0);
				}
				CA_27_Image_Press.addChild(getI(ArraySprites[42], 88, 72) );
				
				if(CA_28_Image.numChildren > 0)
				{
					CA_28_Image.removeChildAt(0);
				}
				CA_28_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(CA_28_Image_Press.numChildren > 0)
				{
					CA_28_Image_Press.removeChildAt(0);
				}
				CA_28_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A11_Image.numChildren > 0)
				{
					A11_Image.removeChildAt(0);
				}
				A11_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A11_Image_Press.numChildren > 0)
				{
					A11_Image_Press.removeChildAt(0);
				}
				A11_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A12_Image.numChildren > 0)
				{
					A12_Image.removeChildAt(0);
				}
				A12_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A12_Image_Press.numChildren > 0)
				{
					A12_Image_Press.removeChildAt(0);
				}
				A12_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A13_Image.numChildren > 0)
				{
					A13_Image.removeChildAt(0);
				}
				A13_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A13_Image_Press.numChildren > 0)
				{
					A13_Image_Press.removeChildAt(0);
				}
				A13_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A21_Image.numChildren > 0)
				{
					A21_Image.removeChildAt(0);
				}
				A21_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A21_Image_Press.numChildren > 0)
				{
					A21_Image_Press.removeChildAt(0);
				}
				A21_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A22_Image.numChildren > 0)
				{
					A22_Image.removeChildAt(0);
				}
				A22_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A22_Image_Press.numChildren > 0)
				{
					A22_Image_Press.removeChildAt(0);
				}
				A22_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A23_Image.numChildren > 0)
				{
					A23_Image.removeChildAt(0);
				}
				A23_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A23_Image_Press.numChildren > 0)
				{
					A23_Image_Press.removeChildAt(0);
				}
				A23_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A24_Image.numChildren > 0)
				{
					A24_Image.removeChildAt(0);
				}
				A24_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A24_Image_Press.numChildren > 0)
				{
					A24_Image_Press.removeChildAt(0);
				}
				A24_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A31_Image.numChildren > 0)
				{
					A31_Image.removeChildAt(0);
				}
				A31_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A31_Image_Press.numChildren > 0)
				{
					A31_Image_Press.removeChildAt(0);
				}
				A31_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A32_Image.numChildren > 0)
				{
					A32_Image.removeChildAt(0);
				}
				A32_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A32_Image_Press.numChildren > 0)
				{
					A32_Image_Press.removeChildAt(0);
				}
				A32_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A41_Image.numChildren > 0)
				{
					A41_Image.removeChildAt(0);
				}
				A41_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A41_Image_Press.numChildren > 0)
				{
					A41_Image_Press.removeChildAt(0);
				}
				A41_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A42_Image.numChildren > 0)
				{
					A42_Image.removeChildAt(0);
				}
				A42_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A42_Image_Press.numChildren > 0)
				{
					A42_Image_Press.removeChildAt(0);
				}
				A42_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A43_Image.numChildren > 0)
				{
					A43_Image.removeChildAt(0);
				}
				A43_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A43_Image_Press.numChildren > 0)
				{
					A43_Image_Press.removeChildAt(0);
				}
				A43_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A44_Image.numChildren > 0)
				{
					A44_Image.removeChildAt(0);
				}
				A44_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A44_Image_Press.numChildren > 0)
				{
					A44_Image_Press.removeChildAt(0);
				}
				A44_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A51_Image.numChildren > 0)
				{
					A51_Image.removeChildAt(0);
				}
				A51_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A51_Image_Press.numChildren > 0)
				{
					A51_Image_Press.removeChildAt(0);
				}
				A51_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A52_Image.numChildren > 0)
				{
					A52_Image.removeChildAt(0);
				}
				A52_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A52_Image_Press.numChildren > 0)
				{
					A52_Image_Press.removeChildAt(0);
				}
				A52_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A53_Image.numChildren > 0)
				{
					A53_Image.removeChildAt(0);
				}
				A53_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A53_Image_Press.numChildren > 0)
				{
					A53_Image_Press.removeChildAt(0);
				}
				A53_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				//
				if(A61_Image.numChildren > 0)
				{
					A61_Image.removeChildAt(0);
				}
				A61_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(A61_Image_Press.numChildren > 0)
				{
					A61_Image_Press.removeChildAt(0);
				}
				A61_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A62_Image.numChildren > 0)
				{
					A62_Image.removeChildAt(0);
				}
				A62_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(A62_Image_Press.numChildren > 0)
				{
					A62_Image_Press.removeChildAt(0);
				}
				A62_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A63_Image.numChildren > 0)
				{
					A63_Image.removeChildAt(0);
				}
				A63_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(A63_Image_Press.numChildren > 0)
				{
					A63_Image_Press.removeChildAt(0);
				}
				A63_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A64_Image.numChildren > 0)
				{
					A64_Image.removeChildAt(0);
				}
				A64_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(A64_Image_Press.numChildren > 0)
				{
					A64_Image_Press.removeChildAt(0);
				}
				A64_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A65_Image.numChildren > 0)
				{
					A65_Image.removeChildAt(0);
				}
				A65_Image.addChild(getI(ArraySprites[43], 88, 72));
				
				if(A65_Image_Press.numChildren > 0)
				{
					A65_Image_Press.removeChildAt(0);
				}
				A65_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_1_Image.numChildren > 0)
				{
					A8_1_Image.removeChildAt(0);
				}
				A8_1_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_1_Image_Press.numChildren > 0)
				{
					A8_1_Image_Press.removeChildAt(0);
				}
				A8_1_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_2_Image.numChildren > 0)
				{
					A8_2_Image.removeChildAt(0);
				}
				A8_2_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_2_Image_Press.numChildren > 0)
				{
					A8_2_Image_Press.removeChildAt(0);
				}
				A8_2_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_3_Image.numChildren > 0)
				{
					A8_3_Image.removeChildAt(0);
				}
				A8_3_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_3_Image_Press.numChildren > 0)
				{
					A8_3_Image_Press.removeChildAt(0);
				}
				A8_3_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_4_Image.numChildren > 0)
				{
					A8_4_Image.removeChildAt(0);
				}
				A8_4_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_4_Image_Press.numChildren > 0)
				{
					A8_4_Image_Press.removeChildAt(0);
				}
				A8_4_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_5_Image.numChildren > 0)
				{
					A8_5_Image.removeChildAt(0);
				}
				A8_5_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_5_Image_Press.numChildren > 0)
				{
					A8_5_Image_Press.removeChildAt(0);
				}
				A8_5_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_6_Image.numChildren > 0)
				{
					A8_6_Image.removeChildAt(0);
				}
				A8_6_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_6_Image_Press.numChildren > 0)
				{
					A8_6_Image_Press.removeChildAt(0);
				}
				A8_6_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_7_Image.numChildren > 0)
				{
					A8_7_Image.removeChildAt(0);
				}
				A8_7_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_7_Image_Press.numChildren > 0)
				{
					A8_7_Image_Press.removeChildAt(0);
				}
				A8_7_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_8_Image.numChildren > 0)
				{
					A8_8_Image.removeChildAt(0);
				}
				A8_8_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_8_Image_Press.numChildren > 0)
				{
					A8_8_Image_Press.removeChildAt(0);
				}
				A8_8_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_9_Image.numChildren > 0)
				{
					A8_9_Image.removeChildAt(0);
				}
				A8_9_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_9_Image_Press.numChildren > 0)
				{
					A8_9_Image_Press.removeChildAt(0);
				}
				A8_9_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_10_Image.numChildren > 0)
				{
					A8_10_Image.removeChildAt(0);
				}
				A8_10_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_10_Image_Press.numChildren > 0)
				{
					A8_10_Image_Press.removeChildAt(0);
				}
				A8_10_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_11_Image.numChildren > 0)
				{
					A8_11_Image.removeChildAt(0);
				}
				A8_11_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_11_Image_Press.numChildren > 0)
				{
					A8_11_Image_Press.removeChildAt(0);
				}
				A8_11_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
				if(A8_12_Image.numChildren > 0)
				{
					A8_12_Image.removeChildAt(0);
				}
				A8_12_Image.addChild(getI(ArraySprites[41], 88, 72));
				
				if(A8_12_Image_Press.numChildren > 0)
				{
					A8_12_Image_Press.removeChildAt(0);
				}
				A8_12_Image_Press.addChild(getI(ArraySprites[42], 88, 72));
				
			}
		} 
		
		//Get bitmap data from sprite passed, withd and height
		private function getI(sp:Sprite, w:Number, h:Number):Bitmap
		{
			var bData:BitmapData = new BitmapData(w,h, true);
			bData.draw(sp);
			var bitm:Bitmap = new Bitmap(bData);
			return bitm;
		}
		
		//Get the file name from the url path name
		private function getNamefromPath(path:String):String
		{ 
			var out:String = "";
			out = path.substring(path.lastIndexOf("/")+1, path.lastIndexOf("."));
			return out;
		}		
		
		public function videoEnd(event:Event):void
		{
			player.stop();
			player2.stop();
			firstCallState = true;
			state = 3;
		}
		
		// --- AUX IMAGE LOAD FUNCTIONS ---
		
		//Puts all the images path in a array
		public function setAssetsPaths():void
		{
			path = BCK_LANG;
			pathArray.push(path);
			path = BCK_AGE;
			pathArray.push(path);
			path = BCK_AGE2;
			pathArray.push(path);
			path = BCK_ADULT1_ES;
			pathArray.push(path);
			path = BCK_ADULT2_ES;
			pathArray.push(path);
			path = BCK_ADULT3_ES;
			pathArray.push(path);
			path = BCK_ADULT4_ES;
			pathArray.push(path);
			path = BCK_ADULT5_ES;
			pathArray.push(path);
			path = BCK_ADULT1_VC;
			pathArray.push(path);
			path = BCK_ADULT2_VC;
			pathArray.push(path);
			path = BCK_ADULT3_VC;
			pathArray.push(path);
			path = BCK_ADULT4_VC;
			pathArray.push(path);
			path = BCK_ADULT5_VC;
			pathArray.push(path);
			path = BCK_CHILD1_ES;
			pathArray.push(path);
			path = BCK_CHILD2_ES;
			pathArray.push(path);
			path = BCK_CHILD3_ES;
			pathArray.push(path);
			path = BCK_CHILD4_ES;
			pathArray.push(path);	
			path = BCK_CHILD1_VC;
			pathArray.push(path);
			path = BCK_CHILD2_VC;
			pathArray.push(path);
			path = BCK_CHILD3_VC;
			pathArray.push(path);
			path = BCK_CHILD4_VC;
			pathArray.push(path);
			path = BCK_RESULT_ADULT1_ES;
			pathArray.push(path);
			path = BCK_RESULT_ADULT2_ES;
			pathArray.push(path);
			path = BCK_RESULT_ADULT3_ES;
			pathArray.push(path);
			path = BCK_RESULT_ADULT1_VC;
			pathArray.push(path);
			path = BCK_RESULT_ADULT2_VC;
			pathArray.push(path);
			path = BCK_RESULT_ADULT3_VC;
			pathArray.push(path);
			path = TUB_ES;
			pathArray.push(path);
			path = TUB_VC;
			pathArray.push(path);
			path = SHOWER_ES;
			pathArray.push(path);
			path = SHOWER_VC;
			pathArray.push(path);
			path = ES_FLAG;
			pathArray.push(path);
			path = VC_FLAG;
			pathArray.push(path);
			path = ES_FLAG_PRESS;
			pathArray.push(path);
			path = VC_FLAG_PRESS;
			pathArray.push(path);
			path = SKIP;
			pathArray.push(path);
			path = SKIP_PRESS;
			pathArray.push(path);
			path = CHILD;
			pathArray.push(path);
			path = CHILD_PRESS
			pathArray.push(path);
			path = ADULT;
			pathArray.push(path);
			path = ADULT_PRESS;
			pathArray.push(path);
			path = RADIO;
			pathArray.push(path);
			path = RADIO_PRESS;
			pathArray.push(path);
			path = CHECK;
			pathArray.push(path);
			path = CHECK_PRESS;
			pathArray.push(path);
			path = SKIP_OFF;
			pathArray.push(path);
			path = RESET;
			pathArray.push(path);
			path = RESET_PRESS;
			pathArray.push(path);
		}
		
		// --- VIDEOS(SWF and FVL) SETUP ---
		
		private function videosSetup():void
		{
			player.setContentPath(VIDEO1);
			player.addEventListener(FlvPlayer.END, videoEnd, false, 0, true);
			player.x = 0;
			player.y = 0;
			player.visible = false;
			
			player2.setContentPath(VIDEO2);
			player2.addEventListener(FlvPlayer.END, videoEnd, false, 0, true);
			player2.x = 0;
			player2.y = 0;
			player2.visible = false;
		}
		
		// --- BACKGROUND IMAGES SETTINGS ---
		
		private function backgroundImagesSetup():void
		{			
			//Background language selection image settings
			backLANGUAGE.x = 0;
			backLANGUAGE.y = 0; 
			backLANGUAGE.alpha = 1;
			backLANGUAGE.width = stage.height-1;
			backLANGUAGE.height = stage.width-1;
			backLANGUAGE.visible = false;
			
			backAGE.x = 0;
			backAGE.y = 0; 
			backAGE.alpha = 1;
			backAGE.width = stage.height-1;
			backAGE.height = stage.width-1;
			backAGE.visible = false;
			
			backAGE2.x = 0;
			backAGE2.y = 0; 
			backAGE2.alpha = 1;
			backAGE2.width = stage.height-1;
			backAGE2.height = stage.width-1;
			backAGE2.visible = false;
			
			backADULT1ES.x = 0;
			backADULT1ES.y = 0; 
			backADULT1ES.alpha = 1;
			backADULT1ES.width = stage.height-1;
			backADULT1ES.height = stage.width-1;
			backADULT1ES.visible = false;
			
			backADULT2ES.x = 0;
			backADULT2ES.y = 0; 
			backADULT2ES.alpha = 1;
			backADULT2ES.width = stage.height-1;
			backADULT2ES.height = stage.width-1;
			backADULT2ES.visible = false;
			
			backADULT3ES.x = 0;
			backADULT3ES.y = 0; 
			backADULT3ES.alpha = 1;
			backADULT3ES.width = stage.height-1;
			backADULT3ES.height = stage.width-1;
			backADULT3ES.visible = false;
			
			backADULT4ES.x = 0;
			backADULT4ES.y = 0; 
			backADULT4ES.alpha = 1;
			backADULT4ES.width = stage.height-1;
			backADULT4ES.height = stage.width-1;
			backADULT4ES.visible = false;
			
			backADULT5ES.x = 0;
			backADULT5ES.y = 0; 
			backADULT5ES.alpha = 1;
			backADULT5ES.width = stage.height-1;
			backADULT5ES.height = stage.width-1;
			backADULT5ES.visible = false;
			
			backADULT1VC.x = 0;
			backADULT1VC.y = 0; 
			backADULT1VC.alpha = 1;
			backADULT1VC.width = stage.height-1;
			backADULT1VC.height = stage.width-1;
			backADULT1VC.visible = false;
			
			backADULT2VC.x = 0;
			backADULT2VC.y = 0; 
			backADULT2VC.alpha = 1;
			backADULT2VC.width = stage.height-1;
			backADULT2VC.height = stage.width-1;
			backADULT2VC.visible = false;
			
			backADULT3VC.x = 0;
			backADULT3VC.y = 0; 
			backADULT3VC.alpha = 1;
			backADULT3VC.width = stage.height-1;
			backADULT3VC.height = stage.width-1;
			backADULT3VC.visible = false;
			
			backADULT4VC.x = 0;
			backADULT4VC.y = 0; 
			backADULT4VC.alpha = 1;
			backADULT4VC.width = stage.height-1;
			backADULT4VC.height = stage.width-1;
			backADULT4VC.visible = false;
			
			backADULT5VC.x = 0;
			backADULT5VC.y = 0; 
			backADULT5VC.alpha = 1;
			backADULT5VC.width = stage.height-1;
			backADULT5VC.height = stage.width-1;
			backADULT5VC.visible = false;
			
			backCHILD1ES.x = 0;
			backCHILD1ES.y = 0; 
			backCHILD1ES.alpha = 1;
			backCHILD1ES.width = stage.height-1;
			backCHILD1ES.height = stage.width-1;
			backCHILD1ES.visible = false;
			
			backCHILD2ES.x = 0;
			backCHILD2ES.y = 0; 
			backCHILD2ES.alpha = 1;
			backCHILD2ES.width = stage.height-1;
			backCHILD2ES.height = stage.width-1;
			backCHILD2ES.visible = false;
			
			backCHILD3ES.x = 0;
			backCHILD3ES.y = 0; 
			backCHILD3ES.alpha = 1;
			backCHILD3ES.width = stage.height-1;
			backCHILD3ES.height = stage.width-1;
			backCHILD3ES.visible = false;
			
			backCHILD4ES.x = 0;
			backCHILD4ES.y = 0; 
			backCHILD4ES.alpha = 1;
			backCHILD4ES.width = stage.height-1;
			backCHILD4ES.height = stage.width-1;
			backCHILD4ES.visible = false;
			
			backCHILD1VC.x = 0;
			backCHILD1VC.y = 0; 
			backCHILD1VC.alpha = 1;
			backCHILD1VC.width = stage.height-1;
			backCHILD1VC.height = stage.width-1;
			backCHILD1VC.visible = false;
			
			backCHILD2VC.x = 0;
			backCHILD2VC.y = 0; 
			backCHILD2VC.alpha = 1;
			backCHILD2VC.width = stage.height-1;
			backCHILD2VC.height = stage.width-1;
			backCHILD2VC.visible = false;
			
			backCHILD3VC.x = 0;
			backCHILD3VC.y = 0; 
			backCHILD3VC.alpha = 1;
			backCHILD3VC.width = stage.height-1;
			backCHILD3VC.height = stage.width-1;
			backCHILD3VC.visible = false;
			
			backCHILD4VC.x = 0;
			backCHILD4VC.y = 0; 
			backCHILD4VC.alpha = 1;
			backCHILD4VC.width = stage.height-1;
			backCHILD4VC.height = stage.width-1;
			backCHILD4VC.visible = false;
			
			backRESULT1ES.x = 0;
			backRESULT1ES.y = 0; 
			backRESULT1ES.alpha = 1;
			backRESULT1ES.width = stage.height-1;
			backRESULT1ES.height = stage.width-1;
			backRESULT1ES.visible = false;
			
			backRESULT2ES.x = 0;
			backRESULT2ES.y = 0; 
			backRESULT2ES.alpha = 1;
			backRESULT2ES.width = stage.height-1;
			backRESULT2ES.height = stage.width-1;
			backRESULT2ES.visible = false;
			
			backRESULT3ES.x = 0;
			backRESULT3ES.y = 0; 
			backRESULT3ES.alpha = 1;
			backRESULT3ES.width = stage.height-1;
			backRESULT3ES.height = stage.width-1;
			backRESULT3ES.visible = false;
			
			backRESULT1VC.x = 0;
			backRESULT1VC.y = 0; 
			backRESULT1VC.alpha = 1;
			backRESULT1VC.width = stage.height-1;
			backRESULT1VC.height = stage.width-1;
			backRESULT1VC.visible = false;
			
			backRESULT2VC.x = 0;
			backRESULT2VC.y = 0; 
			backRESULT2VC.alpha = 1;
			backRESULT2VC.width = stage.height-1;
			backRESULT2VC.height = stage.width-1;
			backRESULT2VC.visible = false;
			
			backRESULT3VC.x = 0;
			backRESULT3VC.y = 0; 
			backRESULT3VC.alpha = 1;
			backRESULT3VC.width = stage.height-1;
			backRESULT3VC.height = stage.width-1;
			backRESULT3VC.visible = false;
		}
		
		// --- REGULAR IMAGES SETTINGS ---
		
		private function regularImagesSetup():void
		{
			SP_Image.alpha = 1;
			SP_Image.visible = false;
			SP_Image.x = 320;
			SP_Image.y = 445;
			
			SP_Image_Press.alpha = 1;
			SP_Image_Press.visible = false;
			SP_Image_Press.x = 320;
			SP_Image_Press.y = 445;
			
			VC_Image.alpha = 1;
			VC_Image.visible = false;
			VC_Image.x = 750;
			VC_Image.y = 445;
			
			VC_Image_Press.alpha = 1;
			VC_Image_Press.visible = false;
			VC_Image_Press.x = 750;
			VC_Image_Press.y = 445;
			
			skip_Image.alpha = 1;
			skip_Image.visible = false;
			skip_Image.x = 1124;
			skip_Image.y = 880;
			
			skip_Image_Press.alpha = 1;
			skip_Image_Press.visible = false;
			skip_Image_Press.x = 1124;
			skip_Image_Press.y = 880;
			
			skip_Image_Off.alpha = 1;
			skip_Image_Off.visible = false;
			skip_Image_Off.x = 1124;
			skip_Image_Off.y = 880;
			
			Reset_Image.alpha = 1;
			Reset_Image.visible = false;
			Reset_Image.x = 1124;
			Reset_Image.y = 880;
			
			Reset_Image_Press.alpha = 1;
			Reset_Image_Press.visible = false;
			Reset_Image_Press.x = 1124;
			Reset_Image_Press.y = 880;
			
			Child_Image.alpha = 1;
			Child_Image.visible = false;
			Child_Image.x = 300;
			Child_Image.y = 445;
			
			Child_Image_Press.alpha = 1;
			Child_Image_Press.visible = false;
			Child_Image_Press.x = 300;
			Child_Image_Press.y = 445;
			
			Adult_Image.alpha = 1;
			Adult_Image.visible = false;
			Adult_Image.x = 750;
			Adult_Image.y = 445;
			
			Adult_Image_Press.alpha = 1;
			Adult_Image_Press.visible = false;
			Adult_Image_Press.x = 750;
			Adult_Image_Press.y = 445;
			
			tub_ES.alpha = 1;
			tub_ES.visible = false;
			tub_ES.x = 57;
			tub_ES.y = 521;
			
			tub_VC.alpha = 1;
			tub_VC.visible = false;
			tub_VC.x = 57;
			tub_VC.y = 521;
			
			shower_ES.alpha = 1;
			shower_ES.visible = false;
			shower_ES.x = 57;
			shower_ES.y = 521;
			
			shower_VC.alpha = 1;
			shower_VC.visible = false;
			shower_VC.x = 57;
			shower_VC.y = 521;
			
			C11_Image.alpha = 1;
			C11_Image.visible = false;
			C11_Image.x = 152;
			C11_Image.y = 290;
			
			C11_Image_Press.alpha = 1;
			C11_Image_Press.visible = false;
			C11_Image_Press.x = 152;
			C11_Image_Press.y = 290;
			
			C12_Image.alpha = 1;
			C12_Image.visible = false;
			C12_Image.x = 152;
			C12_Image.y = 375;
			
			C12_Image_Press.alpha = 1;
			C12_Image_Press.visible = false;
			C12_Image_Press.x = 152;
			C12_Image_Press.y = 375;
			
			C13_Image.alpha = 1;
			C13_Image.visible = false;
			C13_Image.x = 152;
			C13_Image.y = 460;
			
			C13_Image_Press.alpha = 1;
			C13_Image_Press.visible = false;
			C13_Image_Press.x = 152;
			C13_Image_Press.y = 460;
			
			C14_Image.alpha = 1;
			C14_Image.visible = false;
			C14_Image.x = 152;
			C14_Image.y = 545;
			
			C14_Image_Press.alpha = 1;
			C14_Image_Press.visible = false;
			C14_Image_Press.x = 152;
			C14_Image_Press.y = 545;
			
			C21_Image.alpha = 1;
			C21_Image.visible = false;
			C21_Image.x = 152;
			C21_Image.y = 710;
			
			C21_Image_Press.alpha = 1;
			C21_Image_Press.visible = false;
			C21_Image_Press.x = 152;
			C21_Image_Press.y = 710;
			
			C22_Image.alpha = 1;
			C22_Image.visible = false;
			C22_Image.x = 152;
			C22_Image.y = 800;
			
			C22_Image_Press.alpha = 1;
			C22_Image_Press.visible = false;
			C22_Image_Press.x = 152;
			C22_Image_Press.y = 800;
			
			C23_Image.alpha = 1;
			C23_Image.visible = false;
			C23_Image.x = 152;
			C23_Image.y = 886;
			
			C23_Image_Press.alpha = 1;
			C23_Image_Press.visible = false;
			C23_Image_Press.x = 152;
			C23_Image_Press.y = 886;
			
			C31_Image.alpha = 1;
			C31_Image.visible = false;
			C31_Image.x = 152;
			C31_Image.y = 295;
			
			C31_Image_Press.alpha = 1;
			C31_Image_Press.visible = false;
			C31_Image_Press.x = 152;
			C31_Image_Press.y = 295;
			
			C32_Image.alpha = 1;
			C32_Image.visible = false;
			C32_Image.x = 152;
			C32_Image.y = 383;
			
			C32_Image_Press.alpha = 1;
			C32_Image_Press.visible = false;
			C32_Image_Press.x = 152;
			C32_Image_Press.y = 383;
			
			C41_Image.alpha = 1;
			C41_Image.visible = false;
			C41_Image.x = 152;
			C41_Image.y = 630;
			
			C41_Image_Press.alpha = 1;
			C41_Image_Press.visible = false;
			C41_Image_Press.x = 152;
			C41_Image_Press.y = 630;
			
			C42_Image.alpha = 1;
			C42_Image.visible = false;
			C42_Image.x = 152;
			C42_Image.y = 715;
			
			C42_Image_Press.alpha = 1;
			C42_Image_Press.visible = false;
			C42_Image_Press.x = 152;
			C42_Image_Press.y = 715;
			
			C43_Image.alpha = 1;
			C43_Image.visible = false;
			C43_Image.x = 152;
			C43_Image.y = 800;
			
			C43_Image_Press.alpha = 1;
			C43_Image_Press.visible = false;
			C43_Image_Press.x = 152;
			C43_Image_Press.y = 800;
			
			C51_Image.alpha = 1;
			C51_Image.visible = false;
			C51_Image.x = 152;
			C51_Image.y = 340;
			
			C51_Image_Press.alpha = 1;
			C51_Image_Press.visible = false;
			C51_Image_Press.x = 152;
			C51_Image_Press.y = 340;
			
			C52_Image.alpha = 1;
			C52_Image.visible = false;
			C52_Image.x = 152;
			C52_Image.y = 424;
			
			C52_Image_Press.alpha = 1;
			C52_Image_Press.visible = false;
			C52_Image_Press.x = 152;
			C52_Image_Press.y = 424;
			
			C53_Image.alpha = 1;
			C53_Image.visible = false;
			C53_Image.x = 152;
			C53_Image.y = 508;
			
			C53_Image_Press.alpha = 1;
			C53_Image_Press.visible = false;
			C53_Image_Press.x = 152;
			C53_Image_Press.y = 508;
			
			C54_Image.alpha = 1;
			C54_Image.visible = false;
			C54_Image.x = 152;
			C54_Image.y = 594;
			
			C54_Image_Press.alpha = 1;
			C54_Image_Press.visible = false;
			C54_Image_Press.x = 152;
			C54_Image_Press.y = 594;
			
			C55_Image.alpha = 1;
			C55_Image.visible = false;
			C55_Image.x = 152;
			C55_Image.y = 675;
			
			C55_Image_Press.alpha = 1;
			C55_Image_Press.visible = false;
			C55_Image_Press.x = 152;
			C55_Image_Press.y = 675;
			
			C56_Image.alpha = 1;
			C56_Image.visible = false;
			C56_Image.x = 152;
			C56_Image.y = 759;
			
			C56_Image_Press.alpha = 1;
			C56_Image_Press.visible = false;
			C56_Image_Press.x = 152;
			C56_Image_Press.y = 759;
			//
			CA_01_Image.alpha = 1;
			CA_01_Image.visible = false;
			CA_01_Image.x = 88;
			CA_01_Image.y = 380;
			
			CA_01_Image_Press.alpha = 1;
			CA_01_Image_Press.visible = false;
			CA_01_Image_Press.x = 88;
			CA_01_Image_Press.y = 380;
			
			CA_02_Image.alpha = 1;
			CA_02_Image.visible = false;
			CA_02_Image.x = 228;
			CA_02_Image.y = 380;
			
			CA_02_Image_Press.alpha = 1;
			CA_02_Image_Press.visible = false;
			CA_02_Image_Press.x = 228;
			CA_02_Image_Press.y = 380;
			
			CA_03_Image.alpha = 1;
			CA_03_Image.visible = false;
			CA_03_Image.x = 368;
			CA_03_Image.y = 380;
			
			CA_03_Image_Press.alpha = 1;
			CA_03_Image_Press.visible = false;
			CA_03_Image_Press.x = 368;
			CA_03_Image_Press.y = 380;
			
			CA_04_Image.alpha = 1;
			CA_04_Image.visible = false;
			CA_04_Image.x = 499;
			CA_04_Image.y = 380;
			
			CA_04_Image_Press.alpha = 1;
			CA_04_Image_Press.visible = false;
			CA_04_Image_Press.x = 499;
			CA_04_Image_Press.y = 380;
			
			CA_05_Image.alpha = 1;
			CA_05_Image.visible = false;
			CA_05_Image.x = 88;
			CA_05_Image.y = 467;
			
			CA_05_Image_Press.alpha = 1;
			CA_05_Image_Press.visible = false;
			CA_05_Image_Press.x = 88;
			CA_05_Image_Press.y = 467;
			
			CA_06_Image.alpha = 1;
			CA_06_Image.visible = false;
			CA_06_Image.x = 228;
			CA_06_Image.y = 467;
			
			CA_06_Image_Press.alpha = 1;
			CA_06_Image_Press.visible = false;
			CA_06_Image_Press.x = 228;
			CA_06_Image_Press.y = 467;
			
			CA_07_Image.alpha = 1;
			CA_07_Image.visible = false;
			CA_07_Image.x = 368;
			CA_07_Image.y = 467;
			
			CA_07_Image_Press.alpha = 1;
			CA_07_Image_Press.visible = false;
			CA_07_Image_Press.x = 368;
			CA_07_Image_Press.y = 467;
			
			CA_08_Image.alpha = 1;
			CA_08_Image.visible = false;
			CA_08_Image.x = 499;
			CA_08_Image.y = 467;
			
			CA_08_Image_Press.alpha = 1;
			CA_08_Image_Press.visible = false;
			CA_08_Image_Press.x = 499;
			CA_08_Image_Press.y = 467;
			
			CA_09_Image.alpha = 1;
			CA_09_Image.visible = false;
			CA_09_Image.x = 88;
			CA_09_Image.y = 550;
			
			CA_09_Image_Press.alpha = 1;
			CA_09_Image_Press.visible = false;
			CA_09_Image_Press.x = 88;
			CA_09_Image_Press.y = 550;
			
			CA_10_Image.alpha = 1;
			CA_10_Image.visible = false;
			CA_10_Image.x = 228;
			CA_10_Image.y = 550;
			
			CA_10_Image_Press.alpha = 1;
			CA_10_Image_Press.visible = false;
			CA_10_Image_Press.x = 228;
			CA_10_Image_Press.y = 550;
			
			CA_11_Image.alpha = 1;
			CA_11_Image.visible = false;
			CA_11_Image.x = 368;
			CA_11_Image.y = 550;
			
			CA_11_Image_Press.alpha = 1;
			CA_11_Image_Press.visible = false;
			CA_11_Image_Press.x = 368;
			CA_11_Image_Press.y = 550;
			
			CA_12_Image.alpha = 1;
			CA_12_Image.visible = false;
			CA_12_Image.x = 499;
			CA_12_Image.y = 550;
			
			CA_12_Image_Press.alpha = 1;
			CA_12_Image_Press.visible = false;
			CA_12_Image_Press.x = 499;
			CA_12_Image_Press.y = 550;
			
			CA_13_Image.alpha = 1;
			CA_13_Image.visible = false;
			CA_13_Image.x = 88;
			CA_13_Image.y = 639;
			
			CA_13_Image_Press.alpha = 1;
			CA_13_Image_Press.visible = false;
			CA_13_Image_Press.x = 88;
			CA_13_Image_Press.y = 639;
			
			CA_14_Image.alpha = 1;
			CA_14_Image.visible = false;
			CA_14_Image.x = 228;
			CA_14_Image.y = 639;
			
			CA_14_Image_Press.alpha = 1;
			CA_14_Image_Press.visible = false;
			CA_14_Image_Press.x = 228;
			CA_14_Image_Press.y = 639;
			
			CA_15_Image.alpha = 1;
			CA_15_Image.visible = false;
			CA_15_Image.x = 368;
			CA_15_Image.y = 639;
			
			CA_15_Image_Press.alpha = 1;
			CA_15_Image_Press.visible = false;
			CA_15_Image_Press.x = 368;
			CA_15_Image_Press.y = 639;
			
			CA_16_Image.alpha = 1;
			CA_16_Image.visible = false;
			CA_16_Image.x = 499;
			CA_16_Image.y = 639;
			
			CA_16_Image_Press.alpha = 1;
			CA_16_Image_Press.visible = false;
			CA_16_Image_Press.x = 499;
			CA_16_Image_Press.y = 639;
			
			CA_17_Image.alpha = 1;
			CA_17_Image.visible = false;
			CA_17_Image.x = 88;
			CA_17_Image.y = 725;
			
			CA_17_Image_Press.alpha = 1;
			CA_17_Image_Press.visible = false;
			CA_17_Image_Press.x = 88;
			CA_17_Image_Press.y = 725;
			
			CA_18_Image.alpha = 1;
			CA_18_Image.visible = false;
			CA_18_Image.x = 228;
			CA_18_Image.y = 725;
			
			CA_18_Image_Press.alpha = 1;
			CA_18_Image_Press.visible = false;
			CA_18_Image_Press.x = 228;
			CA_18_Image_Press.y = 725;
			
			CA_19_Image.alpha = 1;
			CA_19_Image.visible = false;
			CA_19_Image.x = 368;
			CA_19_Image.y = 725;
			
			CA_19_Image_Press.alpha = 1;
			CA_19_Image_Press.visible = false;
			CA_19_Image_Press.x = 368;
			CA_19_Image_Press.y = 725;
			
			CA_20_Image.alpha = 1;
			CA_20_Image.visible = false;
			CA_20_Image.x = 499;
			CA_20_Image.y = 725;
			
			CA_20_Image_Press.alpha = 1;
			CA_20_Image_Press.visible = false;
			CA_20_Image_Press.x = 499;
			CA_20_Image_Press.y = 725;
			
			CA_21_Image.alpha = 1;
			CA_21_Image.visible = false;
			CA_21_Image.x = 88;
			CA_21_Image.y = 812;
			
			CA_21_Image_Press.alpha = 1;
			CA_21_Image_Press.visible = false;
			CA_21_Image_Press.x = 88;
			CA_21_Image_Press.y = 812;
			
			CA_22_Image.alpha = 1;
			CA_22_Image.visible = false;
			CA_22_Image.x = 228;
			CA_22_Image.y = 812;
			
			CA_22_Image_Press.alpha = 1;
			CA_22_Image_Press.visible = false;
			CA_22_Image_Press.x = 228;
			CA_22_Image_Press.y = 812;
			
			CA_23_Image.alpha = 1;
			CA_23_Image.visible = false;
			CA_23_Image.x = 368;
			CA_23_Image.y = 812;
			
			CA_23_Image_Press.alpha = 1;
			CA_23_Image_Press.visible = false;
			CA_23_Image_Press.x = 368;
			CA_23_Image_Press.y = 812;
			
			CA_24_Image.alpha = 1;
			CA_24_Image.visible = false;
			CA_24_Image.x = 499;
			CA_24_Image.y = 812;
			
			CA_24_Image_Press.alpha = 1;
			CA_24_Image_Press.visible = false;
			CA_24_Image_Press.x = 499;
			CA_24_Image_Press.y = 812;
			
			CA_25_Image.alpha = 1;
			CA_25_Image.visible = false;
			CA_25_Image.x = 88;
			CA_25_Image.y = 897;
			
			CA_25_Image_Press.alpha = 1;
			CA_25_Image_Press.visible = false;
			CA_25_Image_Press.x = 88;
			CA_25_Image_Press.y = 897;
			
			CA_26_Image.alpha = 1;
			CA_26_Image.visible = false;
			CA_26_Image.x = 228;
			CA_26_Image.y = 897;
			
			CA_26_Image_Press.alpha = 1;
			CA_26_Image_Press.visible = false;
			CA_26_Image_Press.x = 228;
			CA_26_Image_Press.y = 897;
			
			CA_27_Image.alpha = 1;
			CA_27_Image.visible = false;
			CA_27_Image.x = 368;
			CA_27_Image.y = 897;
			
			CA_27_Image_Press.alpha = 1;
			CA_27_Image_Press.visible = false;
			CA_27_Image_Press.x = 368;
			CA_27_Image_Press.y = 897;
			
			CA_28_Image.alpha = 1;
			CA_28_Image.visible = false;
			CA_28_Image.x = 499;
			CA_28_Image.y = 897;
			
			CA_28_Image_Press.alpha = 1;
			CA_28_Image_Press.visible = false;
			CA_28_Image_Press.x = 499;
			CA_28_Image_Press.y = 897;
			
			A11_Image.alpha = 1;
			A11_Image.visible = false;
			A11_Image.x = 153;
			A11_Image.y = 297;
			
			A11_Image_Press.alpha = 1;
			A11_Image_Press.visible = false;
			A11_Image_Press.x = 153;
			A11_Image_Press.y = 297;
			
			A12_Image.alpha = 1;
			A12_Image.visible = false;
			A12_Image.x = 153;
			A12_Image.y = 380;
			
			A12_Image_Press.alpha = 1;
			A12_Image_Press.visible = false;
			A12_Image_Press.x = 153;
			A12_Image_Press.y = 380;
			
			A13_Image.alpha = 1;
			A13_Image.visible = false;
			A13_Image.x = 153;
			A13_Image.y = 466;
			
			A13_Image_Press.alpha = 1;
			A13_Image_Press.visible = false;
			A13_Image_Press.x = 153;
			A13_Image_Press.y = 466;
			
			A21_Image.alpha = 1;
			A21_Image.visible = false;
			A21_Image.x = 153;
			A21_Image.y = 634;
			
			A21_Image_Press.alpha = 1;
			A21_Image_Press.visible = false;
			A21_Image_Press.x = 153;
			A21_Image_Press.y = 634;
			
			A22_Image.alpha = 1;
			A22_Image.visible = false;
			A22_Image.x = 153;
			A22_Image.y = 720;
			
			A22_Image_Press.alpha = 1;
			A22_Image_Press.visible = false;
			A22_Image_Press.x = 153;
			A22_Image_Press.y = 720;
			
			A23_Image.alpha = 1;
			A23_Image.visible = false;
			A23_Image.x = 153;
			A23_Image.y = 802;
			
			A23_Image_Press.alpha = 1;
			A23_Image_Press.visible = false;
			A23_Image_Press.x = 153;
			A23_Image_Press.y = 802;
			
			A24_Image.alpha = 1;
			A24_Image.visible = false;
			A24_Image.x = 153;
			A24_Image.y = 884;
			
			A24_Image_Press.alpha = 1;
			A24_Image_Press.visible = false;
			A24_Image_Press.x = 153;
			A24_Image_Press.y = 884;
			
			A31_Image.alpha = 1;
			A31_Image.visible = false;
			A31_Image.x = 153;
			A31_Image.y = 297;
			
			A31_Image_Press.alpha = 1;
			A31_Image_Press.visible = false;
			A31_Image_Press.x = 153;
			A31_Image_Press.y = 297;
			
			A32_Image.alpha = 1;
			A32_Image.visible = false;
			A32_Image.x = 153;
			A32_Image.y = 383;
			
			A32_Image_Press.alpha = 1;
			A32_Image_Press.visible = false;
			A32_Image_Press.x = 153;
			A32_Image_Press.y = 383;
			
			A41_Image.alpha = 1;
			A41_Image.visible = false;
			A41_Image.x = 85;
			A41_Image.y = 584;
			
			A41_Image_Press.alpha = 1;
			A41_Image_Press.visible = false;
			A41_Image_Press.x = 85;
			A41_Image_Press.y = 584;
			
			A42_Image.alpha = 1;
			A42_Image.visible = false;
			A42_Image.x = 349;
			A42_Image.y = 584;
			
			A42_Image_Press.alpha = 1;
			A42_Image_Press.visible = false;
			A42_Image_Press.x = 349;
			A42_Image_Press.y = 584;
			
			A43_Image.alpha = 1;
			A43_Image.visible = false;
			A43_Image.x = 615;
			A43_Image.y = 584;
			
			A43_Image_Press.alpha = 1;
			A43_Image_Press.visible = false;
			A43_Image_Press.x = 615;
			A43_Image_Press.y = 584;
			
			A44_Image.alpha = 1;
			A44_Image.visible = false;
			A44_Image.x = 889;
			A44_Image.y = 584;
			
			A44_Image_Press.alpha = 1;
			A44_Image_Press.visible = false;
			A44_Image_Press.x = 889;
			A44_Image_Press.y = 584;
			
			A51_Image.alpha = 1;
			A51_Image.visible = false;
			A51_Image.x = 75;
			A51_Image.y = 295;
			
			A51_Image_Press.alpha = 1;
			A51_Image_Press.visible = false;
			A51_Image_Press.x = 75;
			A51_Image_Press.y = 295;
			
			A52_Image.alpha = 1;
			A52_Image.visible = false;
			A52_Image.x = 541;
			A52_Image.y = 295;
			
			A52_Image_Press.alpha = 1;
			A52_Image_Press.visible = false;
			A52_Image_Press.x = 541;
			A52_Image_Press.y = 295;
			
			A53_Image.alpha = 1;
			A53_Image.visible = false;
			A53_Image.x = 75;
			A53_Image.y = 378;
			
			A53_Image_Press.alpha = 1;
			A53_Image_Press.visible = false;
			A53_Image_Press.x = 75;
			A53_Image_Press.y = 378;
			
			A61_Image.alpha = 1;
			A61_Image.visible = false;
			A61_Image.x = 146;
			A61_Image.y = 549;
			
			A61_Image_Press.alpha = 1;
			A61_Image_Press.visible = false;
			A61_Image_Press.x = 146;
			A61_Image_Press.y = 549;
			
			A62_Image.alpha = 1;
			A62_Image.visible = false;
			A62_Image.x = 146;
			A62_Image.y = 635;
			
			A62_Image_Press.alpha = 1;
			A62_Image_Press.visible = false;
			A62_Image_Press.x = 146;
			A62_Image_Press.y = 635;
			
			A63_Image.alpha = 1;
			A63_Image.visible = false;
			A63_Image.x = 146;
			A63_Image.y = 717;
			
			A63_Image_Press.alpha = 1;
			A63_Image_Press.visible = false;
			A63_Image_Press.x = 146;
			A63_Image_Press.y = 717;
			
			A64_Image.alpha = 1;
			A64_Image.visible = false;
			A64_Image.x = 146;
			A64_Image.y = 803;
			
			A64_Image_Press.alpha = 1;
			A64_Image_Press.visible = false;
			A64_Image_Press.x = 146;
			A64_Image_Press.y = 803;
			
			A65_Image.alpha = 1;
			A65_Image.visible = false;
			A65_Image.x = 146;
			A65_Image.y = 885;
			
			A65_Image_Press.alpha = 1;
			A65_Image_Press.visible = false;
			A65_Image_Press.x = 146;
			A65_Image_Press.y = 885;
			
			A8_1_Image.alpha = 1;
			A8_1_Image.visible = false;
			A8_1_Image.x = 85;
			A8_1_Image.y = 380;
			
			A8_1_Image_Press.alpha = 1;
			A8_1_Image_Press.visible = false;
			A8_1_Image_Press.x = 85;
			A8_1_Image_Press.y = 380;
			
			A8_2_Image.alpha = 1;
			A8_2_Image.visible = false;
			A8_2_Image.x = 228;
			A8_2_Image.y = 380;
			
			A8_2_Image_Press.alpha = 1;
			A8_2_Image_Press.visible = false;
			A8_2_Image_Press.x = 228;
			A8_2_Image_Press.y = 380;
			
			A8_3_Image.alpha = 1;
			A8_3_Image.visible = false;
			A8_3_Image.x = 370;
			A8_3_Image.y = 380;
			
			A8_3_Image_Press.alpha = 1;
			A8_3_Image_Press.visible = false;
			A8_3_Image_Press.x = 370;
			A8_3_Image_Press.y = 380;
			
			A8_4_Image.alpha = 1;
			A8_4_Image.visible = false;
			A8_4_Image.x = 500;
			A8_4_Image.y = 380;
			
			A8_4_Image_Press.alpha = 1;
			A8_4_Image_Press.visible = false;
			A8_4_Image_Press.x = 500;
			A8_4_Image_Press.y = 380;
			
			A8_5_Image.alpha = 1;
			A8_5_Image.visible = false;
			A8_5_Image.x = 88;
			A8_5_Image.y = 551;
			
			A8_5_Image_Press.alpha = 1;
			A8_5_Image_Press.visible = false;
			A8_5_Image_Press.x = 88;
			A8_5_Image_Press.y = 551;
			
			A8_6_Image.alpha = 1;
			A8_6_Image.visible = false;
			A8_6_Image.x = 228;
			A8_6_Image.y = 551;
			
			A8_6_Image_Press.alpha = 1;
			A8_6_Image_Press.visible = false;
			A8_6_Image_Press.x = 228;
			A8_6_Image_Press.y = 551;
			
			A8_7_Image.alpha = 1;
			A8_7_Image.visible = false;
			A8_7_Image.x = 370;
			A8_7_Image.y = 551;
			
			A8_7_Image_Press.alpha = 1;
			A8_7_Image_Press.visible = false;
			A8_7_Image_Press.x = 370;
			A8_7_Image_Press.y = 551;
			
			A8_8_Image.alpha = 1;
			A8_8_Image.visible = false;
			A8_8_Image.x = 500;
			A8_8_Image.y = 551;
			
			A8_8_Image_Press.alpha = 1;
			A8_8_Image_Press.visible = false;
			A8_8_Image_Press.x = 500;
			A8_8_Image_Press.y = 551;
			
			A8_9_Image.alpha = 1;
			A8_9_Image.visible = false;
			A8_9_Image.x = 88;
			A8_9_Image.y = 729;
			
			A8_9_Image_Press.alpha = 1;
			A8_9_Image_Press.visible = false;
			A8_9_Image_Press.x = 88;
			A8_9_Image_Press.y = 729;
			
			A8_10_Image.alpha = 1;
			A8_10_Image.visible = false;
			A8_10_Image.x = 228;
			A8_10_Image.y = 729;
			
			A8_10_Image_Press.alpha = 1;
			A8_10_Image_Press.visible = false;
			A8_10_Image_Press.x = 228;
			A8_10_Image_Press.y = 729;
			
			A8_11_Image.alpha = 1;
			A8_11_Image.visible = false;
			A8_11_Image.x = 370;
			A8_11_Image.y = 729;
			
			A8_11_Image_Press.alpha = 1;
			A8_11_Image_Press.visible = false;
			A8_11_Image_Press.x = 370;
			A8_11_Image_Press.y = 729;
			
			A8_12_Image.alpha = 1;
			A8_12_Image.visible = false;
			A8_12_Image.x = 500;
			A8_12_Image.y = 729;
			
			A8_12_Image_Press.alpha = 1;
			A8_12_Image_Press.visible = false;
			A8_12_Image_Press.x = 500;
			A8_12_Image_Press.y = 729;
			
		}
		
		// --- TEXTFIELD ---
		private function texfieldsSetup():void
		{
			resultPolution.x = 410;
			resultPolution.y = 460;
			resultPolution.width = 12; 
			resultPolution.embedFonts = true; // To use embbed fonts
			resultPolution.autoSize = TextFieldAutoSize.LEFT;
			resultPolution.defaultTextFormat = textFormat1;
			resultPolution.visible = false;
			resultPolution.multiline = false;
			resultPolution.text = "";
			resultPolution.textColor = 0xEBB424; // Orange observatori color
		}
		
	}
}

