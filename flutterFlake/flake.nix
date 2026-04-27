# {
#   description = "first dev environment on nix yeeeey";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
#   };
#   outputs = { self, nixpkgs }: 
#   let
#   system = "x86_64-linux";
#   pkgs = nixpkgs.legacyPackages.x86_64-linux;
#   in
#   {
#
#     devShells.x86_64-linux.default = pkgs.mkShell  {
#       buildInputs = with pkgs; [ 
#           flutter
#           android-tools
#           android-studio
#           cmake ninja pkg-config
#
#       ];
#       shellHook = ''
#           export ANDROID_SDK_ROOT=${pkgs.android-tools}
#         '';
#     };
#   };
# }

# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions = [ "34" ];
#           buildToolsVersions = [ "34.0.0" ];
#           includeEmulator = true;
#           includeSystemImages = true;
#           systemImageTypes = [ "google_apis_playstore" ];
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#           ];
#
#           ANDROID_SDK_ROOT = "${androidSdk.androidsdk}/libexec/android-sdk";
#           ANDROID_HOME = "$ANDROID_SDK_ROOT";
#           GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk.androidsdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
#
#           shellHook = ''
#             # Set up Android SDK licenses
#             mkdir -p $ANDROID_SDK_ROOT/licenses
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > $ANDROID_SDK_ROOT/licenses/android-sdk-license
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > $ANDROID_SDK_ROOT/licenses/android-sdk-arm-dbt-license
#
#             # Java home setup
#             export JAVA_HOME=$(dirname $(dirname $(command -v java)))
#             export PATH="$JAVA_HOME/bin:$PATH"
#
#             echo "Flutter SDK: $(flutter --version)"
#           '';
#         };
#       });
# }
# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions = [ "34" ];
#           buildToolsVersions = [ "34.0.0" ];
#           includeEmulator = true;
#           includeSystemImages = true;
#           systemImageTypes = [ "google_apis_playstore" ];
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#           ];
#
#           ANDROID_SDK_ROOT = "${androidSdk.androidsdk}/libexec/android-sdk";
#           GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk.androidsdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
#
#           shellHook = ''
#             # Set up Android SDK licenses in a writable project directory
#             export ANDROID_HOME="$PWD/.android"
#             mkdir -p "$ANDROID_HOME/licenses"
#             
#             # Accept required licenses
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > "$ANDROID_HOME/licenses/android-sdk-license"
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > "$ANDROID_HOME/licenses/android-sdk-arm-dbt-license"
#
#             # Java home setup
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#
#             echo "Android licenses configured in: $ANDROID_HOME"
#             echo "Flutter SDK: $(flutter --version)"
#           '';
#         };
#       });
# }
# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions = [ "34" ];
#           buildToolsVersions = [ "34.0.0" ];
#           includeEmulator = true;
#           includeSystemImages = true;
#           systemImageTypes = [ "google_apis_playstore" ];
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#             
#             # Add wrapper for avdmanager
#             (writeShellScriptBin "avdmanager" ''
#               export JAVA_HOME=${pkgs.jdk17.home}
#               exec ${androidSdk.androidsdk}/libexec/android-sdk/cmdline-tools/11.0/bin/avdmanager "$@"
#             '')
#           ];
#
#           ANDROID_SDK_ROOT = "${androidSdk.androidsdk}/libexec/android-sdk";
#           GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk.androidsdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
#
#           shellHook = ''
#             # Set up Android SDK licenses in a writable project directory
#             export ANDROID_HOME="$PWD/.android"
#             mkdir -p "$ANDROID_HOME/licenses"
#             
#             # Accept required licenses
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > "$ANDROID_HOME/licenses/android-sdk-license"
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > "$ANDROID_HOME/licenses/android-sdk-arm-dbt-license"
#
#             echo "Android licenses configured in: $ANDROID_HOME"
#             echo "Flutter SDK: $(flutter --version)"
#           '';
#         };
#       });
# }
# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions = [ "34" ];
#           buildToolsVersions = [ "34.0.0" ];
#           includeEmulator = true;
#           includeSystemImages = true;
#           systemImageTypes = [ "google_apis_playstore" ];
#         };
#
#         # Create a wrapper for emulator commands
#         android-tools-wrapper = pkgs.writeShellScriptBin "android-tools" ''
#           export ANDROID_HOME="$PWD/.android"
#           export ANDROID_SDK_ROOT="${androidSdk.androidsdk}/libexec/android-sdk"
#           export JAVA_HOME=${pkgs.jdk17.home}
#           ${androidSdk.androidsdk}/libexec/android-sdk/emulator/emulator "$@"
#         '';
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#             android-tools-wrapper
#           ];
#
#           shellHook = ''
#             # Set up Android SDK licenses in a writable project directory
#             export ANDROID_HOME="$PWD/.android"
#             mkdir -p "$ANDROID_HOME/licenses"
#             mkdir -p "$ANDROID_HOME/avd"
#             
#             # Accept required licenses
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > "$ANDROID_HOME/licenses/android-sdk-license"
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > "$ANDROID_HOME/licenses/android-sdk-arm-dbt-license"
#
#             # Java home setup
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#
#             # Set paths for AVD detection
#             export ANDROID_SDK_ROOT="${androidSdk.androidsdk}/libexec/android-sdk"
#             export ANDROID_AVD_HOME="$ANDROID_HOME/avd"
#
#             echo "Android environment configured in: $ANDROID_HOME"
#             echo "Flutter SDK: $(flutter --version)"
#             echo "Use 'android-tools -list-avds' to see available emulators"
#             echo "Use 'android-tools -avd pixel_playstore' to start your emulator"
#           '';
#         };
#       });
# }
# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions = [ "34" ];
#           buildToolsVersions = [ "34.0.0" ];
#           includeEmulator = true;
#           includeSystemImages = true;
#           systemImageTypes = [ "google_apis_playstore" ];
#         };
#
#         # Create a wrapper that forces avdmanager to use our Java
#         avdmanagerWrapper = pkgs.writeShellScriptBin "avdmanager" ''
#           # Force the correct Java installation
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           
#           # Execute the real avdmanager with proper arguments
#           ${androidSdk.androidsdk}/libexec/android-sdk/cmdline-tools/11.0/bin/avdmanager "$@"
#         '';
#
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#             avdmanagerWrapper
#           ];
#
#           shellHook = ''
#             # Set up Android SDK licenses in a writable project directory
#             export ANDROID_HOME="$PWD/.android"
#             mkdir -p "$ANDROID_HOME/licenses"
#             mkdir -p "$ANDROID_HOME/avd"
#             
#             # Accept required licenses
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > "$ANDROID_HOME/licenses/android-sdk-license"
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > "$ANDROID_HOME/licenses/android-sdk-arm-dbt-license"
#
#             # Set paths for AVD detection
#             export ANDROID_SDK_ROOT="${androidSdk.androidsdk}/libexec/android-sdk"
#             export ANDROID_AVD_HOME="$ANDROID_HOME/avd"
#
#             echo "Android environment configured in: $ANDROID_HOME"
#             echo "Flutter SDK: $(flutter --version)"
#             echo "Use 'avdmanager' to manage AVDs"
#           '';
#         };
#       });
# }
# {  description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions     = [ "34" ];
#           buildToolsVersions   = [ "34.0.0" ];
#           includeEmulator      = true;
#           includeSystemImages  = true;
#           systemImageTypes     = [ "google_apis_playstore" ];
#           abiVersions          = [ "x86_64" ];
#         };
#
#         # Wrap the real avdmanager to force the correct JAVA_HOME
#         realAvd    = "${androidSdk.androidsdk}/libexec/android-sdk/cmdline-tools/11.0/bin/avdmanager";
#         wrappedAvd = pkgs.wrapProgram realAvd {
#           name               = "avdmanager";
#           nativeBuildInputs  = [ pkgs.makeWrapper ];
#           runtimeDependencies = [ pkgs.jdk17 ];
#           wrapperArgs        = ''
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#           '';
#         };
#
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#             wrappedAvd
#           ];
#
#           # Environment variables
#           ANDROID_SDK_ROOT = "${androidSdk.androidsdk}/libexec/android-sdk";
#           ANDROID_HOME     = "$PWD/.android";
#           GRADLE_OPTS      = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk.androidsdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
#
#           shellHook = ''
#             # Set up Android SDK directories and licenses
#             mkdir -p $ANDROID_HOME/{licenses,avd}
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > $ANDROID_HOME/licenses/android-sdk-license
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > $ANDROID_HOME/licenses/android-sdk-arm-dbt-license
#
#             # Export necessary paths
#             export ANDROID_AVD_HOME="$ANDROID_HOME/avd"
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#
#             echo "Android and Flutter environment is ready"
#             echo "Flutter SDK: $(flutter --version)"
#             echo "Use 'avdmanager' to manage AVDs"
#           '';
#         };
#       });
# }

