#undef UNICODE

#include <stdlib.h>
#include <stdio.h>
#include <iostream>
#include "Oak.h"
#include <stdexcept>
#include <math.h>
#include <ctime>

#include <cassert>

	/////////////////////////////////////////////////////////////
		const double PI = 3.1415926;
		//Number of samples to calculate the mean value
		const int SAMPLEMEAN = 20;

		// Actual values of the sensor formated for its use
		float Heading = 0;
		float Roll = 0;
		float Pitch = 0;
		
		// Acc sensor raw values
		float Ax = 0;
		float Ay = 0;
		float Az = 0;
		
		// Magnetic sensor raw values
		float Mx = 0;
		float My = 0;
		float Mz = 0;
		
		// Acc sensor raw values normalized [-1,+1]
		float NormaAx = 0;
		float NormaAy = 0;
		float NormaAz = 0;
		
		// Magnetic sensor raw values normalized [-1,+1]
		float NormaMx = 0;
		float NormaMy = 0;
		float NormaMz = 0;
		
		//Array that hold the acumulated roll and heading difference for dumping purposes
		float rollvalues[SAMPLEMEAN];
		float headvalues[SAMPLEMEAN];
		
		float diffHeadAverage = 0;
		float rollAverage = 0;
		
		//Current counter of the heading and roll
		static int counterH = 0;
		static int counterR = 0;
		
		bool validRoll = false;
		bool validHead = false;

		float range10[] = {8,9,8,8,8,9,10,10,11,11,12,13,14,15,17}; 
		float range20[] = {15,14,15,15,16,17,19,20,22,24,25,26,29,31,34};
		float range30[] = {23,24,25,26,27,28,29,30,32,34,36,39,42,45,50};
		float range40[] = {26,28,30,32,34,36,38,40,43,47,50,54,60,65,71};
		float range50[] = {32,34,36,38,40,42,47,50,55,60,65,70,75,80,88};
		float range60[] = {38,40,43,44,48,52,55,60,65,73,79,83,85,91,94};
		float range70[] = {48,50,52,54,57,60,67,70,75,80,84,87,91,94,97};
		float range80[] = {56,58,60,62,65,70,74,80,88,92,94,96,98,100,102};
		float range90[] = {60,65,70,70,80,83,90,90,93,95,98,100,102,104,106};
		float range100[] = {78,80,86,91,96,97,97,100,101,103,106,108,109,111,112};
		float range110[] = {90,92,97,99,102,104,108,110,113,114,116,117,118,119,119};
		float range120[] = {99,103,109,111,114,117,119,120,121,122,123,124,125,126,126};
		float range130[] = {122,128,130,130,130,132,130,130,131,131,131,131,132,132,132};
		float range140[] = {150,145,142,144,143,142,141,140,141,140,139,139,138,138,138};
		float range150[] = {167,160,158,156,154,152,149,150,149,148,147,146,145,145,144}; 
		float range160[] = {178,172,171,167,165,163,162,160,159,157,155,154,155,154,154};
		float range170[] = {186,179,176,178,173,172,171,170,169,168,167,166,164,163,161};
		float range180[] = {200,195,191,189,186,183,182,180,179,176,175,173,172,171,170};
		float range190[] = {208,206,202,198,196,194,192,190,188,186,184,182,181,180,178};
		float range200[] = {220,212,210,208,206,204,202,200,198,196,194,192,190,189,187};
		float range210[] = {224,222,220,218,216,214,213,210,208,206,204,202,201,198,196};
		float range220[] = {240,235,234,230,229,225,223,220,218,216,215,213,211,210,208};
		float range230[] = {250,246,243,240,239,236,235,230,227,225,223,222,220,217,215};
		float range240[] = {259,256,253,251,247,244,242,240,235,233,229,226,222,220,217};
		float range250[] = {268,266,263,260,259,257,253,250,247,244,241,239,236,234,230};
		float range260[] = {276,275,272,270,267,266,261,260,255,254,251,246,243,240,240};
		float range270[] = {284,282,280,279,278,276,272,270,268,265,260,258,255,253,249};
		float range280[] = {294,290,288,289,287,285,282,280,276,274,270,264,262,264,260};
		float range290[] = {304,302,300,299,297,295,292,290,286,283,281,277,272,269,268};
		float range300[] = {311,309,308,307,305,303,301,300,299,296,293,290,288,284,282};
		float range310[] = {320,318,316,315,314,312,311,310,309,306,303,301,298,293,285};
		float range320[] = {328,327,326,325,324,323,321,320,313,315,312,310,309,306,304};
		float range330[] = {338,337,336,334,333,332,331,330,329,327,325,324,322,318,315};
		float range340[] = {345,344,342,341,341,340,341,340,339,338,337,336,332,331,334};
		float range350[] = {353,353,353,352,351,350,350,350,350,350,349,348,347,346,345};
		///////////////////////////////////////////


