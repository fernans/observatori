package
{
	import flash.display.Bitmap;
	import flash.display.Loader;
	import flash.display.Sprite;
	import flash.display.StageAlign;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.events.Event;
	import flash.events.IOErrorEvent;
	import flash.events.MouseEvent;
	import flash.filters.*;
	import flash.geom.Rectangle;
	import flash.net.URLRequest;
	import flash.system.LoaderContext;
	import flash.text.Font;
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;
	import flash.text.TextFieldType;
	import flash.text.TextFormat;
	import flash.text.TextFormatAlign;
	import flash.ui.Mouse;
	import flash.utils.getTimer;
	

	//[SWF(width="1920", height="1080")] //1920x1080 --> 1280x768
	[SWF(width="1280", height="720")] //1920x1080 --> 1280x768
	public class Deshielo extends Sprite
	{
		
		[Embed(source="/GFM_____.pfb", fontName = "myFont", mimeType = "application/x-font", fontWeight="normal", fontStyle="normal", 
		unicodeRange='U+0020-U+007A,U+0041-U+0059,U+0030-U+0039,U+002C,U+003A,U+00F1,U+003B,U+002E,U+00E0,U+00E8,U+00F2,U+00E1,U+00E9,U+00ED,U+00F3,U+00FA',
		advancedAntiAliasing="true", embedAsCFF="false")]public var myFont:String;  
		
		private static const STAGEHEIGHT:Number =  1080;
		private static const SLIDERXVALUE:Number = 915;//(1920/2) => 960; 960 - 45 = 915
		
		//Videos string path
		private static const VIDEO0:String = "screenSaver.swf";
		private static const VIDEO1:String = "info_Deshielo_ES.flv";
		private static const VIDEO2:String = "info_Deshielo_VC.flv";
		private static const VIDEO3:String = "hotspot.flv";
		
		//Images string path
		private static const ES_FLAG:String = "00_SP.png";
		private static const ES_FLAG_PRESS:String = "01_SP_Press.png";
		private static const VC_FLAG:String = "02_VC.png";
		private static const VC_FLAG_PRESS:String = "03_VC_Press.png";
		private static const SKIP:String = "04_Skip.png";
		private static const SKIP_PRESS:String = "05_Skip_Press.png";
		private static const HOTSPOT:String = "06_HotSpot.png";
		private static const HOTSPOT_PRESS:String = "07_HotSpot_Press.png";
		private static const CLOSE:String = "08_Close.png";
		private static const CLOSE_PRESS:String = "09_Close_Press.png";
		private static const SLIDER:String = "10_Slider.png";
		private static const RESET:String = "11_Reset.png";
		private static const RESET_PRESS:String = "12_Reset_Press.png";
		
		//Background images
		private static const BCK_LANG:String = "13_back_lang.jpg";
		private static const BCK_COAST1:String = "14_back_coast1.jpg";
		private static const BCK_COAST2:String = "15_back_coast2.jpg";
		private static const BCK_COAST3:String = "16_back_coast3.jpg";
		private static const BCK_COAST4:String = "17_back_coast4.jpg";
		private static const BCK_COAST5:String = "18_back_coast5.jpg";
		private static const INFO1ES:String = "19_info1_es.jpg";
		private static const INFO2ES:String = "20_info2_es.jpg";
		private static const INFO3ES:String = "21_info3_es.jpg";
		private static const INFO4ES:String = "22_info4_es.jpg";
		private static const INFO5ES:String = "23_info5_es.jpg";
		private static const INFO1VC:String = "24_info1_vc.jpg";
		private static const INFO2VC:String = "25_info2_vc.jpg";
		private static const INFO3VC:String = "26_info3_vc.jpg";
		private static const INFO4VC:String = "27_info4_vc.jpg";
		private static const INFO5VC:String = "28_info5_vc.jpg";
		private static const INTROES:String = "29_intro_es.jpg";
		private static const INTROVC:String = "30_intro_vc.jpg";

		//The loaders of the looped videos
		private var screensaverVideo:Loader = new Loader();
		
		//The FLV player for the non looped videos
		public var player:FlvPlayer = new FlvPlayer(1920, 1080);
		public var player2:FlvPlayer = new FlvPlayer(1920, 1080);
		public var player3:FlvPlayer = new FlvPlayer(100, 100);
		
		//Bitmap images
		public var backLANGUAGE:Sprite = new Sprite();
		public var backCOAST1:Sprite = new Sprite();
		public var backCOAST2:Sprite = new Sprite();
		public var backCOAST3:Sprite = new Sprite();
		public var backCOAST4:Sprite = new Sprite();
		public var backCOAST5:Sprite = new Sprite();
		public var SP_Image:Sprite = new Sprite();
		public var SP_Image_Press:Sprite = new Sprite();
		public var VC_Image:Sprite = new Sprite();
		public var VC_Image_Press:Sprite = new Sprite();
		public var skip_Image:Sprite = new Sprite();
		public var skip_Image_Press:Sprite = new Sprite();
		public var hotspot_Image:Sprite = new Sprite();
		public var hotspot_Image_Press:Sprite = new Sprite();
		public var slider_Image:Sprite = new Sprite();
		public var info1es:Sprite = new Sprite();
		public var info2es:Sprite = new Sprite();
		public var info3es:Sprite = new Sprite();
		public var info4es:Sprite = new Sprite();
		public var info5es:Sprite = new Sprite();
		public var info1vc:Sprite = new Sprite();
		public var info2vc:Sprite = new Sprite();
		public var info3vc:Sprite = new Sprite();
		public var info4vc:Sprite = new Sprite();
		public var info5vc:Sprite = new Sprite();
		public var close_Image_Press:Sprite = new Sprite();
		public var close_Image:Sprite = new Sprite();
		public var reset_Image:Sprite = new Sprite();
		public var reset_Image_Press:Sprite = new Sprite();
		public var intro1es:Sprite = new Sprite()
		public var intro1vc:Sprite = new Sprite()
		
		//Page Fields texts
		public var yearTextField:TextField = new TextField();
		public var levelTextField:TextField = new TextField();
		
		//Text format for the textfields
		public var textFormat1:TextFormat = new TextFormat("myFont", 23);
			
		//Hold the current image path readed
		private var path:String = new String();
		
		//Contains a list of all image's paths 
		private var pathArray:Array = new Array();
		
		//Contains all the image loaded as sprites sorted by name
		private var ArraySprites:Array = new Array();
		
		//Mouse state
		private var _mouseClicked:Boolean = false;
		
		//The language selected
		public var lang_selected:Number = 0;// 0 for spanish, 1 for valencian

		//The current active state in the FMS
		private var state:Number = 0;// 5 states: 0 to 4
		
		//Only calls the state change once inside the main loop
		private var firstCallState:Boolean = true;
		
		//Only calls the state change once inside the main loop
		private var close:Boolean = false;
		
		//Number of images loaded
		private var NumImages:Number = 0;
		
		//Previous time, for running the scrensaver on idle
		private var prevTime:int = 0;
		
		//True if the hotspot can be clicked
		private var canClickHot:Boolean = false;
		
		private var canMoveSlider:Boolean = true;
		
		private var selectedInfo:Number = -1;
		
		private var info1canRead:Boolean = true;
		private var info2canRead:Boolean = true;
		private var info3canRead:Boolean = true;
		private var info4canRead:Boolean = true;
		private var info5canRead:Boolean = true;
		
		private var percenSlider:Number = 0;
		private var range:Number = 0;
		
		// Screensaver delay
		private static const screenTime:Number = 300000;
		
		
		public function Deshielo()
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
			
			this.scaleX=(1280/1920);
			this.scaleY=(720/1080);
			
			//Mouse hide
			Mouse.hide();
			
			//Background app image settings: initial pos, scale, alpha
			backgroundImagesSetup();
			
			//Sprites settings: initial pos, scale, alpha
			regularImagesSetup();
			
			//Videos settings: initial pos, scale, alpha
			videosSetup();
			
			//Texfields setup: initial pos, text,
			texfieldsSetup();
			
			//Get all the images's path into a path's array
			setAssetsPaths();
			
			//Load all the images passed as elements in an array of URIs
			loadSprites(pathArray);	
			
			//Add the backgrounds images
			addChild(backLANGUAGE);
			addChild(backCOAST1);
			addChild(backCOAST2);
			addChild(backCOAST3);
			addChild(backCOAST4);
			addChild(backCOAST5);
			addChild(info1es);
			addChild(info2es);
			addChild(info3es);
			addChild(info4es);
			addChild(info5es);
			addChild(info1vc);
			addChild(info2vc);
			addChild(info3vc);
			addChild(info4vc);
			addChild(info5vc);
			addChild(intro1es);
			addChild(intro1vc);

			//Add the videos
			addChild(screensaverVideo);
			addChild(player);
			addChild(player2);
			addChild(player3);
			
			//Add all the graphical elements to the display list
			addChild(SP_Image);
			addChild(VC_Image);
			addChild(SP_Image_Press);
			addChild(VC_Image_Press);
			addChild(skip_Image);
			addChild(skip_Image_Press);
			addChild(hotspot_Image);
			addChild(hotspot_Image_Press);
			addChild(close_Image);
			addChild(close_Image_Press);
			addChild(slider_Image);
			addChild(reset_Image);
			addChild(reset_Image_Press);
	
			//Add the texfields
			addChild(yearTextField);
			addChild(levelTextField);
			
			stage.addEventListener(Event.ENTER_FRAME, enterFrameHandler);
			stage.addEventListener(MouseEvent.MOUSE_UP, onMouseUpHandler);
			stage.addEventListener(MouseEvent.MOUSE_DOWN, onMouseDownHandler);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, onMouseMove);
			
			prevTime = getTimer();
		}
		
		// App entry point
		private function init(e:Event = null):void 
		{
			removeEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		
		//FINITE MACHINE STATE MAIN LOOP
		private function enterFrameHandler(event:Event):void
		{
			//Get Timer
			var currTime:int = getTimer();
			if((currTime - prevTime > screenTime) && (state != 0))
			{
				firstCallState = true;
				state = 0;
			}
			
			if ( (state == 0) || (state == 1) || (state == 2) || (state == 3) || (state == 4) || (state == 5))
			{
				//Screensaver
				if(state == 0)
				{
					if(firstCallState)
					{
						resetSlider();
						hideAllMedia();
						//If the players were running they will be stoped
						player.stop();					
						player2.stop(); 
						player3.stop();
						removeStageMediaListeners();
						screensaverVideo.scaleX=1/this.scaleX; // mantener original (1280x720)
						screensaverVideo.scaleY=1/this.scaleY;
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
						removeStageMediaListeners();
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
				
				//Intro video
				if(state == 2)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();
						skip_Image.visible = true;
						skip_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedSkip);
						skip_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedSkip);
						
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
				
				//Initial info
				if(state == 3)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();
						
						close_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedCloseIntro);
						close_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedCloseIntro);
						showIntroInfo();
						firstCallState = false;
					}
				}
				
				//Slider movement
				if(state == 4)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();
						yearTextField.visible = true;
						levelTextField.visible = true;
						slider_Image.visible = true;
						reset_Image.visible = true;
						reset_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
						reset_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedReset);
						hotspot_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedHotSpot);
						hotspot_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedHotSpot);
						startSlider();
	
						if(close)
						{
							close = false;
						}
						else
						{
							slider_Image.y = 0;
							backCOAST1.alpha = 1;
							backCOAST2.alpha = 0;
							backCOAST3.alpha = 0;
							backCOAST4.alpha = 0;
							backCOAST5.alpha = 0;
						}
							
						firstCallState = false;
					}
					
					calculate();
					blendBackground();
					updateHUD();
					
				}
				//Hot spot Info
				if(state == 5)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();
						close_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedClose);
						close_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedClose);
						showHotSpotInfo();
						firstCallState = false;
					}
				}
				
			}
			else
			{
				trace("Bad stage transition")
			}
		}
		
		
		private function calculate():void
		{
			range = STAGEHEIGHT - slider_Image.height;
			if(range != 0)
			{
				percenSlider = (slider_Image.y / range);
			}
			else
			{
				percenSlider = 0;
			}
				
		}

		//Set all the stage for the slider first show
		private function startSlider():void
		{	
			backCOAST1.visible = true;
			backCOAST2.visible = true;
			backCOAST3.visible = true;
			backCOAST4.visible = true;
			backCOAST5.visible = true;
			
			slider_Image.addEventListener(MouseEvent.MOUSE_DOWN, initDrag);
			slider_Image.addEventListener(MouseEvent.MOUSE_UP, terminateDrag);
			stage.addEventListener(MouseEvent.MOUSE_UP, terminateDrag);
		}
		
		public function hideAllMedia():void
		{
			//Background images
			backLANGUAGE.visible = false;
			backCOAST1.visible = false;
			backCOAST2.visible = false;
			backCOAST3.visible = false;
			backCOAST4.visible = false;
			backCOAST5.visible = false;
			
			//application images
			SP_Image.visible = false;
			VC_Image.visible = false;
			SP_Image_Press.visible = false;
			VC_Image_Press.visible = false;
			skip_Image.visible = false;
			skip_Image_Press.visible = false;
			hotspot_Image.visible = false;
			hotspot_Image_Press.visible = false;
			slider_Image.visible = false;
			info1es.visible = false;
			info2es.visible = false;
			info3es.visible = false;
			info4es.visible = false;
			info5es.visible = false;
			info1vc.visible = false;
			info2vc.visible = false;
			info3vc.visible = false;
			info4vc.visible = false;
			info5vc.visible = false;
			close_Image.visible = false;
			close_Image_Press.visible = false;
			reset_Image.visible = false;
			reset_Image_Press.visible = false;
			intro1es.visible = false;
			intro1vc.visible = false;
			
			//videos
			screensaverVideo.visible = false;
			player.visible = false;
			player2.visible = false;
			player3.visible = false;
			
			//textfields
			yearTextField.visible = false;
			levelTextField.visible = false;
		}
		
		
		public function removeStageMediaListeners():void
		{			
			SP_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedEs);
			SP_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedEs);
			
			VC_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedVc);
			VC_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedVc);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkip);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkip);
			
			slider_Image.removeEventListener(MouseEvent.MOUSE_DOWN, initDrag);
			slider_Image.removeEventListener(MouseEvent.MOUSE_UP, terminateDrag);
			
			stage.removeEventListener(MouseEvent.MOUSE_UP, terminateDrag);
			
			slider_Image.removeEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
			stage.removeEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
			
			close_Image_Press.removeEventListener(MouseEvent.MOUSE_DOWN, pressedClose);
			close_Image.removeEventListener(MouseEvent.MOUSE_UP, releasedClose);
			
			close_Image_Press.removeEventListener(MouseEvent.MOUSE_DOWN, pressedCloseIntro);
			close_Image.removeEventListener(MouseEvent.MOUSE_UP, releasedCloseIntro);
			
			hotspot_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedHotSpot);
			hotspot_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedHotSpot);
			
			reset_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
			reset_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedReset);
			
			screensaverVideo.removeEventListener(MouseEvent.CLICK, clickScrSaver);
		}
		 
		//LOAD HANDLERS
		
		//Load the background image only once
		private function onLoadBck(e:Event = null):void 
		{
			//Remove old listeners
			e.target.removeEventListener(Event.COMPLETE, onLoadBck);
		}
	
		//MOUSE HANDLERS

		//Report activity on move in order to delay the screensaver startup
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
		
		private function pressedSkip(event:MouseEvent):void 
		{
			skip_Image_Press.visible = true;
			skip_Image.visible = false;
		}
		
		private function releasedSkip(event:MouseEvent):void 
		{
			skip_Image.visible = true;
			skip_Image_Press.visible = false;
			player.stop();
			player2.stop();
			firstCallState = true;
			state = 4;  // 3=initial info (skip) ... go directly to slider
		}
		
		private final function initDrag(e:MouseEvent):void
		{
			slider_Image.startDrag(false, new Rectangle(SLIDERXVALUE, 0, 0, STAGEHEIGHT - slider_Image.height));
			slider_Image.addEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
		}
		
		private final function onSliderMove(e:MouseEvent):void
		{	
			var myGlow:GlowFilter = new GlowFilter();
			myGlow.inner = true;
			myGlow.color = 0x111111;
			myGlow.blurX = 20;
			myGlow.blurY = 20;
		
			if(canMoveSlider)
			{
				slider_Image.filters = [myGlow];
				placeHotspot();
			}
			else
			{
				slider_Image.stopDrag();
			}
		}
		
		private final function terminateDrag(e:MouseEvent):void
		{
			slider_Image.stopDrag();
			slider_Image.removeEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
			stage.removeEventListener(MouseEvent.MOUSE_MOVE, onSliderMove);
		}
		
		private function pressedHotSpot(e:MouseEvent):void
		{
			hotspot_Image_Press.visible = true;
			hotspot_Image.visible = false;
		}
		
		private function releasedHotSpot(e:MouseEvent):void
		{
			hotspot_Image.visible = true;
			hotspot_Image_Press.visible = false;
			
			yearTextField.visible = false;
			levelTextField.visible = false;
			
			firstCallState = true;
			state = 5;
		}
		
		private function pressedCloseIntro(e:MouseEvent):void
		{
			close_Image_Press.visible = true;
			close_Image.visible = false;
		}
		
		private function releasedCloseIntro(e:MouseEvent):void
		{
			close_Image.visible = true;
			close_Image_Press.visible = false;
			firstCallState = true;
			state = 4;
		}
		
		private function pressedClose(e:MouseEvent):void
		{
			close_Image_Press.visible = true;
			close_Image.visible = false;
		}
		
		private function releasedClose(e:MouseEvent):void
		{
			close_Image.visible = true;
			close_Image_Press.visible = false;
			
			yearTextField.visible = true;
			levelTextField.visible = true;
			
			if(selectedInfo == 1)
			{
				info1canRead = false;
			}
			
			if(selectedInfo == 2)
			{
				info2canRead = false;
			}
			
			if(selectedInfo == 3)
			{
				info3canRead = false;
			}
			
			if(selectedInfo == 4)
			{
				info4canRead = false;
			}
			
			if(selectedInfo == 5)
			{
				info5canRead = false;
			}
			
			slider_Image.filters = null;
			
			canMoveSlider = true;
			firstCallState = true;
			close = true;
			state = 4;
		}
		
		private function pressedReset(e:MouseEvent):void
		{
			reset_Image_Press.visible = true;
			reset_Image.visible = false;
		}
		
		private function releasedReset(e:MouseEvent):void
		{
			reset_Image.visible = true;
			reset_Image_Press.visible = false;
			slider_Image.filters = null;
			resetSlider();
			state = 1;
			firstCallState = true;
		}
		
		//Show the initial intro message in the slider stage
		private function showIntroInfo():void
		{
			close_Image.visible = true;
			
			if(lang_selected == 0)
			{
				intro1es.visible = true;
			}
			if(lang_selected == 1)
			{
				intro1vc.visible = true;
			}
			state = 4;
		}
		
		//Shows the info panel when a hotspot is clicked
		private function showHotSpotInfo():void
		{
			close_Image.visible = true;
			
			if(selectedInfo == 1)
			{
				if(lang_selected == 0)
				{
					info1es.visible = true;
				}
				if(lang_selected == 1)
				{
					info1vc.visible = true;
				}
			}
			
			if(selectedInfo == 2)
			{
				if(lang_selected == 0)
				{
					info2es.visible = true;
				}
				if(lang_selected == 1)
				{
					info2vc.visible = true;
				}
			}
			
			if(selectedInfo == 3)
			{
				if(lang_selected == 0)
				{
					info3es.visible = true;
				}
				if(lang_selected == 1)
				{
					info3vc.visible = true;
				}
			}
			
			if(selectedInfo == 4)
			{
				if(lang_selected == 0)
				{
					info4es.visible = true;
				}
				if(lang_selected == 1)
				{
					info4vc.visible = true;
				}
			}
			
			if(selectedInfo == 5)
			{
				if(lang_selected == 0)
				{
					info5es.visible = true;
				}
				if(lang_selected == 1)
				{
					info5vc.visible = true;
				}
			}
		}
		
		// Internal functions
		
		//Reset the slider and all the visual item to the initial position
		private function resetSlider():void
		{
			
			slider_Image.x = SLIDERXVALUE;
			slider_Image.y = 0;
			
			selectedInfo = -1;
			canMoveSlider = true;
			
			backCOAST1.visible = true;
			backCOAST2.visible = true;
			backCOAST3.visible = true;
			backCOAST4.visible = true;
			backCOAST5.visible = true;
			
			backCOAST1.alpha = 1;
			backCOAST2.alpha = 0;
			backCOAST3.alpha = 0;
			backCOAST4.alpha = 0;
			backCOAST5.alpha = 0;
			
			info1canRead = true;
			info2canRead = true;
			info3canRead = true;
			info4canRead = true;
			info5canRead = true;
	
			hotspot_Image.visible = false;
			hotspot_Image_Press.visible = false;
		}

		private function get2Decimal(val:Number):String
		{
			var valInt:String = "";
			var valDec:String = "";
			var valStr:String = "";
			var out:String = "";
			
			//Set fixed 2 decimals
			if(val == 0)
			{
				out = "0.00"
			}
			else
			{
				valStr = val.toString(10);
				var dec:Number = valStr.indexOf(".");
				
				if( (dec) == -1 )
				{
					out = valStr + ".00";
				}
				else 
				{
					valInt = valStr.substr(0, dec);		
					valDec = valStr.substr(dec+1, 2);	
					if(valDec.length == 1)
					{
						valDec = valDec + "0";
					}
					out = valInt + "." + valDec;
				}
			}
			return out;
		}
		
		
		//Update the textfields content acordinf to the slider position
		private function updateHUD():void
		{
			var level_es:String = " Retroceso nivel de playa: ";
			var level_vc:String = " Retrocés nivell de platja: ";
			var year_es:String = " Fecha: ";
			var year_vc:String = " Data: ";
			var year:Number = 0;
			var level:Number = 0;
			var levelStr:String = "";

			
			year = 2012 + Math.floor(slider_Image.y / 26);
			level = slider_Image.y / 66;
			
			levelStr = get2Decimal(level);

			if(lang_selected == 0)
			{
				yearTextField.text =  year_es + year;
				levelTextField.text = level_es + levelStr + "m";
			}
			
			if(lang_selected == 1)
			{
				yearTextField.text =  year_vc + year;
				levelTextField.text = level_vc + levelStr + "m";
			}
			
			//2012 (inclusive) year 1, 2050 (inclusive) year 38 year range
			//2012 - 2050  => 15 cm level range
			//stage withd (1920) - slider withd (90) = 1830 
			//1830 / 38 = 48,15 ~= 48
			//1830 / 122 = 15
			//-------------------------------------------------------------------------------
			//1080 stage height - slider height (90) = 990
			//990 / 38 = ~ 26
			//990 / 66 = 15
			
		}
		
		//Places, shows and runs a hotspot item on the stage depending on the slider position
		private function placeHotspot():void
		{
			var myBlur:BlurFilter = new BlurFilter();
			myBlur.quality = 3;
			myBlur.blurX = 10;
			myBlur.blurY = 10;

			
			if( (percenSlider >= 0.1) && (info1canRead))
			{
				//Set hospot #1 position
				hotspot_Image.x = 1188;
				hotspot_Image.y = 414;
				hotspot_Image_Press.x = 1188;
				hotspot_Image_Press.y = 414;
				player3.x = 1188;
				player3.y = 414;
				player3.visible = true;
				player3.play();
				selectedInfo = 1;
				canMoveSlider = false;
				slider_Image.filters = [myBlur];
			}
			
			else if( (percenSlider >= 0.3) && (info2canRead) )
			{
				//Set hospot #2 position
				hotspot_Image.x = 1149;
				hotspot_Image.y = 260;
				hotspot_Image_Press.x = 1149;
				hotspot_Image_Press.y = 260;
				player3.x = 1149;
				player3.y = 260;
				player3.visible = true;
				player3.play();
				selectedInfo = 2;
				canMoveSlider = false;
				slider_Image.filters = [myBlur];
			}
			
			else if( (percenSlider >= 0.5) && (info3canRead))
			{
				//Set hospot #3 position
				hotspot_Image.x = 310;
				hotspot_Image.y = 548;
				hotspot_Image_Press.x = 310;
				hotspot_Image_Press.y = 548;
				player3.x = 310;
				player3.y = 548;
				player3.visible = true;
				player3.play();
				selectedInfo = 3;
				canMoveSlider = false;
				slider_Image.filters = [myBlur];
			}
			
			else if( (percenSlider >= 0.7) && (info4canRead))
			{
				//Set hospot #4 position
				hotspot_Image.x = 696;
				hotspot_Image.y = 446;
				hotspot_Image_Press.x = 696;
				hotspot_Image_Press.y = 446;
				player3.x = 696;
				player3.y = 446;
				player3.visible = true;
				player3.play();
				selectedInfo = 4;
				canMoveSlider = false;
				slider_Image.filters = [myBlur];
			}
			
			else if( (percenSlider >= 0.99) && (info5canRead))
			{
				//Set hospot #5 position
				hotspot_Image.x = 396;
				hotspot_Image.y = 306;
				hotspot_Image_Press.x = 396;
				hotspot_Image_Press.y = 306;
				player3.x = 396;
				player3.y = 306;
				player3.visible = true;
				player3.play();
				selectedInfo = 5;
				canMoveSlider = false;
				slider_Image.filters = [myBlur];
			}
			else
			{
				hotspot_Image.visible = false;
				selectedInfo = -1;
				canMoveSlider = true;
			}
			
		}
		
		//Blends the differents backgrounds of the scece depending on the slider position
		private function blendBackground():void
		{
			var diff:Number = 0;

			backCOAST1.visible = true;
			backCOAST2.visible = true;
			backCOAST3.visible = true;
			backCOAST4.visible = true;
			backCOAST5.visible = true;
			backCOAST1.alpha = 1;
			backCOAST2.alpha = 0;
			backCOAST3.alpha = 0;
			backCOAST4.alpha = 0;
			backCOAST5.alpha = 0;
			
			if( (percenSlider > 0.0) && (percenSlider <= 0.2) )
			{	
				backCOAST1.alpha = 1;
			}
			
			if( (percenSlider > 0.2) && (percenSlider < 0.4) )
			{	
				diff = (0.4 - percenSlider)/0.2;
				
				backCOAST1.alpha = diff;
				backCOAST2.alpha = 1;
				backCOAST3.alpha = 0;
				backCOAST4.alpha = 0;
				backCOAST5.alpha = 0;
			}
			
			if( (percenSlider >= 0.4) && (percenSlider < 0.6) )
			{	
				diff = (0.6 - percenSlider)/0.2;
				
				backCOAST1.alpha = 0;
				backCOAST2.alpha = diff;
				backCOAST3.alpha = 1;
				backCOAST4.alpha = 0;
				backCOAST5.alpha = 0;
			}
			
			if( (percenSlider >= 0.6) && (percenSlider < 0.8) )
			{	
				diff = (0.8 - percenSlider)/0.2;
				
				backCOAST1.alpha = 0;
				backCOAST2.alpha = 0;
				backCOAST3.alpha = diff;
				backCOAST4.alpha = 1;
				backCOAST5.alpha = 0;
			}
			
			if( (percenSlider >= 0.8) && (percenSlider <= 1.0) )
			{	
				diff = (1.0 - percenSlider)/0.2;
				
				backCOAST1.alpha = 0;
				backCOAST2.alpha = 0;
				backCOAST3.alpha = 0;
				backCOAST4.alpha = diff;
				backCOAST5.alpha = 1;
			}
		}

		//FLV Player Handler close on end for the info video
		public function videoEnd(event:Event):void
		{
			player.stop();
			player2.stop();
			firstCallState = true;
			state = 4;  // goes directly to slider // old value "state=3"
		}
		
		//FLV Player Handler close on end for the hotspot animation when it appears
		public function videoHotEnd(event:Event):void
		{
			player3.stop();
			player3.visible = false;
			hotspot_Image.visible = true;
		}

		// --- AUX IMAGE LOAD FUNCTIONS ---
		
		//Puts all the images path in a array
		public function setAssetsPaths():void
		{
			//Spanish flag image
			path = ES_FLAG;
			pathArray.push(path);
			//Valencian  flag image
			path = VC_FLAG;
			pathArray.push(path);
			//Spanish flag image pressed
			path = ES_FLAG_PRESS;
			pathArray.push(path);
			//Valencian  flag image pressed
			path = VC_FLAG_PRESS;
			pathArray.push(path);
			//Skip video image
			path = SKIP;
			pathArray.push(path);
			//Skip video image
			path = SKIP_PRESS;
			pathArray.push(path);
			
			path = HOTSPOT;
			pathArray.push(path);
			
			path = HOTSPOT_PRESS;
			pathArray.push(path);
			
			path = CLOSE;
			pathArray.push(path);
			
			path = CLOSE_PRESS;
			pathArray.push(path);
			
			path = SLIDER;
			pathArray.push(path);
			
			path = BCK_LANG;
			pathArray.push(path);
			
			path = BCK_COAST1;
			pathArray.push(path);
			
			path = BCK_COAST2;
			pathArray.push(path);
			
			path = BCK_COAST3;
			pathArray.push(path);
			
			path = BCK_COAST4;
			pathArray.push(path);
			
			path = BCK_COAST5;
			pathArray.push(path);
			
			path = INFO1ES;
			pathArray.push(path);
			
			path = INFO2ES;
			pathArray.push(path);
			
			path = INFO3ES;
			pathArray.push(path);
			
			path = INFO4ES;
			pathArray.push(path);
			
			path = INFO5ES;
			pathArray.push(path);
			
			path = INFO1VC;
			pathArray.push(path);
			
			path = INFO2VC;
			pathArray.push(path);
			
			path = INFO3VC;
			pathArray.push(path);
			
			path = INFO4VC;
			pathArray.push(path);
			
			path = INFO5VC;
			pathArray.push(path);
			
			path = RESET;
			pathArray.push(path);
			
			path = RESET_PRESS;
			pathArray.push(path);
			
			path = INTROES
			pathArray.push(path);
			
			path = INTROVC
			pathArray.push(path);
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
			(e.target.content as Bitmap).smoothing=true;
			
			//We need to know the name because the images are loaded without any order
			var nameImg:String = e.target.url;
			
			sprite.name = getNamefromPath(nameImg);// app:/1_agua.jpg -> 1_agua
			ArraySprites.push(sprite);
			NumImages++;
			
			if(NumImages == pathArray.length)
			{
				//Clean the actual image contained in the sprite otherwise there is another image in a lower layer that can be shown
				if(ArraySprites != null)
				{
					ArraySprites.sortOn("name");
				}
				
				if(SP_Image.numChildren > 0)
				{
					SP_Image.removeChildAt(0);
				}
				SP_Image.addChild(ArraySprites[0]);
				
				if(SP_Image_Press.numChildren > 0)
				{
					SP_Image_Press.removeChildAt(0);
				}
				SP_Image_Press.addChild(ArraySprites[1]);
				
				if(VC_Image.numChildren > 0)
				{
					VC_Image.removeChildAt(0);
				}
				VC_Image.addChild(ArraySprites[2]);
				
				if(VC_Image_Press.numChildren > 0)
				{
					VC_Image_Press.removeChildAt(0);
				}
				VC_Image_Press.addChild(ArraySprites[3]);
	
				if(skip_Image.numChildren > 0)
				{
					skip_Image.removeChildAt(0);
				}
				skip_Image.addChild(ArraySprites[4]);
				
				if(skip_Image_Press.numChildren > 0)
				{
					skip_Image_Press.removeChildAt(0);
				}
				skip_Image_Press.addChild(ArraySprites[5]);
				
				if(hotspot_Image.numChildren > 0)
				{
					hotspot_Image.removeChildAt(0);
				}
				hotspot_Image.addChild(ArraySprites[6]);
				
				if(hotspot_Image_Press.numChildren > 0)
				{
					hotspot_Image_Press.removeChildAt(0);
				}
				hotspot_Image_Press.addChild(ArraySprites[7]);
				
				if(close_Image.numChildren > 0)
				{
					close_Image.removeChildAt(0);
				}
				close_Image.addChild(ArraySprites[8]);
				
				if(close_Image_Press.numChildren > 0)
				{
					close_Image_Press.removeChildAt(0);
				}
				close_Image_Press.addChild(ArraySprites[9]);
				
				if(slider_Image.numChildren > 0)
				{
					slider_Image.removeChildAt(0);
				}
				slider_Image.addChild(ArraySprites[10]);
				
				if(reset_Image.numChildren > 0)
				{
					reset_Image.removeChildAt(0);
				}
				reset_Image.addChild(ArraySprites[11]);
				
				if(reset_Image_Press.numChildren > 0)
				{
					reset_Image_Press.removeChildAt(0);
				}
				reset_Image_Press.addChild(ArraySprites[12]);
							
				if(backLANGUAGE.numChildren > 0)
				{
					backLANGUAGE.removeChildAt(0);
				}
				backLANGUAGE.addChild(ArraySprites[13]);
				
				if(backCOAST1.numChildren > 0)
				{
					backCOAST1.removeChildAt(0);
				}
				backCOAST1.addChild(ArraySprites[14]);
				
				if(backCOAST2.numChildren > 0)
				{
					backCOAST2.removeChildAt(0);
				}
				backCOAST2.addChild(ArraySprites[15]);
				
				if(backCOAST3.numChildren > 0)
				{
					backCOAST3.removeChildAt(0);
				}
				backCOAST3.addChild(ArraySprites[16]);
				
				if(backCOAST4.numChildren > 0)
				{
					backCOAST4.removeChildAt(0);
				}
				backCOAST4.addChild(ArraySprites[17]);
				
				if(backCOAST5.numChildren > 0)
				{
					backCOAST5.removeChildAt(0);
				}
				backCOAST5.addChild(ArraySprites[18]);
				
				if(info1es.numChildren > 0)
				{
					info1es.removeChildAt(0);
				}
				info1es.addChild(ArraySprites[19]);
				
				if(info2es.numChildren > 0)
				{
					info2es.removeChildAt(0);
				}
				info2es.addChild(ArraySprites[20]);
				
				if(info3es.numChildren > 0)
				{
					info3es.removeChildAt(0);
				}
				info3es.addChild(ArraySprites[21]);
				
				if(info4es.numChildren > 0)
				{
					info4es.removeChildAt(0);
				}
				info4es.addChild(ArraySprites[22]);
				
				if(info5es.numChildren > 0)
				{
					info5es.removeChildAt(0);
				}
				info5es.addChild(ArraySprites[23]);
				
				if(info1vc.numChildren > 0)
				{
					info1vc.removeChildAt(0);
				}
				info1vc.addChild(ArraySprites[24]);
				
				if(info2vc.numChildren > 0)
				{
					info2vc.removeChildAt(0);
				}
				info2vc.addChild(ArraySprites[25]);
				
				if(info3vc.numChildren > 0)
				{
					info3vc.removeChildAt(0);
				}
				info3vc.addChild(ArraySprites[26]);
				
				if(info4vc.numChildren > 0)
				{
					info4vc.removeChildAt(0);
				}
				info4vc.addChild(ArraySprites[27]);
				
				if(info5vc.numChildren > 0)
				{
					info5vc.removeChildAt(0);
				}
				info5vc.addChild(ArraySprites[28]);
				
				if(intro1es.numChildren > 0)
				{
					intro1es.removeChildAt(0);
				}
				intro1es.addChild(ArraySprites[29]);
				
				if(intro1vc.numChildren > 0)
				{
					intro1vc.removeChildAt(0);
				}
				intro1vc.addChild(ArraySprites[30]);
				
			}
		} 
		
		//Get the file name from the url path name
		private function getNamefromPath(path:String):String
		{ 
			var out:String = "";
			out = path.substring(path.lastIndexOf("/")+1, path.lastIndexOf("."));
			return out;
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
			
			player3.setContentPath(VIDEO3);
			player3.addEventListener(FlvPlayer.END, videoHotEnd, false, 0, true);
			player3.x = 248;
			player3.y = 532;
			player3.visible = false;
		}
		
		// --- REGULAR IMAGES SETTINGS ---
		
		private function regularImagesSetup():void
		{
			SP_Image.x = 882;
			SP_Image.y = 241;
			SP_Image.alpha = 1;
			SP_Image.visible = false;

			SP_Image_Press.x = 882;
			SP_Image_Press.y = 241;
			SP_Image_Press.alpha = 1;
			SP_Image_Press.visible = false;
			
			VC_Image.x = 882;
			VC_Image.y = 659;
			VC_Image.alpha = 1;
			VC_Image.visible = false;
			
			VC_Image_Press.x = 882;
			VC_Image_Press.y = 659;
			VC_Image_Press.alpha = 1;
			VC_Image_Press.visible = false;

			//First Hotspot position, set as default hostpot initial position
			hotspot_Image.x = 1188;
			hotspot_Image.y = 414;
			hotspot_Image.alpha = 1;
			hotspot_Image.visible = false;
			
			hotspot_Image_Press.x = 1188;
			hotspot_Image_Press.y = 414;
			hotspot_Image_Press.alpha = 1;
			hotspot_Image_Press.visible = false;
			
			slider_Image.x = SLIDERXVALUE;
			slider_Image.y = 0;
			slider_Image.alpha = 1;
			slider_Image.visible = false;
			
			info1es.alpha = 1;
			info1es.visible = false;
			info1es.x = 0;
			info1es.y = 0;
			
			info2es.alpha = 1;
			info2es.visible = false;
			info2es.x = 0;
			info2es.y = 0;
			
			info3es.alpha = 1;
			info3es.visible = false;
			info3es.x = 0;
			info3es.y = 0;
			
			info4es.alpha = 1;
			info4es.visible = false;
			info4es.x = 0;
			info4es.y = 0;
			
			info5es.alpha = 1;
			info5es.visible = false;
			info5es.x = 0;
			info5es.y = 0;
			
			info1vc.alpha = 1;
			info1vc.visible = false;
			info1vc.x = 0;
			info1vc.y = 0;
			
			info2vc.alpha = 1;
			info2vc.visible = false;
			info2vc.x = 0;
			info2vc.y = 0;
			
			info3vc.alpha = 1;
			info3vc.visible = false;
			info3vc.x = 0;
			info3vc.y = 0;
			
			info4vc.alpha = 1;
			info4vc.visible = false;
			info4vc.x = 0;
			info4vc.y = 0;
			
			info5vc.alpha = 1;
			info5vc.visible = false;
			info5vc.x = 0;
			info5vc.y = 0;
			
			intro1es.alpha = 1;
			intro1es.visible = false;
			intro1es.x = 0;
			intro1es.y = 0;
			
			intro1vc.alpha = 1;
			intro1vc.visible = false;
			intro1vc.x = 0;
			intro1vc.y = 0;
			
			close_Image.x = 1293;
			close_Image.y = 977; 
			close_Image.alpha = 1;
			close_Image.visible = false;
			
			close_Image_Press.x = 1293;
			close_Image_Press.y = 977; 
			close_Image_Press.alpha = 1;
			close_Image_Press.visible = false;
			
			reset_Image.x = 1859;
			reset_Image.y = 1019;
			reset_Image.alpha = 1;
			reset_Image.visible = false;
			
			reset_Image_Press.x = 1859;
			reset_Image_Press.y = 1019;
			reset_Image_Press.alpha = 1;
			reset_Image_Press.visible = false;
			
			skip_Image.alpha = 1;
			skip_Image.visible = false;
			skip_Image.x = 38;
			skip_Image.y = 960;
			
			skip_Image_Press.alpha = 1;
			skip_Image_Press.visible = false;
			skip_Image_Press.x = 38;
			skip_Image_Press.y = 960;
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
			
			//Background web links image settings
			backCOAST1.x = 0;
			backCOAST1.y = 0; 
			backCOAST1.alpha = 1;
			backCOAST1.width = stage.height-1;
			backCOAST1.height = stage.width-1;
			backCOAST1.visible = false;
			
			backCOAST2.x = 0;
			backCOAST2.y = 0; 
			backCOAST2.alpha = 1;
			backCOAST2.width = stage.height-1;
			backCOAST2.height = stage.width-1;
			backCOAST2.visible = false;
			
			backCOAST3.x = 0;
			backCOAST3.y = 0; 
			backCOAST3.alpha = 1;
			backCOAST3.width = stage.height-1;
			backCOAST3.height = stage.width-1;
			backCOAST3.visible = false;
			
			backCOAST4.x = 0;
			backCOAST4.y = 0; 
			backCOAST4.alpha = 1;
			backCOAST4.width = stage.height-1;
			backCOAST4.height = stage.width-1;
			backCOAST4.visible = false;
			
			backCOAST5.x = 0;
			backCOAST5.y = 0; 
			backCOAST5.alpha = 1;
			backCOAST5.width = stage.height-1;
			backCOAST5.height = stage.width-1;
			backCOAST5.visible = false;
		}
		
		// --- TEXTFIELDS ---
		private function texfieldsSetup():void
		{
			yearTextField.x = 1023;
			yearTextField.y = 66;
			yearTextField.width = 12; 
			yearTextField.embedFonts = true; // very important to set
			yearTextField.autoSize = TextFieldAutoSize.LEFT;
			yearTextField.defaultTextFormat = textFormat1;
			yearTextField.visible = false;
			yearTextField.multiline = false;
			yearTextField.text = "";
			yearTextField.textColor = 0xFFFFFF;
			yearTextField.rotation = 90;
			
			levelTextField.x = 1050;
			levelTextField.y = 66;
			levelTextField.width = 40;
			levelTextField.embedFonts = true;
			levelTextField.autoSize = TextFieldAutoSize.LEFT;
			levelTextField.defaultTextFormat = textFormat1;
			levelTextField.visible = false;
			levelTextField.multiline = false;
			levelTextField.text = "";
			levelTextField.textColor = 0xFFFFFF;
			levelTextField.rotation = 90;
		}
	}
}