# {
#   description = "Flutter Android development environment";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = {
#             android_sdk.accept_license = true;
#             allowUnfree = true;
#           };
#         };
#
#         androidSdk = pkgs.androidenv.composeAndroidPackages {
#           cmdLineToolsVersion = "11.0";
#           platformVersions     = [ "34" ];
#           buildToolsVersions   = [ "34.0.0" ];
#           includeEmulator      = true;
#           includeSystemImages  = true;
#           systemImageTypes     = [ "google_apis_playstore" ];
#           abiVersions          = [ "x86_64" ];
#         };
#
#         # Fallback wrapper using writeShellScriptBin to ensure correct JAVA_HOME
#         wrappedAvd = pkgs.writeShellScriptBin "avdmanager" ''
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           exec ${androidSdk.androidsdk}/libexec/android-sdk/cmdline-tools/11.0/bin/avdmanager "$@"
#         '';
#
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter
#             jdk17
#             androidSdk.androidsdk
#             cmake
#             ninja
#             pkg-config
#             git
#             wrappedAvd
#           ];
#
#           # Environment variables
#           ANDROID_SDK_ROOT = "${androidSdk.androidsdk}/libexec/android-sdk";
#           ANDROID_HOME     = "$PWD/.android";
#           GRADLE_OPTS      = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk.androidsdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
#
#           shellHook = ''
#             # Set up Android SDK directories and licenses
#             mkdir -p $ANDROID_HOME/{licenses,avd}
#             echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > $ANDROID_HOME/licenses/android-sdk-license
#             echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > $ANDROID_HOME/licenses/android-sdk-arm-dbt-license
#
#             # Export necessary paths
#             export ANDROID_AVD_HOME="$ANDROID_HOME/avd"
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#
#             echo "Android and Flutter environment is ready"
#             echo "Flutter SDK: $(flutter --version)"
#             echo "Use 'avdmanager' to manage AVDs"
#           '';
#         };
#       });
# }
# {
#   description = "Flutter → physical Android device only";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = { allowUnfree = true; };
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = with pkgs; [
#             flutter          # Flutter SDK & Dart
#             jdk17            # Java for Gradle
#             android-tools   # adb, fastboot
#             cmake ninja pkg-config git
#           ];
#
#           # Point Gradle at the right Java
#           shellHook = ''
#             export JAVA_HOME=${pkgs.jdk17.home}
#             export PATH="$JAVA_HOME/bin:$PATH"
#             echo "Flutter + ADB only shell ready!"
#             flutter --version
#           '';
#         };
#       });
# }

 # {
 #   description = "Flutter → physical Android device only";
 #
 #   inputs = {
 #     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
 #     flake-utils.url = "github:numtide/flake-utils";
 #   };
 #
 #   outputs = { self, nixpkgs, flake-utils }:
 #     flake-utils.lib.eachDefaultSystem (system:
 #       let
 #         pkgs = import nixpkgs {
 #           inherit system;
 #           config = { 
 #             allowUnfree = true;
 #             # Accept Android SDK licenses
 #             android_sdk.accept_license = true;
 #           };
 #         };
 #       in {
 #         devShells.default = pkgs.mkShell {
 #           buildInputs = with pkgs; [
 #             flutter
 #             jdk17
 #             android-tools
 #             cmake 
 #             ninja 
 #             pkg-config 
 #             git
 #             # Add udev rules for Android devices
 #             android-udev-rules
 #           ];
 #
 #           shellHook = ''
 #             # Point to our Java installation
 #             export JAVA_HOME=${pkgs.jdk17.home}
 #             export PATH="$JAVA_HOME/bin:$PATH"
 #             
 #             # Fix ADB permissions
 #             export ADB_VENDOR_KEYS="/etc/udev/rules.d/51-android.rules"
 #             
 #             # Create adbkeys if they don't exist
 #             mkdir -p "$HOME/.android"
 #             [ -f "$HOME/.android/adbkey" ] || ${pkgs.android-tools}/bin/adb keygen "$HOME/.android/adbkey"
 #             
 #             # Restart ADB server with proper permissions
 #             ${pkgs.android-tools}/bin/adb kill-server
 #             ${pkgs.android-tools}/bin/adb start-server
 #             
 #             echo "Flutter + ADB shell ready!"
 #             flutter --version
 #             echo ""
 #             echo "Connect your Android device via USB and enable USB debugging"
 #             echo "Run 'adb devices' to verify connection"
 #           '';
 #         };
 #       });
 # }

 # This nearly meets my needs
 # {
 #   description = "Flutter → physical Android device only";
 #
 #   inputs = {
 #     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
 #     flake-utils.url = "github:numtide/flake-utils";
 #   };
 #
 #   outputs = { self, nixpkgs, flake-utils }:
 #     flake-utils.lib.eachDefaultSystem (system:
 #       let
 #         pkgs = import nixpkgs {
 #           inherit system;
 #           config = { 
 #             allowUnfree = true;
 #             android_sdk.accept_license = true;
 #           };
 #         };
 #       in {
 #         devShells.default = pkgs.mkShell {
 #           buildInputs = with pkgs; [
 #             flutter
 #             jdk17
 #             android-tools
 #             cmake 
 #             ninja 
 #             pkg-config 
 #             git
 #           ];
 #
 #           shellHook = ''
 #             # Point to our Java installation
 #             export JAVA_HOME=${pkgs.jdk17.home}
 #             export PATH="$JAVA_HOME/bin:$PATH"
 #             
 #             # Create adbkeys if they don't exist
 #             mkdir -p "$HOME/.android"
 #             [ -f "$HOME/.android/adbkey" ] || ${pkgs.android-tools}/bin/adb keygen "$HOME/.android/adbkey"
 #             
 #             # Restart ADB server
 #             ${pkgs.android-tools}/bin/adb kill-server
 #             ${pkgs.android-tools}/bin/adb start-server
 #             
 #             echo "Flutter + ADB shell ready!"
 #             flutter --version
 #             echo ""
 #             echo "Connect your Android device via USB and enable USB debugging"
 #             echo "Run 'adb devices' to verify connection"
 #           '';
 #         };
 #       });
 # }

# {
#   description = "Flutter → physical Android device only";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system: let
#       pkgs = import nixpkgs {
#         inherit system;
#         config = {
#           allowUnfree = true;
#           android_sdk.accept_license = true;
#         };
#       };
#
#       androidEnv = pkgs.androidenv.composeAndroidPackages {
#         platformVersions = [ "34" ];
#         buildToolsVersions = [ "34.0.0" ];
#         abiVersions        = [ "arm64-v8a" ];
#         ndkVersions        = [ "26.3.11579264" ];
#       };
#       androidSdk = androidEnv.androidsdk;
#     in {
#       devShells.default = pkgs.mkShell {
#         buildInputs = with pkgs; [
#           flutter
#           jdk17
#           androidSdk
#           cmake
#           ninja
#           pkg-config
#           git
#         ];
#
#         shellHook = ''
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           export ANDROID_SDK_ROOT=${androidSdk}/libexec/android-sdk
#           export PATH="$ANDROID_SDK_ROOT/platform-tools:$PATH"
#
# # Ensure local.properties points to our SDK & NDK
#           if [ -d "android" ]; then
#             cat > android/local.properties <<EOF
# sdk.dir=$ANDROID_SDK_ROOT
# ndk.dir=$ANDROID_SDK_ROOT/ndk/26.3.11579264
# EOF
#           fi
#           mkdir -p "$HOME/.android"
#           [ -f "$HOME/.android/adbkey" ] || adb keygen "$HOME/.android/adbkey"
#
#           adb kill-server
#           adb start-server
#
#           flutter config --android-sdk "$ANDROID_SDK_ROOT"
#           flutter precache --android
#
#           echo "Flutter + Android SDK shell ready!"
#           flutter --version
#           echo
#           echo "Connect your Android device via USB and enable USB debugging"
#           echo "Run 'adb devices' and then 'flutter devices' to verify"
#         '';
#       };
#     });
# }

#This approach is very near too
# {
#   description = "Flutter → physical Android device only";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system: let
#       pkgs = import nixpkgs {
#         inherit system;
#         config = {
#           allowUnfree = true;
#           android_sdk.accept_license = true;
#         };
#       };
#
#       # Create our Android SDK
#       androidEnv = pkgs.androidenv.composeAndroidPackages {
#         platformVersions = [ "34" ];
#         buildToolsVersions = [ "34.0.0" ];
#         abiVersions = [ "arm64-v8a" ];
#         ndkVersions = [ "26.3.11579264" ];
#       };
#       
#       # Create a writable SDK copy in the project directory
#       createWritableSdk = pkgs.writeShellScriptBin "create-writable-sdk" ''
#         set -e
#         SDK_SOURCE="${androidEnv.androidsdk}"/libexec/android-sdk
#         SDK_TARGET="$PWD/.android-sdk"
#         
#         if [ ! -d "$SDK_TARGET" ]; then
#           echo "Creating writable Android SDK copy in $SDK_TARGET..."
#           mkdir -p "$SDK_TARGET"
#           cp -r "$SDK_SOURCE"/* "$SDK_TARGET"/
#           chmod -R u+w "$SDK_TARGET"
#         fi
#         
#         export ANDROID_SDK_ROOT="$SDK_TARGET"
#       '';
#     in {
#       devShells.default = pkgs.mkShell {
#         buildInputs = with pkgs; [
#           flutter
#           jdk17
#           androidEnv.androidsdk  # Need this for platform-tools
#           cmake
#           ninja
#           pkg-config
#           git
#           createWritableSdk
#         ];
#
#         shellHook = ''
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           
#           # Create writable SDK copy
#           create-writable-sdk
#           
#           # Set up local.properties
#           if [ -d "android" ]; then
#             cat > android/local.properties <<EOF
# sdk.dir=$ANDROID_SDK_ROOT
# ndk.dir=$ANDROID_SDK_ROOT/ndk/26.3.11579264
# flutter.sdk=${pkgs.flutter}
# flutter.versionName=1.0.0
# flutter.versionCode=1
# EOF
#           fi
#           
#           # ADB setup
#           mkdir -p "$HOME/.android"
#           [ -f "$HOME/.android/adbkey" ] || adb keygen "$HOME/.android/adbkey"
#           adb kill-server
#           adb start-server
#           
#           # Flutter config
#           flutter config --android-sdk "$ANDROID_SDK_ROOT"
#           
#           echo "Writable Android SDK ready at $ANDROID_SDK_ROOT"
#           echo "Flutter SDK: ${pkgs.flutter.version}"
#           echo
#           echo "Run 'flutter run -d <device_id>' to start your app"
#         '';
#       };
#     });
# }

# {
#   description = "Flutter → physical Android device only";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system: let
#       pkgs = import nixpkgs {
#         inherit system;
#         config = {
#           allowUnfree = true;
#           android_sdk.accept_license = true;
#         };
#       };
#
#       # Create our Android SDK
#       androidEnv = pkgs.androidenv.composeAndroidPackages {
#         platformVersions = [ "34" ];
#         buildToolsVersions = [ "34.0.0" ];
#         abiVersions = [ "arm64-v8a" ];
#         ndkVersions = [ "26.3.11579264" ];
#         includeNDK = true;
#       };
#       
#       # Create a writable SDK copy in the project directory
#       createWritableSdk = pkgs.writeShellScriptBin "create-writable-sdk" ''
#         set -e
#         SDK_SOURCE="${androidEnv.androidsdk}"/libexec/android-sdk
#         SDK_TARGET="$PWD/.android-sdk"
#         
#         if [ ! -d "$SDK_TARGET" ]; then
#           echo "Creating writable Android SDK copy in $SDK_TARGET..."
#           mkdir -p "$SDK_TARGET"
#           cp -r "$SDK_SOURCE"/* "$SDK_TARGET"/
#           chmod -R u+w "$SDK_TARGET"
#           
#           # Accept all licenses
#           mkdir -p "$SDK_TARGET/licenses"
#           echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > "$SDK_TARGET/licenses/android-sdk-license"
#           echo "8933bad161af4178b1185d1a37fbf41ea5269c55" > "$SDK_TARGET/licenses/android-sdk-arm-dbt-license"
#           echo "d56f5187479451eabf01fb78af6dfcb131a6481e" > "$SDK_TARGET/licenses/android-googletv-license"
#           echo "84831b9409646a918e30573bab4c9c91346d8abd" > "$SDK_TARGET/licenses/android-sdk-preview-license"
#           echo "601085b94cd77f0b54ff86406957099ebe79c4d6" > "$SDK_TARGET/licenses/intel-android-extra-license"
#         fi
#         
#         export ANDROID_SDK_ROOT="$SDK_TARGET"
#       '';
#     in {
#       devShells.default = pkgs.mkShell {
#         buildInputs = with pkgs; [
#           flutter
#           jdk17
#           androidEnv.androidsdk
#           cmake
#           ninja
#           pkg-config
#           git
#           createWritableSdk
#         ];
#
#         shellHook = ''
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           
#           # Create writable SDK copy
#           create-writable-sdk
#           
#           # Set up local.properties
#           if [ -d "android" ]; then
#             cat > android/local.properties <<EOF
# sdk.dir=$ANDROID_SDK_ROOT
# ndk.dir=$ANDROID_SDK_ROOT/ndk/26.3.11579264
# flutter.sdk=${pkgs.flutter}
# flutter.versionName=1.0.0
# flutter.versionCode=1
# EOF
#           fi
#           
#           # ADB setup
#           mkdir -p "$HOME/.android"
#           [ -f "$HOME/.android/adbkey" ] || adb keygen "$HOME/.android/adbkey"
#           adb kill-server
#           adb start-server
#           
#           # Flutter config
#           flutter config --android-sdk "$ANDROID_SDK_ROOT"
#           
#           echo "Writable Android SDK ready at $ANDROID_SDK_ROOT"
#           echo "NDK path: $ANDROID_SDK_ROOT/ndk/26.3.11579264"
#           echo "Flutter SDK: ${pkgs.flutter.version}"
#           # echo
#           # echo "Run 'flutter run -d SKEUNNR8KBAYJ775' to start your app"
#         '';
#       };
#     });
# }

# {
#   description = "Flutter → physical Android device only";
#
#   inputs = {
#     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system: let
#       pkgs = import nixpkgs {
#         inherit system;
#         config = {
#           allowUnfree = true;
#           android_sdk.accept_license = true;
#         };
#       };
#
#       # Compose a full Android SDK with NDK
#       androidEnv = pkgs.androidenv.composeAndroidPackages {
#         platformVersions  = [ "34" ];
#         buildToolsVersions = [ "34.0.0" ];
#         abiVersions        = [ "arm64-v8a" ];
#         ndkVersions        = [ "26.3.11579264" ];
#       };
#       androidSdk = androidEnv.androidsdk;
#     in {
#       devShells.default = pkgs.mkShell {
#         buildInputs = with pkgs; [
#           flutter
#           jdk17
#           androidSdk
#           cmake
#           ninja
#           pkg-config
#           git
#         ];
#
#         shellHook = ''
#           export JAVA_HOME=${pkgs.jdk17.home}
#           export PATH="$JAVA_HOME/bin:$PATH"
#           
#           # Create writable SDK copy
#           create-writable-sdk
#
#           # Set up local.properties
#           if [ -d "android" ]; then
#             cat > android/local.properties <<EOF
# sdk.dir=$ANDROID_SDK_ROOT
# ndk.dir=$ANDROID_SDK_ROOT/ndk/26.3.11579264
# flutter.sdk=${pkgs.flutter}
# flutter.versionName=1.0.0
# flutter.versionCode=1
# EOF
#           fi
#
#           # ADB setup
#           mkdir -p "$HOME/.android"
#           [ -f "$HOME/.android/adbkey" ] || adb keygen "$HOME/.android/adbkey"
#           adb kill-server
#           adb start-server
#
#           # Accept all SDK licenses via sdkmanager
#           if command -v sdkmanager >/dev/null 2>&1; then
#             yes | sdkmanager --sdk_root="$ANDROID_SDK_ROOT" --licenses > /dev/null
#           fi
#
#           # Flutter config
#           flutter config --android-sdk "$ANDROID_SDK_ROOT"
#           
#           echo "Writable Android SDK ready at $ANDROID_SDK_ROOT"
#           echo "NDK path: $ANDROID_SDK_ROOT/ndk/26.3.11579264"
#           echo "Flutter SDK: ${pkgs.flutter.version}"
#         '';
#       };
#     });
# }
#
# {
#   description = "Flutter CLI only with external Android SDK";
#
#   inputs = {
#     nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config = { allowUnfree = true; };
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = [
#             pkgs.flutter
#             pkgs.git
#           ];
#
#           shellHook = ''
#             # Flutter from Nix
#             export PATH=$PATH:${pkgs.flutter}/bin
#
#             # Android SDK from home directory
#             export ANDROID_SDK_ROOT=$HOME/Android/Sdk
#             export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools
#             export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools
#
#             echo "Flutter shell ready."
#             echo "Android SDK root: $ANDROID_SDK_ROOT"
#             echo "Run 'flutter doctor' to verify setup."
#           '';
#         };
#       }
#     );
# }
{
  description = "Flutter CLI only with external Android SDK";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = { allowUnfree = true; };
        };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.flutter324
            pkgs.git
          ];

          shellHook = ''
            # Flutter from Nix
            export PATH=$PATH:${pkgs.flutter}/bin

            # Android SDK from home directory
            export ANDROID_SDK_ROOT=$HOME/Android/Sdk
            export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools
            export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools

            echo "Flutter shell ready."
            echo "Android SDK root: $ANDROID_SDK_ROOT"
            echo "Run 'flutter doctor' to verify setup."
          '';
        };
      }
    );
}

