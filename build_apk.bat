@echo off

echo Cleaning project...
call flutter clean

if exist build (
 rmdir /s /q build
)

echo Getting packages...
call flutter pub get

echo Building APK...
call flutter build apk --release

echo Creating output folder...
if not exist D:\1_Projects\TechnoZman\Y2Worry_Project\Ytoworry_apk\yTOworry_JOIN (
 mkdir D:\1_Projects\TechnoZman\Y2Worry_Project\Ytoworry_apk\yTOworry_JOIN
)

echo Copying APK...
copy build\app\outputs\flutter-apk\app-release.apk D:\1_Projects\TechnoZman\Y2Worry_Project\Ytoworry_apk\yTOworry_JOIN\yTowoory_JOIN_v1.1.apk

echo Build completed successfully!
pause