bool readPSensorState(char* devicePath, unsigned short& outFrameNumber,
						unsigned short& accX, unsigned short& accY, unsigned short& accZ, 
							  unsigned short& magX, unsigned short& magY, unsigned short& magZ  )
{
   unsigned char buffer[33];

   if (!Oak_GetInReport(devicePath, buffer, 33, 65535))
   {
      return false;
   }

   // buffer[0] is the report number (0), actual data starts at buffer[1]
   outFrameNumber = (unsigned short)buffer[1] | (((unsigned short)(buffer[2])) << 8);
   accX = (unsigned short)buffer[3] | (((unsigned short)(buffer[4])) << 8);
   accY = (unsigned short)buffer[5] | (((unsigned short)(buffer[6])) << 8);
   accZ = (unsigned short)buffer[7] | (((unsigned short)(buffer[8])) << 8);
   magX = (unsigned short)buffer[9] | (((unsigned short)(buffer[10])) << 8);
   magY = (unsigned short)buffer[11] | (((unsigned short)(buffer[12])) << 8);
   magZ = (unsigned short)buffer[13] | (((unsigned short)(buffer[14])) << 8);

   return true;
}


//**********************************************************************************************************************
/// \brief Get the report rate of the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[out] outReportRate Upon function exit, if the function returns true this variable hold the retrieved value 
/// of the report rate
/// \param[in] persistent If set to true, the report rate will be retrieved FLASH, otherwise it will be retrieved from 
/// RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool getReportRate(char* devicePath, unsigned short& outReportRate, bool persistent)
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x01 /* Get */, persistent ? 0x01 : 0x00, 0x02, 0x00, 0x00 };
   if (!Oak_Feature(devicePath, buffer, true))
      return false;
   outReportRate = (unsigned short)(buffer[2]) | ((unsigned short)(buffer[3]) << 8);
   return true;
}
 
 
//**********************************************************************************************************************
/// \brief Set the report rate for  the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[in] reportRate The new value for the report mode, in milliseconds
/// \param[in] persistent If set to true, the report rate will be stored in FLASH, otherwise it will be stored in RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool setReportRate(char* devicePath, unsigned short reportRate, bool persistent)
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x00 /* Set */, persistent ? 0x01 : 0x00, 0x02, 0x00, 0x00, 
      (unsigned char)(reportRate), (unsigned char)(reportRate >> 8)};
   return Oak_Feature(devicePath, buffer, false);
}
 
 
//**********************************************************************************************************************
/// \brief Get the sample rate of the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[out] outSampleRate Upon function exit, if the function returns true this variable hold the retrieved value 
/// of the sample rate
/// \param[in] persistent If set to true, the sample rate will be retrieved FLASH, otherwise it will be retrieved from 
/// RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool getSampleRate(char* devicePath, unsigned short& outSampleRate, bool persistent)
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x01 /* Get */, persistent ? 0x01 : 0x00, 0x02, 0x01, 0x00 };
   if (!Oak_Feature(devicePath, buffer, true))
      return false;
   outSampleRate = (unsigned short)(buffer[2]) | ((unsigned short)(buffer[3]) << 8);
   return true;
}
 
 
//**********************************************************************************************************************
/// \brief Set the sample rate for  the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[in] sampleRate The new value for the report mode, in milliseconds
/// \param[in] persistent If set to true, the sample rate will be stored in FLASH, otherwise it will be stored in RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool setSampleRate(char* devicePath, unsigned short sampleRate, bool persistent)
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x00 /* Set */, persistent ? 0x01 : 0x00, 0x02, 0x01, 0x00, 
      (unsigned char)(sampleRate), (unsigned char)(sampleRate >> 8)};
   return Oak_Feature(devicePath, buffer, false);
}
 
 
//**********************************************************************************************************************
/// \brief Get the report mode of the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[out] outReportMode Upon function exit, if the function returns true this variable hold the retrieved value 
/// of the report mode
/// \param[in] persistent If set to true, the report mode will be retrieved FLASH, otherwise it will be retrieved from 
/// RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool getReportMode(char* devicePath, unsigned char& outReportMode, bool persistent)
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x01 /* Get */, persistent ? 0x01 : 0x00, 0x01, 0x00, 0x00 };
   if (!Oak_Feature(devicePath, buffer, true))
      return false;
   outReportMode = buffer[2];
   return true;
}
 
 
//**********************************************************************************************************************
/// \brief Set the report mode for  the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[in] reportMode The new value for the report mode, in milliseconds
/// \param[in] persistent If set to true, the report mode will be stored in FLASH, otherwise it will be stored in RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool setReportMode(char* devicePath, unsigned char reportMode, bool persistent)
{
   assert(reportMode <= 2);
   unsigned char buffer[33] = { 0x00 /* report number */, 0x00 /* Set */, persistent ? 0x01 : 0x00, 0x01, 0x00, 0x00,
      reportMode };
   return Oak_Feature(devicePath, buffer, false);
}