# {
#   description = "Flutter CLI with pinned Flutter version";
#
#   inputs = {
#     nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#   };
#
#   outputs = { self, nixpkgs, flake-utils }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs {
#           inherit system;
#           config.allowUnfree = true;
#         };
#
#         # Build custom Flutter version
#         flutter = (pkgs.flutter.mkFlutter {
#           version = "3.18.0";
#           dartVersion = "3.3.0";
#           src = pkgs.fetchFromGitHub {
#             owner = "flutter";
#             repo = "flutter";
#             rev = "3.18.0";
#             hash = "sha256-9Q0s2cWnRl0zUy7Wk4lC7V3XxY6Z8BdT0K1J3f3L5M="; # Update with actual hash
#           };
#         }).override {
#           # Required dependencies
#           stdenv = pkgs.stdenv;
#           fetchgit = pkgs.fetchgit;
#           makeWrapper = pkgs.makeWrapper;
#           dart = pkgs.dart;
#           git = pkgs.git;
#           unzip = pkgs.unzip;
#           which = pkgs.which;
#         };
#       in {
#         devShells.default = pkgs.mkShell {
#           buildInputs = [
#             flutter
#             pkgs.git
#           ];
#
#           shellHook = ''
#             # Flutter from Nix
#             export PATH="${flutter}/bin:$PATH"
#
#             # Android SDK from home directory
#             export ANDROID_SDK_ROOT="$HOME/Android/Sdk"
#             export PATH="$PATH:$ANDROID_SDK_ROOT/platform-tools"
#             export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin"
#
#             # Java settings (if needed)
#             export JAVA_HOME="${pkgs.jdk17.home}"
#
#             echo "Flutter version: ${flutter.version}"
#             echo "Dart version: $(dart --version)"
#             echo "Android SDK root: $ANDROID_SDK_ROOT"
#             echo "Run 'flutter doctor' to verify setup"
#           '';
#         };
#       }
#     );
# }
#
#
