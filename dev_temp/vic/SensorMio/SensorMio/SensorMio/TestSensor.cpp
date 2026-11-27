#undef UNICODE

#define WIN32_LEAN_AND_MEAN

#include <windows.h>
#include <winsock2.h>
#include <ws2tcpip.h>
#include <stdlib.h>
#include <stdio.h>
#include <iostream>
#include "Oak.h"
#include <stdexcept>
#include <cstdio>
#include <cassert>


// Need to link with Ws2_32.lib
#pragma comment (lib, "Ws2_32.lib")
// #pragma comment (lib, "Mswsock.lib")

#define DEFAULT_BUFLEN 512
#define DEFAULT_PORT "62200"




////////////////         SENSOR         ////////////////  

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
////////////////         SENSOR         ////////////////  
 



int __cdecl main(void) 
{
	////////////////         CAPCOM         //////////////// 
    WSADATA wsaData;
    int iResult;

    SOCKET ListenSocket = INVALID_SOCKET;
    SOCKET ClientSocket = INVALID_SOCKET;

    struct addrinfo *result = NULL;
    struct addrinfo hints;

    int iSendResult;
    char recvbuf[DEFAULT_BUFLEN];
    int recvbuflen = DEFAULT_BUFLEN;

    // Initialize Winsock
    iResult = WSAStartup(MAKEWORD(2,2), &wsaData);
    if (iResult != 0) 
	{
        printf("WSAStartup fallo, error: %d\n", iResult);
        return 1;
    }

    ZeroMemory(&hints, sizeof(hints));
    hints.ai_family = AF_INET;
    hints.ai_socktype = SOCK_STREAM;
    hints.ai_protocol = IPPROTO_TCP;
    hints.ai_flags = AI_PASSIVE;

    // Resolve the server address and port
    iResult = getaddrinfo(NULL, DEFAULT_PORT, &hints, &result);
    if ( iResult != 0 ) 
	{
        printf("getaddrinfo fallo, error: %d\n", iResult);
        WSACleanup();
        return 1;
    }


    // Create a SOCKET for connecting to server
    ListenSocket = socket(result->ai_family, result->ai_socktype, result->ai_protocol);
    if (ListenSocket == INVALID_SOCKET) 
	{
        printf("El socket fallo, error: %ld\n", WSAGetLastError());
        freeaddrinfo(result);
        WSACleanup();
        return 1;
    }

    // Setup the TCP listening socket
    iResult = bind( ListenSocket, result->ai_addr, (int)result->ai_addrlen);
    if (iResult == SOCKET_ERROR) 
	{
        printf("el ligado TPC-socket, IP fallo, error: %d\n", WSAGetLastError());
        freeaddrinfo(result);
        closesocket(ListenSocket);
        WSACleanup();
        return 1;
    }

    freeaddrinfo(result);

    iResult = listen(ListenSocket, SOMAXCONN);
    if (iResult == SOCKET_ERROR) 
	{
        printf("La escucha fallo, error: %d\n", WSAGetLastError());
        closesocket(ListenSocket);
        WSACleanup();
        return 1;
    }

    // Accept a client socket
    ClientSocket = accept(ListenSocket, NULL, NULL);
    if (ClientSocket == INVALID_SOCKET) 
	{
        printf("El cliente fallo al aceptarlo, error: %d\n", WSAGetLastError());
        closesocket(ListenSocket);
        WSACleanup();
        return 1;
    }

    // No longer need server socket
    closesocket(ListenSocket);
	
	bool first = true;
    // Receive until the peer shuts down the connection

   ////////////////         CAPCOM         ////////////////

   try 
   {
	  ////////////////         SENSOR         ////////////////         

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


	  /*
	  // Pasar al siguiente modo de LED, de 0 a 4, 5 modos en total
      ledMode = (ledMode + 1) % 5; 
      printf("New LED mode: %u\n", ledMode);

      if (!setLedMode(sensor.DevicePath, (ledMode + 1) % 5, true))
	  {
         throw std::runtime_error("Error setting LED mode");
	  }
	  */
	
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
	  ////////////////         SENSOR         ////////////////   
       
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

	   char recvbuf2[30]= "Init Server";


	   // Bucle principal de lectura usando "Interrupt reports" para el muetreo a 100 ms 
	  do
      {
         unsigned short frameNumber(0), Ax(0), Ay(0), Az(0), Mx(0), My(0), Mz(0);
         if (!readPSensorState(sensor.DevicePath, frameNumber, Ax, Ay, Az, Mx, My, Mz))
		 {
            throw std::runtime_error("Error leyendo el sensor en esta vuelta");
		 }

		 
		 // = float(frameNumber) * 0.001f
		 if(Ax > 32768)
		 {
			AXi = Ax - 65536;
		 }
		 else
		 {
			AXi = Ax;
		 }

		 if(Ay > 32768)
		 {
			AYi = Ay - 65536;
		 }
		 else
		 {
			AYi = Ay;
		 }

		 if(Az > 32768)
		 {
			AZi = Az - 65536;
		 }
		 else
		 {
			AZi = Az;
		 }
		 
		 if(Mx > 32768)
		 {
			MXi = Mx - 65536;
		 }
		 else
		 {
			MXi = Mx;
		 }

		 if(My > 32768)
		 {
			MYi = My - 65536;
		 }
		 else
		 {
			MYi = My;
		 }

		 if(Mz > 32768)
		 {
			MZi = Mz - 65536;
		 }
		 else
		 {
			MZi = Mz;
		 }

		 AXf = AXi * 0.001f;
		 AYf = AYi * 0.001f;
		 AZf = AZi * 0.001f;
		 MXf = MXi * 0.0001f;
		 MYf = MYi * 0.0001f;
		 MZf = MZi * 0.0001f;
		 
		 ////////////////         CAPCOM         ////////////////
		 iResult = recv(ClientSocket, recvbuf, recvbuflen, 0);
         if (iResult > 0) 
		 {
			
			char recvbuf3[DEFAULT_BUFLEN]= "";

			if(first)
			{
				//Mesaje para flash en la primera pasada
				first = false;
				strcpy_s(recvbuf2, "Init Server");
			}
			else
			{
				char str[512];
				char num[32];
				strcpy_s(str, "Ax");

				sprintf_s(num,"%4.4f", AXf);
				strcat_s(str, num);
				strcat_s(str, "Ay");

				sprintf_s(num,"%4.4f", AYf);
				strcat_s(str, num);
				strcat_s(str, "Az");

				sprintf_s(num,"%4.4f", AZf);
				strcat_s(str, num);
				strcat_s(str, "Mx");

				sprintf_s(num,"%4.4f", MXf);
				strcat_s(str, num);
				strcat_s(str, "My");

				sprintf_s(num,"%4.4f", MYf);
				strcat_s(str, num);
				strcat_s(str, "Mz");

				sprintf_s(num,"%4.4f", MZf);
				strcat_s(str, num);

				sprintf_s(recvbuf3, str);
			}


            iSendResult = send( ClientSocket, recvbuf3, iResult, 0 );

            if (iSendResult == SOCKET_ERROR) 
			{
                printf("Fallo al enviar desde Cpp, error: %d\n", WSAGetLastError());
                closesocket(ClientSocket);
                WSACleanup();
                return 1;
            }
        }
        else if (iResult == 0)
		{
            printf("Connection closing...\n");
		}
        else  
		{
            printf("Peticion desde Flash fallada, error: %d\n", WSAGetLastError());
            closesocket(ClientSocket);
            WSACleanup();
            return 1;
        }

		////////////////         CAPCOM         ////////////////
      }
	  while(iResult > 0);
	
	// shutdown the connection since we're done
    iResult = shutdown(ClientSocket, SD_SEND);
    if (iResult == SOCKET_ERROR) 
	{
        printf("El cierre fallo, error: %d\n", WSAGetLastError());
        closesocket(ClientSocket);
        WSACleanup();
        return 1;
    }

    // cleanup
    closesocket(ClientSocket);
    WSACleanup();

   }
   catch (std::runtime_error const& e)
   {
      printf("%s\n", e.what());
      return 1;
   }
   
   return 0;
}