//**********************************************************************************************************************
/// \brief Set the LED mode for the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[in] ledMode The new value for the LED mode. Refer to the device data sheet for the list of LED modes
/// \param[in] persistent If set to true, the LED mode will be stored in FLASH, otherwise it will be stored in RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool setLedMode(char* devicePath, unsigned char ledMode, bool persistent)
{
   assert(ledMode < 5); 
   unsigned char buffer[33] = { 0x00 /* report number */, 0x00 /* Set */, persistent ? 0x01 : 0x00, 0x01, 0x01, 0x00, 
                               ledMode};
   return Oak_Feature(devicePath, buffer, false);
}
 
 
//**********************************************************************************************************************
/// \brief Set the LED mode for the given sensor
///
/// \param[in] devicePath The path to the device
/// \param[out] outLedMode Upon function exit, if the function returns true this variable hold the retrieved value of the 
/// LED mode
/// \param[in] persistent If set to true, the LED mode will be retrieved FLASH, otherwise it will be retrieved from RAM
/// \return true if and only if the operation completed successfully
//**********************************************************************************************************************
bool getLedMode(char* devicePath, unsigned char& outLedMode, bool persistent) 
{
   unsigned char buffer[33] = { 0x00 /* report number */, 0x01 /* Get */, persistent ? 0x01 : 0x00, 0x01, 0x01, 0x00 };
   if (!Oak_Feature(devicePath, buffer, true))
      return false;
   outLedMode = buffer[2];
   return true;
}

		float rollSet(float myroll, float range[])
		{
 		float diff  = 0;
		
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
	
	return diff;
	}

		//Roll and heading values passed in degress 
		float checkAngleDiff(float myroll, float myHeading)
		{
			float angle = myHeading;
			
			//0 Grados +/- 5
			if( ( (myHeading <= 5) && (myHeading >= 0 ) ) || ( (myHeading >= 360) && (myHeading >= 365 ) ) )
			{
				angle = 0;
			}
			
			//10 Grados +/- 5
			if( ( myHeading > 5 ) && (myHeading <= 15) )
			{
				angle = rollSet(myroll, range10);
			}
			
			//20 Grados +/- 5
			if( (myHeading > 15) && (myHeading <= 25 ) )
			{
				angle = rollSet(myroll, range20);
			}
				
			//30 Grados +/- 5
			if((myHeading > 25) && (myHeading <= 35 ))
			{
				angle = rollSet(myroll, range30);	
			}
			
			//40 Grados +/- 5
			if( (myHeading > 35) && (myHeading <= 45 ) )
			{
				angle = rollSet(myroll, range40);
			}
				
			//50 Grados +/- 5
			if((myHeading > 45) && (myHeading <= 55 ))
			{
				angle = rollSet(myroll, range50);
			}
				
			//60 Grados +/- 5
			if((myHeading > 55) && (myHeading <= 65 ))
			{
				angle = rollSet(myroll, range60);
			}
			
			//70 Grados +/- 5
			if( (myHeading > 65) && (myHeading <= 75 ) )
			{
				angle = rollSet(myroll, range70);
			}
				
			//80 Grados +/- 5
			if((myHeading > 75) && (myHeading <= 85 ))
			{
				angle = rollSet(myroll, range80);
			}
				
			//90 Grados +/- 5
			if((myHeading > 85) && (myHeading <= 95 ))
			{
				angle = rollSet(myroll, range90);
			}
				
			//100 Grados +/- 5
			if( (myHeading > 95) && (myHeading <= 105 ) )
			{
				angle = rollSet(myroll, range100);	
			}
					
			//110 Grados +/- 5
			if((myHeading > 105) && (myHeading <= 115 ))
			{
				angle = rollSet(myroll, range110);	
			}
				
			//120 Grados +/- 5
			if((myHeading > 115) && (myHeading <= 125 ))
			{
				angle = rollSet(myroll, range120);		
			}
			
			//130 Grados + 2/ - 5
			if( (myHeading > 125) && (myHeading <= 132) )
			{
				angle = rollSet(myroll, range130);
			}
			
			//Caso particular, aqui el heading no varia segun la inclinacion
			if( (myHeading > 132) && (myHeading <= 137 ) )
			{
				angle = 0;
			}
				
			//140 Grados +5 /- 2
			if((myHeading > 137) && (myHeading <= 145 ))
			{
				angle = rollSet(myroll, range140);
			}
				
			//150 Grados +/- 5
			if((myHeading > 145) && (myHeading <= 155 ))
			{
				angle = rollSet(myroll, range150);
			}
				
			//160 Grados +/- 5
			if( (myHeading > 155) && (myHeading <= 165 ) )
			{
				angle = rollSet(myroll, range160);
			}
					
			//170 Grados +/- 5
			if((myHeading > 165) && (myHeading <= 175 ))
			{
				angle = rollSet(myroll, range170);	
			}
				
			//180 Grados +/- 5
			if((myHeading > 175) && (myHeading <= 185 ))
			{
				angle = rollSet(myroll, range180);	
			}
					
			//190 Grados +/- 5
			if( (myHeading > 185) && (myHeading <= 195 ) )
			{
				angle = rollSet(myroll, range190);	
			}
						
			//200 Grados +/- 5
			if((myHeading > 195) && (myHeading <= 205 ))
			{
				angle = rollSet(myroll, range200);		
			}
				
			//210 Grados +/- 5
			if((myHeading > 205) && (myHeading <= 215 ))
			{
				angle = rollSet(myroll, range210);		
			}
						
			//220 Grados +/- 5
			if( (myHeading > 215) && (myHeading <= 225 ) )
			{
				angle = rollSet(myroll, range220);			
			}
							
			//230 Grados +/- 5
			if((myHeading > 225) && (myHeading <= 235 ))
			{
				angle = rollSet(myroll, range230);			
			}
				
			//240 Grados +/- 5
			if((myHeading > 235) && (myHeading <= 245 ))
			{
				angle = rollSet(myroll, range240);			
			}
			
			//250 Grados +/- 5
			if((myHeading > 245) && (myHeading <= 255 ))
			{
				angle = rollSet(myroll, range250);
			}
				
			//260 Grados +/- 5
			if((myHeading > 255) && (myHeading <= 265 ))
			{
				angle = rollSet(myroll, range260);
			}
			
			//270 Grados +/- 5
			if( (myHeading > 265) && (myHeading <= 275 ) )
			{
				angle = rollSet(myroll, range270);
			}
				
			//280 Grados +/- 5
			if( (myHeading > 275) && (myHeading <= 285 ) )
			{
				angle = rollSet(myroll, range280);	
			}
					
			//290 Grados +/- 5
			if((myHeading > 285) && (myHeading <= 295 ))
			{
				angle = rollSet(myroll, range290);	
			}
				
			//300 Grados +/- 5
			if((myHeading > 295) && (myHeading <= 305 ))
			{
				angle = rollSet(myroll, range300);	
			}
					
			//310 Grados +/- 5
			if( (myHeading > 305) && (myHeading <= 315 ) )
			{
				angle = rollSet(myroll, range310);		
			}
						
			//320 Grados +/- 5
			if((myHeading > 315) && (myHeading <= 325 ))
			{
				angle = rollSet(myroll, range320);		
			}
				
			//330 Grados +/- 5
			if((myHeading > 325) && (myHeading <= 335 ))
			{
				angle = rollSet(myroll, range330);		
			}
						
			//340 Grados +/- 5
			if( (myHeading > 335) && (myHeading <= 345 ) )
			{
				angle = rollSet(myroll, range340);			
			}
							
			//350 Grados +/- 5
			if((myHeading > 345) && (myHeading <= 355 ))
			{
				angle = rollSet(myroll, range350);			
			}
				
			return angle;
		}

		//  --- SENSOR DATA MODELING ---
		
		float getRealHeading(float oldHead)
		{
			//From +- 90 -> +- 0 to +0 -> 360
			float out = oldHead;
			
			//Sensor con el chip en horizontal y chip mirando hacia arriba	Mz < 0, por defecto
			
			//Primer Cuadrante
			if((Mx >= 0) && (My <= 0))
			{
				out = (float)(((PI/2) + oldHead));//rad
			}
			
			//Segundo Cuadrante
			if((Mx >= 0) && (My >= 0))
			{
				out = (float)((PI/2) + (oldHead/2));//rad
			}
			
			//Tercer Cuadrante
			if((Mx < 0) && (My >= 0))
			{
				out = (float)(PI + (PI/4) + oldHead);//rad
			}
			
			//Cuarto Cuadrante
			if((Mx < 0) && (My <= 0))
			{
				out = (float)(((5/4) * PI ) + ((3/2) * (oldHead) ));//rad
			}
			
			return out;
		}

		//  --- SENSOR DATA CHECKING ---
		
		bool checkPitch(float p)
		{
			bool ok = true;
			
			if( (p > 1) || (p < - 1) )
			{	
				printf("----------> Error plano\n");//errorHorizontal.visible = true;
				ok = false;
			}
			else
			{
				//errorHorizontal.visible = false;
			}
			
			return ok;
		}
		
		bool checkRoll(float r)
		{
			bool ok = false;
			
			if( (r <= 7.5) && (r >= -7.5) )
			{
				ok = true;
				//errorAngles.visible = false;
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
				printf("----------> Error angulos\n");//errorAngles.visible = true;
				ok = false;
			}
			return ok;
		}

		//  --- AUX MATH FUNCTIONS ---
		
		float getCuadrant(float heading_Rad)
		{
			float temp= 0;
			float out = 0;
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
		
		float dumpValues(float arrVals[])
		{
			float out = 0;
			
			for(int i=0; i < SAMPLEMEAN; i++)
			{
				out = out + arrVals[i];
			}

			out = out/SAMPLEMEAN;

			return out;
		}
		
		void acotarValores()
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
		
		void normaAcc()
		{
			//Normalizo los valores acelerometro de -2 -> +2 al rango -1 -> +1
			NormaAx = (((2 * Ax) + 4)/4) - 1;
			
			NormaAy = (((2 * Ay) + 4)/4) - 1;
			
			NormaAz = (((2 * Az) + 4)/4) - 1;
		}
		
		void normaMag()
		{
			//Normalizo los valores magneticos de -2,5 -> 2,5 al rango -1 -> +1
			NormaMx = (float)((((2.5 * Mx) + 5)/5) - 1);
			
			NormaMy = (float)((((2.5 * My) + 5)/5) - 1);
			
			NormaMz = (float)((((2.5 * Mz) + 5)/5) - 1);
		}

		void UpdateSensorData()
		{
			float lastHeading = Heading;
			
			diffHeadAverage = 0;
			rollAverage = 0;
			
			acotarValores();
			normaAcc();
			normaMag();
			
			Pitch = asin(-NormaAx);                //Pitch value in RAD 
			Roll = asin(NormaAy/cos(Pitch));	//Roll value in RAD
			
			Pitch = (float)(((Pitch * 180) / PI));     //Pitch value in DEG   
			Roll = (float)(((Roll * 180) / PI));       //Roll value in DEG
			
			checkPitch(Pitch);   //validPicht = checkPitch(Pitch);
			validRoll = checkRoll(Roll);
			
			if( (Mx != 0) && validRoll )
			{
				//prevents division by 0
				Heading = atan(My / Mx);
				
				//cuts the sensor invalid values for the atan => [-p1/2,pi/2]
				if( (Heading <= (PI/2)) || (Heading >= (-PI/2)) )
				{
					Heading = getRealHeading(Heading);     //Heading value in RAD
					Heading = (float)(((Heading * 180) / PI)); //Heading value in DEG
					
					Heading = Heading + checkAngleDiff(Roll, Heading);
					if(Heading > 360)
					{
						Heading = Heading - 360;
					}
					if(Heading < 0)
					{
						Heading = Heading + 360;
					}
					
					//Calutate the panorama offset in the X axis
					float diffHead = 0;
					
					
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
		}

int main(void) 
{    
	  double dif;

	 
      // Try to open a Oak  sensor (USB PID 0x15)
      tOakSensor sensor;
      if (!Oak_FindSensor(0x15, 00, 00, 00, 00, 00, 00, &sensor))
	  {
         throw std::runtime_error("No Oak P sensor found");
	  }

	  // Display some informations about the sensor
      printf("Found a Oak P sensor\nUser Device Name: %s\nSerial Number: %s\n", sensor.UserDeviceName, sensor.SN) ;

	  unsigned char ledMode;
      if (!getLedMode(sensor.DevicePath, ledMode, true))
	  {
         throw std::runtime_error("Error getting LED mode");
	  }

	  // Ver como esta el LED
      printf("Current LED mode: %u\n", ledMode);
	
	  // Set the report mode to 'After Sampling'
      if (!setReportMode(sensor.DevicePath, 0, true))
	  {
         throw std::runtime_error("Error setting the report mode");
	  }
 
      // Ajuste del rango de muestreo a 40 ms / no usado en modo after sampling => 12 muestras por segundos ~ 76 ms
      if (!setSampleRate(sensor.DevicePath, 40, true))
	  {
         throw std::runtime_error("Error setting sample rate");
	  }
       
	   float AXf = 0;
	   float AYf = 0;
	   float AZf = 0;
	   float MXf = 0;
	   float MYf = 0;
	   float MZf = 0;
	  
	   int AXi = 0;
	   int AYi = 0;
	   int AZi = 0;
	   int MXi = 0;
	   int MYi = 0;
	   int MZi = 0;


	   // Bucle principal de lectura usando "Interrupt reports" para el muetreo a 100 ms 
	  do
	  {
		const clock_t begin_time = clock();

		 //Read values from the sensor
         unsigned short frameNumber(0), rawAx(0), rawAy(0), rawAz(0), rawMx(0), rawMy(0), rawMz(0);
         if (!readPSensorState(sensor.DevicePath, frameNumber, rawAx, rawAy, rawAz, rawMx, rawMy, rawMz))
		 {
            throw std::runtime_error("Error leyendo el sensor en esta vuelta");
		 }

		 //check if the number are negative in the oiginal format and replace for regular negative values
		 if(rawAx > 32768)
		 {
			AXi = rawAx - 65536;
		 }
		 else
		 {
			AXi = rawAx;
		 }

		 if(rawAy > 32768)
		 {
			AYi = rawAy - 65536;
		 }
		 else
		 {
			AYi = Ay;
		 }

		 if(rawAz > 32768)
		 {
			AZi = rawAz - 65536;
		 }
		 else
		 {
			AZi = rawAz;
		 }
		 
		 if(rawMx > 32768)
		 {
			MXi = rawMx - 65536;
		 }
		 else
		 {
			MXi = rawMx;
		 }

		 if(rawMy > 32768)
		 {
			MYi = rawMy - 65536;
		 }
		 else
		 {
			MYi = rawMy;
		 }

		 if(rawMz > 32768)
		 {
			MZi = rawMz - 65536;
		 }
		 else
		 {
			MZi = rawMz;
		 }

		 //Scale down theirs magnitudes
		 AXf = AXi * 0.001f;
		 AYf = AYi * 0.001f;
		 AZf = AZi * 0.001f;
		 MXf = MXi * 0.0001f;
		 MYf = MYi * 0.0001f;
		 MZf = MZi * 0.0001f;

		 Ax = AXf;
		 Ay = AYf;
		 Az = AZf;
		 Mx = MXf;
		 My = MYf;
		 Mz = MZf;
		 

		// debug
		// printf("------------\n");
		// printf("ax %f\n", Ax);
		// printf("************\n");
		// printf("mx %f\n", Mx);

		UpdateSensorData();

		//debug
		dif = float( clock() - begin_time ) /  CLOCKS_PER_SEC;
	    printf ("Time: %2.5f seconds\n", dif);

	}
	while(1);
   
   return 0;
}