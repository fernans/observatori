package
{
	import flash.display.Loader;
	import flash.display.Sprite;
	import flash.display.StageAlign;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.events.ErrorEvent;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.TimerEvent;
	import flash.html.HTMLLoader;
	import flash.net.URLRequest;
	import flash.system.LoaderContext;
	import flash.ui.Mouse;
	import flash.utils.Timer;
	import flash.utils.getTimer;

	[SWF( width="1280", height="1024")]
	public class Mediateca extends Sprite
	{
		//Images string path
		private static const ES_FLAG:String = "00_SP.png";
		private static const ES_FLAG_PRESS:String = "01_SP_Press.png";
		private static const VC_FLAG:String = "02_VC.png";
		private static const VC_FLAG_PRESS:String = "03_VC_Press.png";
		private static const LINK1_ES:String = "04_link1_es.png";
		private static const LINK2_ES:String = "05_link2_es.png";
		private static const LINK3_ES:String = "06_link3_es.png";
		private static const LINK4_ES:String = "07_link4_es.png";
		private static const LINK5_ES:String = "08_link5_es.png";
		private static const SKIP:String = "09_Skip.png";
		private static const SKIP_PRESS:String = "10_Skip_Press.png";
		private static const BCK:String = "11_previous.png";
		private static const FOR:String = "12_forward.png";
		private static const CLO:String = "13_home.png";
		private static const UP:String = "14_up.png";
		private static const RIG:String = "15_right.png";
		private static const DOW:String = "16_down.png";
		private static const LEF:String = "17_left.png";
		private static const BCK_PRESS:String = "18_previous_Press.png";
		private static const FOR_PRESS:String = "19_forward_Press.png";
		private static const CLO_PRESS:String = "20_home_Press.png";
		private static const UP_PRESS:String = "21_up_Press.png";
		private static const RIG_PRESS:String = "22_right_Press.png";
		private static const DOW_PRESS:String = "23_down_Press.png";
		private static const LEF_PRESS:String = "24_left_Press.png";
		private static const BCK_GHOST:String = "25_previousG.png";
		private static const NEXT_GHOST:String = "26_nextG.png";
		private static const BCK_LANG:String = "27_back_lang.jpg";
		private static const BCK_LINKS:String = "28_back_links.jpg";
		private static const BCK_WEB_ES:String = "29_back_web_es.jpg";
		private static const BCK_WEB_VC:String = "30_back_web_vc.jpg";
		private static const LINK1_VC:String = "31_link1_vc.png";
		private static const LINK2_VC:String = "32_link2_vc.png";
		private static const LINK3_VC:String = "33_link3_vc.png";
		private static const LINK4_VC:String = "34_link4_vc.png";
		private static const LINK5_VC:String = "35_link5_vc.png";
		private static const RESET:String = "36_Reset.png";
		private static const RESET_PRESS:String = "37_Reset_Press.png";
	
		//Videos string path
		private static const VIDEO1:String = "screenSaver.swf";
		private static const VIDEO2:String = "intro_mediateca_ES.flv";
		private static const VIDEO3:String = "intro_mediateca_VC.flv";
		private static const VIDEO4:String = "loading_ES.swf";
		private static const VIDEO5:String = "loading_VC.swf";
		
		//URL links 
		//private static const URL1:String = "http://www.www.www";
		private static const URL1:String = "http://europa.eu/legislation_summaries/environment/tackling_climate_change/l28060_es.htm";
		private static const URL2:String = "http://ec.europa.eu/climateaction/index_es.htm";
		private static const URL3:String = "http://www.marm.es/es/cambio-climatico/temas/default.aspx";
		private static const URL4:String = "http://www.cma.gva.es/web/indice.aspx?nodo=51051&idioma=C";
		private static const URL5:String = "http://www.valencia.es/";
		//private static const URL5:String = "http://www.dival.es/isum/Main?ISUM_ID=Left&ISUM_SCR=groupScr&ISUM_CIPH=ntnBCl!WtMjIsYMFRK4I6Q47eEo4jR6vVJlOnqxAYwk_";
		
		//Browser page size
		private static const BROWSERHEIGHT:Number = 984;
		private static const BROWSERWIDTH:Number = 834;
		
		// Screensaver delay
		private static const screenTime:Number = 300000;

		//The loaders of the looped videos
		private var screensaverVideo:Loader = new Loader();
		private var loading_video:Loader = new Loader();
		private var loading_video2:Loader = new Loader();
		
		//The FLV player for the non looped videos
		public var player:FlvPlayer = new FlvPlayer(1280, 1024);
		public var player2:FlvPlayer = new FlvPlayer(1280, 1024);

		//Bitmap images
		public var backLANGUAGE:Sprite = new Sprite();
		public var backLINKS:Sprite = new Sprite();
		public var backWEB_ES:Sprite = new Sprite();
		public var backWEB_VC:Sprite = new Sprite();
		
		public var SP_Image:Sprite = new Sprite();
		public var SP_Image_Press:Sprite = new Sprite();
		public var VC_Image:Sprite = new Sprite();
		public var VC_Image_Press:Sprite = new Sprite();
		public var lk1_Image_es:Sprite = new Sprite();
		public var lk2_Image_es:Sprite = new Sprite();
		public var lk3_Image_es:Sprite = new Sprite();
		public var lk4_Image_es:Sprite = new Sprite();
		public var lk5_Image_es:Sprite = new Sprite();
		public var skip_Image:Sprite = new Sprite();
		public var skip_Image_Press:Sprite = new Sprite();
		public var bck_Image:Sprite = new Sprite();
		public var for_Image:Sprite = new Sprite();
		public var close_Image:Sprite = new Sprite();
		public var up_Image:Sprite = new Sprite();
		public var rig_Image:Sprite = new Sprite();
		public var dow_Image:Sprite = new Sprite();
		public var lef_Image:Sprite = new Sprite();
		public var bck_Image_Press:Sprite = new Sprite();
		public var for_Image_Press:Sprite = new Sprite();
		public var close_Image_Press:Sprite = new Sprite();
		public var up_Image_Press:Sprite = new Sprite();
		public var rig_Image_Press:Sprite = new Sprite();
		public var dow_Image_Press:Sprite = new Sprite();
		public var lef_Image_Press:Sprite = new Sprite();
		public var bck_Image_Ghost:Sprite = new Sprite();
		public var for_Image_Ghost:Sprite = new Sprite();
		public var lk1_Image_vc:Sprite = new Sprite();
		public var lk2_Image_vc:Sprite = new Sprite();
		public var lk3_Image_vc:Sprite = new Sprite();
		public var lk4_Image_vc:Sprite = new Sprite();
		public var lk5_Image_vc:Sprite = new Sprite();
		public var reset_Image:Sprite = new Sprite();
		public var reset_Image_Press:Sprite = new Sprite();
				
		//Prevents acumuladed history travels
		public var myHistory1:Number = 1;
		public var myHistory2:Number = 1;
		public var myHistory3:Number = 1;
		public var myHistory4:Number = 1;
		public var myHistory5:Number = 1;
		
		//Prevents late web brower openings when home buttons had been presset, right after back or forward buttons
		public var canOpenHTML1:Boolean = true;
		public var canOpenHTML2:Boolean = true
		public var canOpenHTML3:Boolean = true
		public var canOpenHTML4:Boolean = true
		public var canOpenHTML5:Boolean = true
		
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
		private var state:Number = 0;// 4 states: 0 to 3
		
		//Only calls the state change once inside the main loop
		private var firstCallState:Boolean = true;
		
		//Number of images loaded
		private var NumImages:Number = 0;
		
		//Previous time, for running the scrensaver on idle
		private var prevTime:int = 0;
		
		private var currentBrower:Number = 0;
		
		private var request1:URLRequest = new URLRequest(URL1);
		private var request2:URLRequest = new URLRequest(URL2);
		private var request3:URLRequest = new URLRequest(URL3);
		private var request4:URLRequest = new URLRequest(URL4);
		private var request5:URLRequest = new URLRequest(URL5);
		
		private var html1:HTMLLoader = new HTMLLoader();
		private var html2:HTMLLoader = new HTMLLoader();
		private var html3:HTMLLoader = new HTMLLoader();
		private var html4:HTMLLoader = new HTMLLoader();
		private var html5:HTMLLoader = new HTMLLoader();
		
		private var timeout:Timer = new Timer(30000);
		
		//Scroll moving flag
		private var up:Boolean = false;
		private var down:Boolean = false;
		private var left:Boolean = false;
		private var right:Boolean = false;
		
		public function Mediateca()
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
			
			//Mouse hide
			Mouse.hide();
			
			//Background app image settings: initial pos, scale, alpha
			backgroundImagesSetup();
	
			//Sprites settings: initial pos, scale, alpha
			regularImagesSetup();
			
			//Videos settings: initial pos, scale, alpha
			videosSetup();
			
			//Browser settings
			browserSetup();

			//Add the backgrounds images
			addChild(backLANGUAGE);
			addChild(backLINKS);
			addChild(backWEB_ES);
			addChild(backWEB_VC);
			
			//Add the videos
			addChild(screensaverVideo);
			addChild(player);
			addChild(player2);
			addChild(loading_video);
			addChild(loading_video2);
			
			//Add the web browser
			addChild(html1);
			addChild(html2);
			addChild(html3);
			addChild(html4);
			addChild(html5);
			

			//Add all the graphical elements to the display list
			addChild(SP_Image);
			addChild(VC_Image);
			addChild(SP_Image_Press);
			addChild(VC_Image_Press);
			addChild(lk1_Image_es);
			addChild(lk2_Image_es);
			addChild(lk3_Image_es);
			addChild(lk4_Image_es);
			addChild(lk5_Image_es);
			addChild(lk1_Image_vc);
			addChild(lk2_Image_vc);
			addChild(lk3_Image_vc);
			addChild(lk4_Image_vc);
			addChild(lk5_Image_vc);
			addChild(skip_Image);
			addChild(skip_Image_Press);
			addChild(bck_Image);
			addChild(for_Image);
			addChild(close_Image);
			addChild(up_Image);
			addChild(rig_Image);
			addChild(dow_Image);
			addChild(lef_Image);
			addChild(bck_Image_Press);
			addChild(for_Image_Press);
			addChild(close_Image_Press);
			addChild(up_Image_Press);
			addChild(rig_Image_Press);
			addChild(dow_Image_Press);
			addChild(lef_Image_Press);
			addChild(bck_Image_Ghost);
			addChild(for_Image_Ghost);
			addChild(reset_Image);
			addChild(reset_Image_Press);
	
			//Get all the images's path into a path's array
			setAssetsPaths();

			//Load all the images passed as elements in an array of URIs
			loadSprites(pathArray);	
			
			stage.addEventListener(Event.ENTER_FRAME, enterFrameHandler);
			stage.addEventListener(MouseEvent.MOUSE_UP, onMouseUpHandler);
			stage.addEventListener(MouseEvent.MOUSE_DOWN, onMouseDownHandler);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, onMouseMove);
			prevTime = getTimer();
		}
		

		//FINITE MACHINE STATE MAIN LOOP
		private function enterFrameHandler(event:Event):void
		{
			// Get Time
			var currTime:int = getTimer();
			if((currTime - prevTime > screenTime) && (state!=0))
			{
				firstCallState = true;
				state = 0;
			}
			
			if ( (state == 0) || (state == 1) || (state == 2) || (state == 3) || (state == 4))
			{
				//ScreenSaver
				if(state == 0)
				{
					if(firstCallState)
					{
						Close(); state=0;
						hideAllMedia();
						getAcumulatedHistory();
						//If the player were running they will be stoped
						player.stop();					
						player2.stop(); 
						removeStageMediaListeners();
						screensaverVideo.visible = true;
						screensaverVideo.load( new URLRequest(VIDEO1));
						screensaverVideo.addEventListener(MouseEvent.CLICK, clickScrSaver);	
						firstCallState = false;
						prevTime = getTimer();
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
				
				//web links
				if(state == 3)
				{
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();

						backLINKS.visible = true;
						reset_Image.visible=true;
						reset_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
						reset_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedReset);
						if(lang_selected == 0)
						{
							lk1_Image_es.visible = true;
							lk2_Image_es.visible = true;
							lk3_Image_es.visible = true;
							lk4_Image_es.visible = true;
							lk5_Image_es.visible = true;
							
							lk1_Image_es.addEventListener(MouseEvent.CLICK, clickLk1_es);
							lk2_Image_es.addEventListener(MouseEvent.CLICK, clickLk2_es);
							lk3_Image_es.addEventListener(MouseEvent.CLICK, clickLk3_es);
							lk4_Image_es.addEventListener(MouseEvent.CLICK, clickLk4_es);
							lk5_Image_es.addEventListener(MouseEvent.CLICK, clickLk5_es);
						}
						
						if(lang_selected == 1)
						{
							lk1_Image_vc.visible = true;
							lk2_Image_vc.visible = true;
							lk3_Image_vc.visible = true;
							lk4_Image_vc.visible = true;
							lk5_Image_vc.visible = true;
							
							lk1_Image_vc.addEventListener(MouseEvent.CLICK, clickLk1_vc);
							lk2_Image_vc.addEventListener(MouseEvent.CLICK, clickLk2_vc);
							lk3_Image_vc.addEventListener(MouseEvent.CLICK, clickLk3_vc);
							lk4_Image_vc.addEventListener(MouseEvent.CLICK, clickLk4_vc);
							lk5_Image_vc.addEventListener(MouseEvent.CLICK, clickLk5_vc);
						}

						firstCallState = false;
					}
				}
				
				if(state == 4)
				{
					checkHistory(this.getCurrentBrower());
					
					if(firstCallState)
					{
						hideAllMedia();
						removeStageMediaListeners();
						
						
						if(lang_selected == 0)
						{
							backWEB_ES.visible = true;
							loading_video.visible = true;
							loading_video.load( new URLRequest(VIDEO4));
						}
						
						if(lang_selected == 1)
						{
							backWEB_VC.visible = true;
							loading_video2.visible = true;
							loading_video2.load( new URLRequest(VIDEO5));
						}
						
						for_Image_Ghost.visible = true;
						bck_Image_Ghost.visible = true;
						close_Image.visible = true;
						up_Image.visible = true;
						rig_Image.visible = true;
						dow_Image.visible = true;
						lef_Image.visible = true;
						firstCallState = false;
					}
					
					if(up)
					{
						clickUp(this.getCurrentBrower());
					}
					if(down)
					{
						clickDown(this.getCurrentBrower());
					}
					if(left)
					{
						clickLeft(this.getCurrentBrower());
					}
					if(right)
					{
						clickRight(this.getCurrentBrower());
					}
				}
				
			}
			else
			{
				trace("Bad stage transition")
			}
		}

		private function checkHistory(html:HTMLLoader):void
		{
			var tempHisto:Number = 0;
			for_Image_Ghost.visible = true;
			bck_Image_Ghost.visible = true;
			bck_Image.visible = false;
			for_Image.visible = false;	
			
			if(html == html1)
			{
				tempHisto = myHistory1;
			}
			
			if(html == html2)
			{
				tempHisto = myHistory2;
			}
			
			if(html == html3)
			{
				tempHisto = myHistory3;
			}
			
			if(html == html4)
			{
				tempHisto = myHistory4;
			}
			
			if(html == html5)
			{
				tempHisto = myHistory5;
			}
			
			
			if( ( (html.historyLength - html.historyPosition) > 1) &&  (html.historyLength - (html.historyPosition - tempHisto) > 1))
			{
				for_Image_Ghost.visible = false;
				for_Image.visible = true;
			}
			else
			{
				for_Image_Ghost.visible = true;
				for_Image.visible = false;
			}
			
			if( (html.historyPosition - tempHisto)  > 0)
			{
				bck_Image.visible = true;
				bck_Image_Ghost.visible = false;
			}
			else
			{
				bck_Image.visible = false;
				bck_Image_Ghost.visible = true;
				
			}
		}
		
		private function resetBrowsers():void
		{
			html1.scrollV = 0;
			html1.scrollH = 0;
			html2.scrollV = 0;
			html2.scrollH = 0;
			html3.scrollV = 0;
			html3.scrollH = 0;
			html4.scrollV = 0;
			html4.scrollH = 0;
			html5.scrollV = 0;
			html5.scrollH = 0;
		}
		
		private function getAcumulatedHistory():void
		{
			myHistory1 = html1.historyLength;
			myHistory2 = html3.historyLength;
			myHistory3 = html3.historyLength;
			myHistory4 = html4.historyLength;
			myHistory5 = html5.historyLength;
		}
		
		//LOAD HANDLERS
		
		// App entry point
		private function init(e:Event = null):void 
		{
			removeEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		//MOUSE HANDLERS

		//Rport activity on move in order to delay the screensaver startup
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
		
		private function getCurrentBrower():HTMLLoader
		{
			var ht:HTMLLoader = new HTMLLoader;
			
			if(currentBrower == 1)
			{
				ht = html1;
			}
			else if(currentBrower == 2)
			{
				ht = html2;
			}
			else if(currentBrower == 3)
			{
				ht = html3;
			}
			else if(currentBrower == 4)
			{
				ht = html4;
			}	
			else if(currentBrower == 5)
			{
				ht = html5;
			}
				
			return ht;
		}
		
		//Backwards browser on click handler
		private function Back(html:HTMLLoader):void 
		{
			html.historyBack();
			resetBrowsers();
		}
		
		//Forward browser on click handler
		private function Forward(html:HTMLLoader):void 
		{
			html.historyForward();
			resetBrowsers();
		}
		
		//Scroll Up browser on click handler
		private function clickUp(html:HTMLLoader):void 
		{
			if( html.scrollV >= 10 )
			{
				html.scrollV = html.scrollV - 10;
			}
		}
		
		//Scroll Down browser on click handler
		private function clickDown(html:HTMLLoader):void 
		{
			if( (html.scrollV + 10 ) < (html.contentHeight - BROWSERHEIGHT) )
			{
				html.scrollV = html.scrollV + 10;
			}
		}
		
		//Scroll Right browser on click handler
		private function clickRight(html:HTMLLoader):void 
		{
			if( (html.scrollH + 10 ) < (html.contentWidth - BROWSERWIDTH) )
			{
				html.scrollH = html.scrollH + 10;
			}
		}
		
		//Scroll Left browser on click handler
		private function clickLeft(html:HTMLLoader):void 
		{
			if( html.scrollH >= 10 )
			{
				html.scrollH = html.scrollH - 10;
			}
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
			//Load Backgrounds and videos en different languagea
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
			//Load Backgrounds and videos en different languagea
			lang_selected = 1;
			firstCallState = true;
			state = 2;	
		}
		
		//Close browser on click handler
		private function Close():void 
		{	
			html1.cancelLoad();
			html2.cancelLoad();
			html3.cancelLoad();
			html4.cancelLoad();
			html5.cancelLoad();
			//html1.removeChildren();
			//html2.removeChildren();
			//html3.removeChildren();
			//html4.removeChildren();
			//html5.removeChildren();
			canOpenHTML1 = false;
			canOpenHTML2 = false;
			canOpenHTML3 = false;
			canOpenHTML4 = false;
			canOpenHTML5 = false;
			html1.visible = false;
			html2.visible = false;
			html3.visible = false;
			html4.visible = false;
			html5.visible = false;
			getAcumulatedHistory();
			resetBrowsers();
			removeBrowserHandlers();
			firstCallState = true;
			state = 3;
		}
		
		//Info video on click handler
		private function clickSkipVideo(e:MouseEvent):void 
		{
			player.stop();
			player2.stop()
			firstCallState = true;
			state = 3;
		}
	
		// Reset button pressed
		private function pressedReset(event:MouseEvent):void 
		{
			reset_Image_Press.visible = true;
			reset_Image.visible = false;
		}
		
		private function releasedReset(event:MouseEvent):void
		{
			reset_Image.visible = true;
			reset_Image_Press.visible = false;
			firstCallState = true;
			state = 1;
		}
		
		//Link web #1 handler
		private function clickLk1_es(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html1.load(request1);
			timeout.reset();
			timeout.start();
			currentBrower = 1;
			canOpenHTML1 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Link web #2 handler
		private function clickLk2_es(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html2.load(request2);
			timeout.reset();
			timeout.start();
			currentBrower = 2;
			canOpenHTML2 = true;
			firstCallState = true;
			state = 4;		
		}
		
		//Link web #3 handler
		private function clickLk3_es(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html3.load(request3);
			timeout.reset();
			timeout.start();
			currentBrower = 3;
			canOpenHTML3 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Link web #4 handler
		private function clickLk4_es(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html4.load(request4);
			timeout.reset();
			timeout.start();
			currentBrower = 4;
			canOpenHTML4 = true;
			firstCallState = true;
			state = 4;		
		}
		
		//Link web #5 handler
		private function clickLk5_es(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html5.load(request5);
			timeout.reset();
			timeout.start();
			currentBrower = 5;
			canOpenHTML5 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Link web #1 handler in valencian
		private function clickLk1_vc(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html1.load(request1);
			timeout.reset();
			timeout.start();
			currentBrower = 1;
			canOpenHTML1 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Link web #2 handler
		private function clickLk2_vc(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html2.load(request2);
			timeout.reset();
			timeout.start();
			currentBrower = 2;
			canOpenHTML2 = true;
			firstCallState = true;
			state = 4;		
		}
		
		//Link web #3 handler
		private function clickLk3_vc(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html3.load(request3);
			timeout.reset();
			timeout.start();
			currentBrower = 3;
			canOpenHTML3 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Link web #4 handler
		private function clickLk4_vc(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html4.load(request4);
			timeout.reset();
			timeout.start();
			currentBrower = 4;
			canOpenHTML4 = true;
			firstCallState = true;
			state = 4;		
		}
		
		//Link web #5 handler
		private function clickLk5_vc(event:MouseEvent):void 
		{
			removeLinkHandlers();
			//fer: addBrowerHandlers();
			html5.load(request5);
			timeout.reset();
			timeout.start();
			currentBrower = 5;
			canOpenHTML5 = true;
			firstCallState = true;
			state = 4;	
		}
		
		//Close Loading screen video played during the web loading and shows the actual web site
		private function linkLoaded1(e:Event):void 
		{
			if(canOpenHTML1)
			{
				timeout.reset();
				html1.visible = true;
				loading_video.visible = false;
				loading_video.unloadAndStop(false);
				loading_video2.visible = false;
				loading_video2.unloadAndStop(false);
				this.addBrowerHandlers(); //fer
			}
		}
		
		//Loading screen video played during the web loading
		private function linkLoaded2(e:Event):void 
		{
			if(canOpenHTML2)
			{
				timeout.reset();
				html2.visible = true;
				loading_video.visible = false;
				loading_video.unloadAndStop(false);
				loading_video2.visible = false;
				loading_video2.unloadAndStop(false);
				this.addBrowerHandlers(); //fer
			}
		}
		
		//Loading screen video played during the web loading
		private function linkLoaded3(e:Event):void 
		{
			if(canOpenHTML3)
			{
				timeout.reset();
				html3.visible = true;
				loading_video.visible = false;
				loading_video.unloadAndStop(false);
				loading_video2.visible = false;
				loading_video2.unloadAndStop(false);
				this.addBrowerHandlers(); //fer
			}
		}
		
		//Loading screen video played during the web loading
		private function linkLoaded4(e:Event):void 
		{
			if(canOpenHTML4)
			{
				timeout.reset();
				html4.visible = true;
				loading_video.visible = false;
				loading_video.unloadAndStop(false);
				loading_video2.visible = false;
				loading_video2.unloadAndStop(false);
				this.addBrowerHandlers(); //fer
			}
		}
		
		//Loading screen video played during the web loading
		private function linkLoaded5(e:Event):void 
		{
			if(canOpenHTML5)
			{
				timeout.reset();
				html5.visible = true;
				loading_video.visible = false;
				loading_video.unloadAndStop(false);
				loading_video2.visible = false;
				loading_video2.unloadAndStop(false);
				this.addBrowerHandlers(); //fer
			}
		}
		
		// Loading error (timeout)... come back to main menu
		private function loadError(e:TimerEvent):void
		{
			trace("Error cargando...");
			timeout.reset();
			Close();
		}
		
		//Hanlers for the browser buttons
		private function addBrowerHandlers():void
		{			
			//Press buttons settings
			bck_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedBack);
			for_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedForward);
			close_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedClose);
			up_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedUp);
			rig_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedRight);
			dow_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedDown);
			lef_Image.addEventListener(MouseEvent.MOUSE_DOWN, pressedLeft);
			
			//Release buttons settings
			bck_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedBack);
			for_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedForward);
			close_Image_Press.addEventListener(MouseEvent.MOUSE_UP,releasedClose);
			up_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedUp);
			rig_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedRight);
			dow_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedDown);
			lef_Image_Press.addEventListener(MouseEvent.MOUSE_UP, releasedLeft);	
		}
		
		//CLEAR SCREEN AND HANDLERS
		
		public function hideAllMedia():void
		{
			//Background images
			backLANGUAGE.visible = false;
			backLINKS.visible = false;
			backWEB_ES.visible = false;
			backWEB_VC.visible = false;
			
			//application images
			SP_Image.visible = false;
			VC_Image.visible = false;
			SP_Image_Press.visible = false;
			VC_Image_Press.visible = false;
			lk1_Image_es.visible = false;
			lk2_Image_es.visible = false;
			lk3_Image_es.visible = false;
			lk4_Image_es.visible = false;
			lk5_Image_es.visible = false;
			lk1_Image_vc.visible = false;
			lk2_Image_vc.visible = false;
			lk3_Image_vc.visible = false;
			lk4_Image_vc.visible = false;
			lk5_Image_vc.visible = false;
			skip_Image.visible = false;
			skip_Image_Press.visible = false;
			
			//browser navigation default images
			bck_Image.visible = false;
			for_Image.visible = false;
			close_Image.visible = false;
			up_Image.visible = false;
			rig_Image.visible = false;
			dow_Image.visible = false;
			lef_Image.visible = false;
			
			//videos
			screensaverVideo.visible = false;
			player.visible = false;
			player2.visible = false;
			loading_video.visible = false;
			loading_video2.visible = false;
			
			//browser
			html1.visible = false;
			html2.visible = false;
			html3.visible = false;
			html4.visible = false;
			html5.visible = false;
			
			//browser navigation pressed images
			bck_Image_Press.visible = false;
			for_Image_Press.visible = false;
			close_Image_Press.visible = false;
			up_Image_Press.visible = false;
			rig_Image_Press.visible = false;
			dow_Image_Press.visible = false;
			lef_Image_Press.visible = false;
			bck_Image_Ghost.visible = false;
			for_Image_Ghost.visible = false;
			reset_Image.visible=false;
			reset_Image_Press.visible=false;
		}
		
		public function removeStageMediaListeners():void
		{			
			SP_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedEs);
			SP_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedEs);
			VC_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedVc);
			VC_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedVc);
			lk1_Image_es.removeEventListener(MouseEvent.CLICK, clickLk1_es);
			lk2_Image_es.removeEventListener(MouseEvent.CLICK, clickLk2_es);
			lk3_Image_es.removeEventListener(MouseEvent.CLICK, clickLk3_es);
			lk4_Image_es.removeEventListener(MouseEvent.CLICK, clickLk4_es);
			lk5_Image_es.removeEventListener(MouseEvent.CLICK, clickLk5_es);
			
			lk1_Image_es.removeEventListener(MouseEvent.CLICK, clickLk1_vc);
			lk2_Image_es.removeEventListener(MouseEvent.CLICK, clickLk2_vc);
			lk3_Image_es.removeEventListener(MouseEvent.CLICK, clickLk3_vc);
			lk4_Image_es.removeEventListener(MouseEvent.CLICK, clickLk4_vc);
			lk5_Image_es.removeEventListener(MouseEvent.CLICK, clickLk5_vc);
			
			skip_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedSkip);
			skip_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedSkip);
			reset_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedReset);
			reset_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedReset);
			screensaverVideo.removeEventListener(MouseEvent.CLICK, clickScrSaver);
		}
		
		//Remove the 5 links representation
		private function removeLinkHandlers():void
		{
			lk1_Image_es.removeEventListener(MouseEvent.CLICK, clickLk1_es);
			lk2_Image_es.removeEventListener(MouseEvent.CLICK, clickLk2_es);
			lk3_Image_es.removeEventListener(MouseEvent.CLICK, clickLk3_es);
			lk4_Image_es.removeEventListener(MouseEvent.CLICK, clickLk4_es);
			lk5_Image_es.removeEventListener(MouseEvent.CLICK, clickLk5_es);
			
			lk1_Image_es.removeEventListener(MouseEvent.CLICK, clickLk1_vc);
			lk2_Image_es.removeEventListener(MouseEvent.CLICK, clickLk2_vc);
			lk3_Image_es.removeEventListener(MouseEvent.CLICK, clickLk3_vc);
			lk4_Image_es.removeEventListener(MouseEvent.CLICK, clickLk4_vc);
			lk5_Image_es.removeEventListener(MouseEvent.CLICK, clickLk5_vc);
		}
		
		private function removeBrowserHandlers():void
		{		
			//Press buttons settings
			bck_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedBack);
			for_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedForward);
			close_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedClose);
			up_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedUp);
			rig_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedRight);
			dow_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedDown);
			lef_Image.removeEventListener(MouseEvent.MOUSE_DOWN, pressedLeft);
			
			//Release buttons settings
			bck_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedBack);
			for_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedForward);
			close_Image_Press.removeEventListener(MouseEvent.MOUSE_UP,releasedClose);
			up_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedUp);
			rig_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedRight);
			dow_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedDown);
			lef_Image_Press.removeEventListener(MouseEvent.MOUSE_UP, releasedLeft);
		}
		
		// BUTTONS VISUAL PRESSED AND RELEASED EFFECT
		
		private function pressedBack(event:MouseEvent):void 
		{
			bck_Image_Press.visible = true;
			bck_Image.visible = false;
		}
		
		private function releasedBack(event:MouseEvent):void 
		{
			bck_Image.visible = true;
			bck_Image_Press.visible = false;
			Back(this.getCurrentBrower());
		}
		
		private function pressedForward(event:MouseEvent):void 
		{
			for_Image_Press.visible = true;
			for_Image.visible = false;
		}
		
		private function releasedForward(event:MouseEvent):void 
		{
			for_Image.visible = true;
			for_Image_Press.visible = false;
			Forward(this.getCurrentBrower());
		}
		
		private function pressedClose(event:MouseEvent):void 
		{
			close_Image_Press.visible = true;
			close_Image.visible = false;
		}
		
		private function releasedClose(event:MouseEvent):void 
		{
			close_Image.visible = true;
			close_Image_Press.visible = false;
			Close();
		}
		
		private function pressedUp(event:MouseEvent):void 
		{
			up_Image_Press.visible = true;
			up_Image.visible = false;
			up = true;
		}
		
		private function releasedUp(event:MouseEvent):void 
		{
			up_Image.visible = true;
			up_Image_Press.visible = false;
			up = false;
		}
		
		private function pressedRight(event:MouseEvent):void 
		{
			rig_Image_Press.visible = true;
			rig_Image.visible = false;
			right = true;
		}
		
		private function releasedRight(event:MouseEvent):void 
		{
			rig_Image.visible = true;
			rig_Image_Press.visible = false;
			right = false;
		}
		
		private function pressedDown(event:MouseEvent):void 
		{
			dow_Image_Press.visible = true;
			dow_Image.visible = false;
			down = true;
		}
		
		private function releasedDown(event:MouseEvent):void 
		{
			dow_Image.visible = true;
			dow_Image_Press.visible = false;
			down = false;
		}
		
		private function pressedLeft(event:MouseEvent):void 
		{
			lef_Image_Press.visible = true;
			lef_Image.visible = false;
			left = true;
		}
		
		private function releasedLeft(event:MouseEvent):void 
		{
			lef_Image.visible = true;
			lef_Image_Press.visible = false;
			left = false;
		}
		
		//FLV Player Handler close on click
		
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
			state = 3;
		}
		
		//FLV Player Handler close on end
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
			//Link 1 image ES
			path = LINK1_ES;
			pathArray.push(path);
			//Link 2 image ES
			path = LINK2_ES;
			pathArray.push(path);
			//Link 3 image ES
			path = LINK3_ES;
			pathArray.push(path);
			//Link 4 image ES
			path = LINK4_ES;
			pathArray.push(path);
			//Link 5 image ES
			path = LINK5_ES;
			pathArray.push(path);
			//Skip video image
			path = SKIP;
			pathArray.push(path);
			//Skip video image
			path = SKIP_PRESS;
			pathArray.push(path);
			//Pass back button image
			path = BCK;
			pathArray.push(path);
			//Pass forward button image
			path = FOR;
			pathArray.push(path);
			//Pass close button image
			path = CLO;
			pathArray.push(path);
			//Pass up scroll button image
			path = UP;
			pathArray.push(path);
			//Pass right scroll button image
			path = RIG;
			pathArray.push(path);
			//Pass down scroll button image
			path = DOW;
			pathArray.push(path);
			//Pass left scroll button image
			path = LEF;
			pathArray.push(path);
			
			path = BCK_PRESS;
			pathArray.push(path);
			
			path = FOR_PRESS;
			pathArray.push(path);
			
			path = CLO_PRESS;
			pathArray.push(path);
			
			path = UP_PRESS;
			pathArray.push(path);
			
			path = RIG_PRESS;
			pathArray.push(path);
			
			path = DOW_PRESS;
			pathArray.push(path);
			
			path = LEF_PRESS;
			pathArray.push(path);
			
			path = BCK_GHOST;
			pathArray.push(path);
			
			path = NEXT_GHOST;
			pathArray.push(path);
			
			path = BCK_LANG;
			pathArray.push(path);
			
			path = BCK_LINKS;
			pathArray.push(path);
			
			path = BCK_WEB_ES;
			pathArray.push(path);
			
			path = BCK_WEB_VC;
			pathArray.push(path);
			
			//Link 1 image VC
			path = LINK1_VC;
			pathArray.push(path);
			//Link 2 image VC
			path = LINK2_VC;
			pathArray.push(path);
			//Link 3 image VC
			path = LINK3_VC;
			pathArray.push(path);
			//Link 4 image VC
			path = LINK4_VC;
			pathArray.push(path);
			//Link 5 image VC
			path = LINK5_VC;
			pathArray.push(path);
			
			path=RESET;
			pathArray.push(path);
			path=RESET_PRESS;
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
				
				if(lk1_Image_es.numChildren > 0)
				{
					lk1_Image_es.removeChildAt(0);
				}
				lk1_Image_es.addChild(ArraySprites[4]);
				
				if(lk2_Image_es.numChildren > 0)
				{
					lk2_Image_es.removeChildAt(0);
				}
				lk2_Image_es.addChild(ArraySprites[5]);
				
				if(lk3_Image_es.numChildren > 0)
				{
					lk3_Image_es.removeChildAt(0);
				}
				lk3_Image_es.addChild(ArraySprites[6]);
				
				if(lk4_Image_es.numChildren > 0)
				{
					lk4_Image_es.removeChildAt(0);
				}
				lk4_Image_es.addChild(ArraySprites[7]);
				
				if(lk5_Image_es.numChildren > 0)
				{
					lk5_Image_es.removeChildAt(0);
				}
				lk5_Image_es.addChild(ArraySprites[8]);
				
				if(skip_Image.numChildren > 0)
				{
					skip_Image.removeChildAt(0);
				}
				skip_Image.addChild(ArraySprites[9]);
				
				if(skip_Image_Press.numChildren > 0)
				{
					skip_Image_Press.removeChildAt(0);
				}
				skip_Image_Press.addChild(ArraySprites[10]);
				
				if(bck_Image.numChildren > 0)
				{
					bck_Image.removeChildAt(0);
				}
				bck_Image.addChild(ArraySprites[11]);
				
				if(for_Image.numChildren > 0)
				{
					for_Image.removeChildAt(0);
				}
				for_Image.addChild(ArraySprites[12]);
				
				if(close_Image.numChildren > 0)
				{
					close_Image.removeChildAt(0);
				}
				close_Image.addChild(ArraySprites[13]);
				
				if(up_Image.numChildren > 0)
				{
					up_Image.removeChildAt(0);
				}
				up_Image.addChild(ArraySprites[14]);
				
				if(rig_Image.numChildren > 0)
				{
					rig_Image.removeChildAt(0);
				}
				rig_Image.addChild(ArraySprites[15]);
				
				if(dow_Image.numChildren > 0)
				{
					dow_Image.removeChildAt(0);
				}
				dow_Image.addChild(ArraySprites[16]);
				
				if(lef_Image.numChildren > 0)
				{
					lef_Image.removeChildAt(0);
				}
				lef_Image.addChild(ArraySprites[17]);
				
				if(bck_Image_Press.numChildren > 0)
				{
					bck_Image_Press.removeChildAt(0);
				}
				bck_Image_Press.addChild(ArraySprites[18]);
				
				if(for_Image_Press.numChildren > 0)
				{
					for_Image_Press.removeChildAt(0);
				}
				for_Image_Press.addChild(ArraySprites[19]);
				
				if(close_Image_Press.numChildren > 0)
				{
					close_Image_Press.removeChildAt(0);
				}
				close_Image_Press.addChild(ArraySprites[20]);
				
				if(up_Image_Press.numChildren > 0)
				{
					up_Image_Press.removeChildAt(0);
				}
				up_Image_Press.addChild(ArraySprites[21]);
				
				if(rig_Image_Press.numChildren > 0)
				{
					rig_Image_Press.removeChildAt(0);
				}
				rig_Image_Press.addChild(ArraySprites[22]);
					
				if(dow_Image_Press.numChildren > 0)
				{
					dow_Image_Press.removeChildAt(0);
				}
				dow_Image_Press.addChild(ArraySprites[23]);
				
				if(lef_Image_Press.numChildren > 0)
				{
					lef_Image_Press.removeChildAt(0);
				}
				lef_Image_Press.addChild(ArraySprites[24]);
				
				if(bck_Image_Ghost.numChildren > 0)
				{
					bck_Image_Ghost.removeChildAt(0);
				}
				bck_Image_Ghost.addChild(ArraySprites[25]);
				
				if(for_Image_Ghost.numChildren > 0)
				{
					for_Image_Ghost.removeChildAt(0);
				}
				for_Image_Ghost.addChild(ArraySprites[26]);

				if(backLANGUAGE.numChildren > 0)
				{
					backLANGUAGE.removeChildAt(0);
				}
				backLANGUAGE.addChild(ArraySprites[27]);
				
				if(backLINKS.numChildren > 0)
				{
					backLINKS.removeChildAt(0);
				}
				backLINKS.addChild(ArraySprites[28]);
				
				if(backWEB_ES.numChildren > 0)
				{
					backWEB_ES.removeChildAt(0);
				}
				backWEB_ES.addChild(ArraySprites[29]);
				
				if(backWEB_VC.numChildren > 0)
				{
					backWEB_VC.removeChildAt(0);
				}
				backWEB_VC.addChild(ArraySprites[30]);
				
				if(lk1_Image_vc.numChildren > 0)
				{
					lk1_Image_vc.removeChildAt(0);
				}
				lk1_Image_vc.addChild(ArraySprites[31]);
				
				if(lk2_Image_vc.numChildren > 0)
				{
					lk2_Image_vc.removeChildAt(0);
				}
				lk2_Image_vc.addChild(ArraySprites[32]);
				
				if(lk3_Image_vc.numChildren > 0)
				{
					lk3_Image_vc.removeChildAt(0);
				}
				lk3_Image_vc.addChild(ArraySprites[33]);
				
				if(lk4_Image_vc.numChildren > 0)
				{
					lk4_Image_vc.removeChildAt(0);
				}
				lk4_Image_vc.addChild(ArraySprites[34]);
				
				if(lk5_Image_vc.numChildren > 0)
				{
					lk5_Image_vc.removeChildAt(0);
				}
				lk5_Image_vc.addChild(ArraySprites[35]);
				
				if(reset_Image.numChildren > 0)
				{
					reset_Image.removeChildAt(0);
				}
				reset_Image.addChild(ArraySprites[36]);
				
				if(reset_Image_Press.numChildren > 0)
				{
					reset_Image_Press.removeChildAt(0);
				}
				reset_Image_Press.addChild(ArraySprites[37]);
			}
			
		} 
		
		//Get the file name from the url path name
		private function getNamefromPath(path:String):String
		{ 
			var out:String = "";
			out = path.substring(path.lastIndexOf("/")+1, path.lastIndexOf("."));
			return out;
		}
		
		/// --- BROWSER SETUP ---
		
		private function browserSetup():void
		{
			timeout.addEventListener(TimerEvent.TIMER, loadError);
			html1.x = 16;
			html1.y = 19;
			html1.height = BROWSERHEIGHT;
			html1.width = BROWSERWIDTH;
			html1.cacheResponse = true;
			html1.addEventListener(Event.COMPLETE, linkLoaded1);
				
			//Browser settings
			html2.x = 16;
			html2.y = 19;
			html2.height = BROWSERHEIGHT;
			html2.width = BROWSERWIDTH;
			html2.cacheResponse = true;
			html2.addEventListener(Event.COMPLETE, linkLoaded2);
			
			//Browser settings
			html3.x = 16;
			html3.y = 19;
			html3.height = BROWSERHEIGHT;
			html3.width = BROWSERWIDTH;
			html3.cacheResponse = true;
			html3.addEventListener(Event.COMPLETE, linkLoaded3);
			
			//Browser settings
			html4.x = 16;
			html4.y = 19;
			html4.height = BROWSERHEIGHT;
			html4.width = BROWSERWIDTH;
			html4.cacheResponse = true;
			html4.addEventListener(Event.COMPLETE, linkLoaded4);
			
			//Browser setting
			html5.x = 16;
			html5.y = 19;
			html5.height = BROWSERHEIGHT;
			html5.width = BROWSERWIDTH;
			html5.cacheResponse = true;
			html5.addEventListener(Event.COMPLETE, linkLoaded5);
		}
		
		// --- VIDEOS(SWF and FVL) SETUP ---
		
		private function videosSetup():void
		{
			//Loading screen video settings
			loading_video.alpha = 1;
			loading_video.scaleX = 1;
			loading_video.scaleY = 1;
			loading_video.visible = false;
			loading_video.x = 180;
			loading_video.y = 420;
			
			loading_video2.alpha = 0.9;
			loading_video2.scaleX = 1;
			loading_video2.scaleY = 1;
			loading_video2.visible = false;
			loading_video2.x = 180;
			loading_video2.y = 420;
			
			player.setContentPath(VIDEO2);
			player.addEventListener(FlvPlayer.END, videoEnd, false, 0, true);
			player.x = 0;
			player.y = 0;
			player.visible = false;
			
			player2.setContentPath(VIDEO3);
			player2.addEventListener(FlvPlayer.END, videoEnd, false, 0, true);
			player2.x = 0;
			player2.y = 0;
			player2.visible = false;
		}
		
		// --- REGULAR IMAGES SETTINGS ---
		
		private function regularImagesSetup():void
		{
			SP_Image.alpha = 1;
			SP_Image.scaleX = 1;
			SP_Image.scaleY = 1;
			SP_Image.visible = false;
			SP_Image.x = 305;
			SP_Image.y = 435;
			
			SP_Image_Press.alpha = 1;
			SP_Image_Press.scaleX = 1;
			SP_Image_Press.scaleY = 1;
			SP_Image_Press.visible = false;
			SP_Image_Press.x = 305;
			SP_Image_Press.y = 435;
		
			VC_Image.alpha = 1;
			VC_Image.scaleX = 1;
			VC_Image.scaleY = 1;
			VC_Image.visible = false;
			VC_Image.x = 755;
			VC_Image.y = 435;

			VC_Image_Press.alpha = 1;
			VC_Image_Press.scaleX = 1;
			VC_Image_Press.scaleY = 1;
			VC_Image_Press.visible = false;
			VC_Image_Press.x = 755;
			VC_Image_Press.y = 435;
		
			lk1_Image_es.alpha = 1;
			lk1_Image_es.scaleX = 1;
			lk1_Image_es.scaleY = 1;
			lk1_Image_es.visible = false;
			lk1_Image_es.x = 101;
			lk1_Image_es.y = 217;
		
			lk2_Image_es.alpha = 1;
			lk2_Image_es.scaleX = 1;
			lk2_Image_es.scaleY = 1;
			lk2_Image_es.visible = false;
			lk2_Image_es.x = 101;
			lk2_Image_es.y = 364;
		
			lk3_Image_es.alpha = 1;
			lk3_Image_es.scaleX = 1;
			lk3_Image_es.scaleY = 1;
			lk3_Image_es.visible = false;
			lk3_Image_es.x = 101;
			lk3_Image_es.y = 512;
		
			lk4_Image_es.alpha = 1;
			lk4_Image_es.scaleX = 1;
			lk4_Image_es.scaleY = 1;
			lk4_Image_es.visible = false;
			lk4_Image_es.x = 101;
			lk4_Image_es.y = 659;
		
			lk5_Image_es.alpha = 1;
			lk5_Image_es.scaleX = 1;
			lk5_Image_es.scaleY = 1;
			lk5_Image_es.visible = false;
			lk5_Image_es.x = 101;
			lk5_Image_es.y = 807;
			
			lk1_Image_vc.alpha = 1;
			lk1_Image_vc.scaleX = 1;
			lk1_Image_vc.scaleY = 1;
			lk1_Image_vc.visible = false;
			lk1_Image_vc.x = 101;
			lk1_Image_vc.y = 217;
			
			lk2_Image_vc.alpha = 1;
			lk2_Image_vc.scaleX = 1;
			lk2_Image_vc.scaleY = 1;
			lk2_Image_vc.visible = false;
			lk2_Image_vc.x = 101;
			lk2_Image_vc.y = 364;
			
			lk3_Image_vc.alpha = 1;
			lk3_Image_vc.scaleX = 1;
			lk3_Image_vc.scaleY = 1;
			lk3_Image_vc.visible = false;
			lk3_Image_vc.x = 101;
			lk3_Image_vc.y = 512;
			
			lk4_Image_vc.alpha = 1;
			lk4_Image_vc.scaleX = 1;
			lk4_Image_vc.scaleY = 1;
			lk4_Image_vc.visible = false;
			lk4_Image_vc.x = 101;
			lk4_Image_vc.y = 659;
			
			lk5_Image_vc.alpha = 1;
			lk5_Image_vc.scaleX = 1;
			lk5_Image_vc.scaleY = 1;
			lk5_Image_vc.visible = false;
			lk5_Image_vc.x = 101;
			lk5_Image_vc.y = 807;
		
			skip_Image.alpha = 1;
			skip_Image.scaleX = 1;
			skip_Image.scaleY = 1;
			skip_Image.visible = false;
			skip_Image.x = 1150;
			skip_Image.y = 900;
		
			skip_Image_Press.alpha = 1;
			skip_Image_Press.scaleX = 1;
			skip_Image_Press.scaleY = 1;
			skip_Image_Press.visible = false;
			skip_Image_Press.x = 1150;
			skip_Image_Press.y = 900;

			bck_Image.alpha = 1;
			bck_Image.scaleX = 1;
			bck_Image.scaleY = 1;
			bck_Image.visible = false;
			bck_Image.x = 903;
			bck_Image.y = 873;
		
			for_Image.alpha = 1;
			for_Image.scaleX = 1;
			for_Image.scaleY = 1;
			for_Image.visible = false;
			for_Image.x = 1146;
			for_Image.y = 873;
		
			close_Image.alpha = 1;
			close_Image.scaleX = 1;
			close_Image.scaleY = 1;
			close_Image.visible = false;
			close_Image.x = 1027;
			close_Image.y = 873;
		
			up_Image.alpha = 1;
			up_Image.scaleX = 1;
			up_Image.scaleY = 1;
			up_Image.visible = false;
			up_Image.x = 1027;
			up_Image.y = 572;
		
			rig_Image.alpha = 1;
			rig_Image.scaleX = 1;
			rig_Image.scaleY = 1;
			rig_Image.visible = false;
			rig_Image.x = 1117;
			rig_Image.y = 660;
		
			dow_Image.alpha = 1;
			dow_Image.scaleX = 1;
			dow_Image.scaleY = 1;
			dow_Image.visible = false;
			dow_Image.x = 1026;
			dow_Image.y = 752;
		
			lef_Image.alpha = 1;
			lef_Image.scaleX = 1;
			lef_Image.scaleY = 1;
			lef_Image.visible = false;
			lef_Image.x = 936;
			lef_Image.y = 660;
			
			bck_Image_Press.alpha = 1;
			bck_Image_Press.scaleX = 1;
			bck_Image_Press.scaleY = 1;
			bck_Image_Press.visible = false;
			bck_Image_Press.x = 903;
			bck_Image_Press.y = 873;
			
			for_Image_Press.alpha = 1;
			for_Image_Press.scaleX = 1;
			for_Image_Press.scaleY = 1;
			for_Image_Press.visible = false;
			for_Image_Press.x = 1146;
			for_Image_Press.y = 873;
			
			close_Image_Press.alpha = 1;
			close_Image_Press.scaleX = 1;
			close_Image_Press.scaleY = 1;
			close_Image_Press.visible = false;
			close_Image_Press.x = 1027;
			close_Image_Press.y = 873;
			
			up_Image_Press.alpha = 1;
			up_Image_Press.scaleX = 1;
			up_Image_Press.scaleY = 1;
			up_Image_Press.visible = false;
			up_Image_Press.x = 1026;
			up_Image_Press.y = 572;
			
			rig_Image_Press.alpha = 1;
			rig_Image_Press.scaleX = 1;
			rig_Image_Press.scaleY = 1;
			rig_Image_Press.visible = false;
			rig_Image_Press.x = 1117;
			rig_Image_Press.y = 660;
			
			dow_Image_Press.alpha = 1;
			dow_Image_Press.scaleX = 1;
			dow_Image_Press.scaleY = 1;
			dow_Image_Press.visible = false;
			dow_Image_Press.x = 1026;
			dow_Image_Press.y = 752;
			
			lef_Image_Press.alpha = 1;
			lef_Image_Press.scaleX = 1;
			lef_Image_Press.scaleY = 1;
			lef_Image_Press.visible = false;
			lef_Image_Press.x = 936;
			lef_Image_Press.y = 660;
			
			bck_Image_Ghost.alpha = 1;
			bck_Image_Ghost.scaleX = 1;
			bck_Image_Ghost.scaleY = 1;
			bck_Image_Ghost.visible = false;
			bck_Image_Ghost.x = 903;
			bck_Image_Ghost.y = 873;
			
			for_Image_Ghost.alpha = 1;
			for_Image_Ghost.scaleX = 1;
			for_Image_Ghost.scaleY = 1;
			for_Image_Ghost.visible = false;
			for_Image_Ghost.x = 1146;
			for_Image_Ghost.y = 873;
			
			reset_Image.alpha = 1;
			reset_Image.scaleX = 1;
			reset_Image.scaleY = 1;
			reset_Image.visible = false;
			reset_Image.x = 1180;
			reset_Image.y = 40;
			
			reset_Image_Press.alpha = 1;
			reset_Image_Press.scaleX = 1;
			reset_Image_Press.scaleY = 1;
			reset_Image_Press.visible = false;
			reset_Image_Press.x = 1180;
			reset_Image_Press.y = 40;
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
			backLINKS.x = 0;
			backLINKS.y = 0; 
			backLINKS.alpha = 1;
			backLINKS.width = stage.height-1;
			backLINKS.height = stage.width-1;
			backLINKS.visible = false;
			
			//Background web browser image settings for spanish language
			backWEB_ES.x = 0;
			backWEB_ES.y = 0; 
			backWEB_ES.alpha = 1;
			backWEB_ES.width = stage.height-1;
			backWEB_ES.height = stage.width-1;
			backWEB_ES.visible = false;
			
			//Background web browser image settings for valencian language
			backWEB_VC.x = 0;
			backWEB_VC.y = 0; 
			backWEB_VC.alpha = 1;
			backWEB_VC.width = stage.height-1;
			backWEB_VC.height = stage.width-1;
			backWEB_VC.visible = false;
		}
		
	}
}

