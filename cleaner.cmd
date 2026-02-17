@echo off
title hash-x niggas optimizer
chcp 65001>nul                                       
echo.               
echo dP                         dP                         
echo 88                         88                         
echo 88d888b. .d8888b. .d8888b. 88d888b.          dP.  .dP 
echo 88'  `88 88'  `88 Y8ooooo. 88'  `88 88888888  `8bd8'  
echo 88    88 88.  .88       88 88    88           .d88b.  
echo dP    dP `88888P8 `88888P' dP    dP          dP'  `dP
echo.
echo warning do not close anything let it minimized
echo.
echo do you wanna set it at starup? (y/n)
set /p imput=
if /I %imput% EQU y goto y
if /I %imput% EQU n goto n
:Y
set "startup=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "target=%startup%\pc_optimizer.bat"
if not "%~f0"=="%target%" (
    copy "%~f0" "%target%" >nul
)
:n

taskkill /f /im OneDrive.exe >nul 2>&1
echo closing OneDrive
taskkill /f /im Teams.exe >nul 2>&1
echo closing Teams
taskkill /f /im Discord.exe >nul 2>&1
echo closing Discord
taskkill /f /im Spotify.exe >nul 2>&1
echo closing Spotify
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%i in ("%temp%\*") do rd /s /q "%%i" >nul 2>&1
del /f /q "%localappdata%\Microsoft\Windows\Explorer\thumbcache_*" >nul 2>&1
echo cleaning temp files
ipconfig /flushdns >nul 2>&1
echo flushing dns
wmic process where name="explorer.exe" CALL setpriority 128 >nul 2>&1
cls
echo                           @@@@@@@@@@@@@@@@@@@@@@@@@@@@                             
echo                         .@=                            #@                           
echo                       +@:      optimitzation done        #@                         
echo                       +@:                                #@.                        
echo                       +@:     @   @  @     @  @   %      #@:                        
echo                       +@:     @   @  @  @  @  @   %.     #@:                        
echo                       +@:     @   @  @  @  @  @   %.     #@:                        
echo                       +@:      =+=    -= --    +++       #@:                        
echo                       +@:                                #@:                        
echo                       +@:                                #@:                        
echo                       :+:     ~nya papi hash x on top    +*                         
echo                          %-                            ##                           
echo                            @@@@@@@@@@@@%      =@@@@@@@@                             
echo                                      :@%      =@=                                   
echo                                       @%      =@=                                   
echo                                         ++      :*-                                 
echo                                         ::..    .@+                                 
echo                                           @@    .@+                                 
echo                                             @@@@@@+                                 
echo                                                   .@%                   

:bucle
color a
color b
color c
goto bucle
exit
