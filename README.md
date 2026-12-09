# Grandpa Launcher

Grandpa Launcher es un launcher de Android sencillo y legible para abuelos, tías y cualquier persona que quiera un teléfono fácil de usar.

Está basado en [Elder Launcher](https://github.com/itsarjunsinh/elder_launcher) de Arjunsinh Jadeja (licencia MIT), actualizado a Flutter 3 y Android 16.

Permite fijar en la pantalla de inicio las apps y los contactos favoritos para abrirlos o llamarles con un toque.

<span>
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" height="350" alt="Homescreen with favourite apps">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/2.png" height="350" alt="Homescreen with favourite contacts">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/3.png" height="350" alt="App Drawer">
</span>

## Instalar

Cada cambio en GitHub compila un APK en GitHub Actions. Ábrelo en la pestaña **Actions**, entra a la última ejecución correcta y descarga el artefacto `grandpa-launcher-apk`. Después instálalo en el teléfono y elige Grandpa Launcher como app de inicio.

## Tecnología

Hecho con [Flutter](https://flutter.dev). Usa estos paquetes:

* [flutter_contacts](https://pub.dev/packages/flutter_contacts) para leer los contactos
* [installed_apps](https://pub.dev/packages/installed_apps) para listar y abrir las apps

Las traducciones están en `lib/l10n/*.arb` y se generan con el plugin **Flutter Intl** ([VS Code](https://marketplace.visualstudio.com/items?itemName=localizely.flutter-intl), [IntelliJ](https://plugins.jetbrains.com/plugin/13666-flutter-intl)). Si el idioma del teléfono no está traducido, la app usa español.

## More Screenshots
<span>
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/4.png" height="350" alt="Homescreen call shortcut dialog">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/5.png" height="350" alt="Favourite App selection screen">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/6.png" height="350" alt="Favourite Contacts reorder screen">
</span>
<br/>

### Dark mode (Android 10+)
Can be enabled from system settings

<span>
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/7.png" height="350" alt="Dark Mode: Homescreen with favourite apps">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/8.png" height="350" alt="Dark Mode: Homescreen with favourite contacts">
<img src="fastlane/metadata/android/en-US/images/phoneScreenshots/9.png" height="350" alt="Dark Mode: App Drawer">
</span>

## Licencia

Este proyecto usa la [licencia MIT](LICENSE). El código original es © 2020 Arjunsinh Shridevsinh Jadeja.
