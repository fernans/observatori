package
{
	public class ajusteRoll
	{
		private var range10:Array = new Array(8,9,8,8,8,9,10,10,11,11,12,13,14,15,17); 
		private var range20:Array = new Array(15,14,15,15,16,17,19,20,22,24,25,26,29,31,34);
		private var range30:Array = new Array(23,24,25,26,27,28,29,30,32,34,36,39,42,45,50);
		private var range40:Array = new Array(26,28,30,32,34,36,38,40,43,47,50,54,60,65,71);
		private var range50:Array = new Array(32,34,36,38,40,42,47,50,55,60,65,70,75,80,88);
		private var range60:Array = new Array(38,40,43,44,48,52,55,60,65,73,79,83,85,91,94);
		private var range70:Array = new Array(48,50,52,54,57,60,67,70,75,80,84,87,91,94,97);
		private var range80:Array = new Array(56,58,60,62,65,70,74,80,88,92,94,96,98,100,102);
		private var range90:Array = new Array(60,65,70,70,80,83,90,90,93,95,98,100,102,104,106);
		private var range100:Array = new Array(78,80,86,91,96,97,97,100,101,103,106,108,109,111,112);
		private var range110:Array = new Array(90,92,97,99,102,104,108,110,113,114,116,117,118,119,119);
		private var range120:Array = new Array(99,103,109,111,114,117,119,120,121,122,123,124,125,126,126);
		private var range130:Array = new Array(122,128,130,130,130,132,130,130,131,131,131,131,132,132,132);
		private var range140:Array = new Array(150,145,142,144,143,142,141,140,141,140,139,139,138,138,138);
		private var range150:Array = new Array(167,160,158,156,154,152,149,150,149,148,147,146,145,145,144); 
		private var range160:Array = new Array(178,172,171,167,165,163,162,160,159,157,155,154,155,154,154);
		private var range170:Array = new Array(186,179,176,178,173,172,171,170,169,168,167,166,164,163,161);
		private var range180:Array = new Array(200,195,191,189,186,183,182,180,179,176,175,173,172,171,170);
		private var range190:Array = new Array(208,206,202,198,196,194,192,190,188,186,184,182,181,180,178);
		private var range200:Array = new Array(220,212,210,208,206,204,202,200,198,196,194,192,190,189,187);
		private var range210:Array = new Array(224,222,220,218,216,214,213,210,208,206,204,202,201,198,196);
		private var range220:Array = new Array(240,235,234,230,229,225,223,220,218,216,215,213,211,210,208);
		private var range230:Array = new Array(250,246,243,240,239,236,235,230,227,225,223,222,220,217,215);
		private var range240:Array = new Array(259,256,253,251,247,244,242,240,235,233,229,226,222,220,217);
		private var range250:Array = new Array(268,266,263,260,259,257,253,250,247,244,241,239,236,234,230);
		private var range260:Array = new Array(276,275,272,270,267,266,261,260,255,254,251,246,243,240,240);
		private var range270:Array = new Array(284,282,280,279,278,276,272,270,268,265,260,258,255,253,249);
		private var range280:Array = new Array(294,290,288,289,287,285,282,280,276,274,270,264,262,264,260);
		private var range290:Array = new Array(304,302,300,299,297,295,292,290,286,283,281,277,272,269,268);
		private var range300:Array = new Array(311,309,308,307,305,303,301,300,299,296,293,290,288,284,282);
		private var range310:Array = new Array(320,318,316,315,314,312,311,310,309,306,303,301,298,293,285);
		private var range320:Array = new Array(328,327,326,325,324,323,321,320,313,315,312,310,309,306,304);
		private var range330:Array = new Array(338,337,336,334,333,332,331,330,329,327,325,324,322,318,315);
		private var range340:Array = new Array(345,344,342,341,341,340,341,340,339,338,337,336,332,331,334);
		private var range350:Array = new Array(353,353,353,352,351,350,350,350,350,350,349,348,347,346,345);
		
		public function ajustRoll():void
		{

		}
	
		//Roll and heading values passed in degress 
		public function checkAngleDiff(myroll:Number, heading:Number):Number
		{
			var angle:Number = 0;
			angle = heading;
			
			//0 Grados +/- 5
			if( ( (heading <= 5) && (heading >= 0 ) ) || ( (heading >= 360) && (heading >= 365 ) ) )
			{
				angle = 0;
			}
			
			//10 Grados +/- 5
			if( ( heading > 5 ) && (heading <= 15) )
			{
				angle = rollSet(myroll, range10);
			}
			
			//20 Grados +/- 5
			if( (heading > 15) && (heading <= 25 ) )
			{
				angle = rollSet(myroll, range20);
			}
				
			//30 Grados +/- 5
			if((heading > 25) && (heading <= 35 ))
			{
				angle = rollSet(myroll, range30);	
			}
			
			//40 Grados +/- 5
			if( (heading > 35) && (heading <= 45 ) )
			{
				angle = rollSet(myroll, range40);
			}
				
			//50 Grados +/- 5
			if((heading > 45) && (heading <= 55 ))
			{
				angle = rollSet(myroll, range50);
			}
				
			//60 Grados +/- 5
			if((heading > 55) && (heading <= 65 ))
			{
				angle = rollSet(myroll, range60);
			}
			
			//70 Grados +/- 5
			if( (heading > 65) && (heading <= 75 ) )
			{
				angle = rollSet(myroll, range70);
			}
				
			//80 Grados +/- 5
			if((heading > 75) && (heading <= 85 ))
			{
				angle = rollSet(myroll, range80);
			}
				
			//90 Grados +/- 5
			if((heading > 85) && (heading <= 95 ))
			{
				angle = rollSet(myroll, range90);
			}
				
			//100 Grados +/- 5
			if( (heading > 95) && (heading <= 105 ) )
			{
				angle = rollSet(myroll, range100);	
			}
					
			//110 Grados +/- 5
			if((heading > 105) && (heading <= 115 ))
			{
				angle = rollSet(myroll, range110);	
			}
				
			//120 Grados +/- 5
			if((heading > 115) && (heading <= 125 ))
			{
				angle = rollSet(myroll, range120);		
			}
			
			//130 Grados + 2/ - 5
			if( (heading > 125) && (heading <= 132) )
			{
				angle = rollSet(myroll, range130);
			}
			
			//Caso particular, aqui el heading no varia segun la inclinacion
			if( (heading > 132) && (heading <= 137 ) )
			{
				angle = 0;
			}
				
			//140 Grados +5 /- 2
			if((heading > 137) && (heading <= 145 ))
			{
				angle = rollSet(myroll, range140);
			}
				
			//150 Grados +/- 5
			if((heading > 145) && (heading <= 155 ))
			{
				angle = rollSet(myroll, range150);
			}
				
			//160 Grados +/- 5
			if( (heading > 155) && (heading <= 165 ) )
			{
				angle = rollSet(myroll, range160);
			}
					
			//170 Grados +/- 5
			if((heading > 165) && (heading <= 175 ))
			{
				angle = rollSet(myroll, range170);	
			}
				
			//180 Grados +/- 5
			if((heading > 175) && (heading <= 185 ))
			{
				angle = rollSet(myroll, range180);	
			}
					
			//190 Grados +/- 5
			if( (heading > 185) && (heading <= 195 ) )
			{
				angle = rollSet(myroll, range190);	
			}
						
			//200 Grados +/- 5
			if((heading > 195) && (heading <= 205 ))
			{
				angle = rollSet(myroll, range200);		
			}
				
			//210 Grados +/- 5
			if((heading > 205) && (heading <= 215 ))
			{
				angle = rollSet(myroll, range210);		
			}
						
			//220 Grados +/- 5
			if( (heading > 215) && (heading <= 225 ) )
			{
				angle = rollSet(myroll, range220);			
			}
							
			//230 Grados +/- 5
			if((heading > 225) && (heading <= 235 ))
			{
				angle = rollSet(myroll, range230);			
			}
				
			//240 Grados +/- 5
			if((heading > 235) && (heading <= 245 ))
			{
				angle = rollSet(myroll, range240);			
			}
			
			//250 Grados +/- 5
			if((heading > 245) && (heading <= 255 ))
			{
				angle = rollSet(myroll, range250);
			}
				
			//260 Grados +/- 5
			if((heading > 255) && (heading <= 265 ))
			{
				angle = rollSet(myroll, range260);
			}
			
			//270 Grados +/- 5
			if( (heading > 265) && (heading <= 275 ) )
			{
				angle = rollSet(myroll, range270);
			}
				
			//280 Grados +/- 5
			if( (heading > 275) && (heading <= 285 ) )
			{
				angle = rollSet(myroll, range280);	
			}
					
			//290 Grados +/- 5
			if((heading > 285) && (heading <= 295 ))
			{
				angle = rollSet(myroll, range290);	
			}
				
			//300 Grados +/- 5
			if((heading > 295) && (heading <= 305 ))
			{
				angle = rollSet(myroll, range300);	
			}
					
			//310 Grados +/- 5
			if( (heading > 305) && (heading <= 315 ) )
			{
				angle = rollSet(myroll, range310);		
			}
						
			//320 Grados +/- 5
			if((heading > 315) && (heading <= 325 ))
			{
				angle = rollSet(myroll, range320);		
			}
				
			//330 Grados +/- 5
			if((heading > 325) && (heading <= 335 ))
			{
				angle = rollSet(myroll, range330);		
			}
						
			//340 Grados +/- 5
			if( (heading > 335) && (heading <= 345 ) )
			{
				angle = rollSet(myroll, range340);			
			}
							
			//350 Grados +/- 5
			if((heading > 345) && (heading <= 355 ))
			{
				angle = rollSet(myroll, range350);			
			}
				
			return angle;
		}

		private function rollSet(myroll:Number, range:Array):Number
		{
 		var diff:Number = 0;
		
		//Roll en grados decimales, rango admisible desde -15 a + 15,
		//ya el angulo de roll pasado en realidad aquivle a su doble, ej: 1º roll -> 2º grados, 4,5º roll -> 9º reales
		
		//range, es el array que contiene los valores de ese rango de de orientacion a comparar.
		//range[7] es el valor de referencia para esa orientacion en horizontal sin nada de roll
		
		if((myroll >= -7.5) && (myroll < -6.5))
		{
			diff = range[7] - range[14];
		}
	
		if((myroll >= -6.5) && (myroll < -5.5))
		{
			diff = range[7] - range[13];		
		}
		
		if((myroll >= -5.5) && (myroll < -4.5))
		{
			diff = range[7] - range[12];	
		}
		
		if((myroll >= -4.5) && (myroll < -3.5))
		{
			diff = range[7] - range[11];	
		}
			
		if((myroll >= -3.5) && (myroll < -2.5))
		{
			diff = range[7] - range[10];	
		}
	
		if((myroll >= -2.5) && (myroll < -1.5))
		{
			diff = range[7] - range[9];		
		}
			
		if((myroll >= -1.5) && (myroll < -0.5))
		{

			diff = range[7] - range[8];		
		}
	
		if((myroll >= 0.5) && (myroll < 1.5))
		{
			diff = range[7] - range[6];
		}
			
		if((myroll >= 1.5) && (myroll < 2.5))
		{

			diff = range[7] - range[5];	
		}
	
		if((myroll >= 2.5) && (myroll < 3.5))
		{
			diff = range[7] - range[4];		
		}
	
		if((myroll >= 3.5) && (myroll < 4.5))
		{
			diff = range[7] - range[3];
		}
	
		if((myroll >= 4.5) && (myroll < 5.5))
		{

			diff = range[7] - range[2];
		}
		
		if((myroll >= 5.5) && (myroll < 6.5))
		{
			diff = range[7] - range[1];
		}
	
		if((myroll >= 6.5) && (myroll < 7.5))
		{
			diff = range[7] - range[0];
		}
	
	return diff	
	}

  }
}



