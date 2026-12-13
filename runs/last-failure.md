# Last failed run #49147005781

https://github.com/rosie-builds/madar-store/actions/runs/49147005781

```
apk	UNKNOWN STEP	2026-12-13T18:28:31.0057621Z ##[group]Run actions/cache@v5
apk	UNKNOWN STEP	2026-12-13T18:28:31.0057962Z with:
apk	UNKNOWN STEP	2026-12-13T18:28:31.0058295Z   path: /opt/hostedtoolcache/flutter/stable-3.50.3-x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.0058796Z   key: flutter-linux-stable-3.50.3-x64-493b58a7f990b9f69491a0116208c713946ece77
apk	UNKNOWN STEP	2026-12-13T18:28:31.0059261Z   enableCrossOsArchive: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.0059577Z   fail-on-cache-miss: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.0059870Z   lookup-only: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.0060146Z   save-always: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.0060419Z env:
apk	UNKNOWN STEP	2026-12-13T18:28:31.0060775Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.0061298Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.0061715Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:28:31.3188069Z Cache not found for input keys: flutter-linux-stable-3.50.3-x64-493b58a7f990b9f69491a0116208c713946ece77
apk	UNKNOWN STEP	2026-12-13T18:28:31.3228654Z ##[end-action id=__subosito_flutter-action.cache-flutter;outcome=success;conclusion=success;duration_ms=322]
apk	UNKNOWN STEP	2026-12-13T18:28:31.3237475Z ##[start-action display=Cache pub dependencies;id=__subosito_flutter-action.cache-pub]
apk	UNKNOWN STEP	2026-12-13T18:28:31.4038697Z ##[group]Run actions/cache@v5
apk	UNKNOWN STEP	2026-12-13T18:28:31.4039038Z with:
apk	UNKNOWN STEP	2026-12-13T18:28:31.4039323Z   path: /home/runner/.pub-cache
apk	UNKNOWN STEP	2026-12-13T18:28:31.4040022Z   key: flutter-pub-linux-stable-3.50.3-x64-493b58a7f990b9f69491a0116208c713946ece77-3e33410f9fabba4f50b57800e9bc93ffa3c5434949813d83217082acbcadd603
apk	UNKNOWN STEP	2026-12-13T18:28:31.4040758Z   enableCrossOsArchive: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.4041082Z   fail-on-cache-miss: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.4041379Z   lookup-only: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.4041662Z   save-always: false
apk	UNKNOWN STEP	2026-12-13T18:28:31.4041932Z env:
apk	UNKNOWN STEP	2026-12-13T18:28:31.4042289Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.4042807Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.4043446Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:28:31.7147690Z Cache not found for input keys: flutter-pub-linux-stable-3.50.3-x64-493b58a7f990b9f69491a0116208c713946ece77-3e33410f9fabba4f50b57800e9bc93ffa3c5434949813d83217082acbcadd603
apk	UNKNOWN STEP	2026-12-13T18:28:31.7167714Z ##[end-action id=__subosito_flutter-action.cache-pub;outcome=success;conclusion=success;duration_ms=392]
apk	UNKNOWN STEP	2026-12-13T18:28:31.7171935Z ##[start-action display=Run setup script;id=__subosito_flutter-action.__run_3]
apk	UNKNOWN STEP	2026-12-13T18:28:31.7236853Z ##[group]Run $GITHUB_ACTION_PATH/setup.sh \
apk	UNKNOWN STEP	2026-12-13T18:28:31.7237479Z ^[[36;1m$GITHUB_ACTION_PATH/setup.sh \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7237985Z ^[[36;1m  -n '3.50.3' \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7238410Z ^[[36;1m  -a 'x64' \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7238937Z ^[[36;1m  -c '/opt/hostedtoolcache/flutter/stable-3.50.3-x64' \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7239542Z ^[[36;1m  -d '/home/runner/.pub-cache' \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7240008Z ^[[36;1m  stable^[[0m
apk	UNKNOWN STEP	2026-12-13T18:28:31.7274092Z shell: /usr/bin/bash --noprofile --norc -e -o pipefail {0}
apk	UNKNOWN STEP	2026-12-13T18:28:31.7274680Z env:
apk	UNKNOWN STEP	2026-12-13T18:28:31.7275576Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.7276402Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:28:31.7277059Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:28:31.9012631Z   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
apk	UNKNOWN STEP	2026-12-13T18:28:31.9013722Z                                  Dload  Upload  Total   Spent   Left   Speed
apk	UNKNOWN STEP	2026-12-13T18:28:31.9014043Z 
apk	UNKNOWN STEP	2026-12-13T18:28:32.8992327Z   0      0   0      0   0      0      0      0                              0
apk	UNKNOWN STEP	2026-12-13T18:28:33.8978911Z   9  1.41G   9 134.3M   0      0 134.4M      0   00:10           00:10 134.3M
apk	UNKNOWN STEP	2026-12-13T18:28:34.8973432Z  20  1.41G  20 294.5M   0      0 147.3M      0   00:09   00:01   00:08 147.3M
apk	UNKNOWN STEP	2026-12-13T18:28:35.8962548Z  32  1.41G  32 474.6M   0      0 158.3M      0   00:09   00:02   00:07 158.3M
apk	UNKNOWN STEP	2026-12-13T18:28:36.8952841Z  44  1.41G  44 644.6M   0      0 161.2M      0   00:08   00:03   00:05 161.2M
apk	UNKNOWN STEP	2026-12-13T18:28:37.8943418Z  56  1.41G  56 814.6M   0      0 163.0M      0   00:08   00:04   00:04 163.0M
apk	UNKNOWN STEP	2026-12-13T18:28:38.8934442Z  66  1.41G  66 960.3M   0      0 160.1M      0   00:09   00:05   00:04 165.3M
apk	UNKNOWN STEP	2026-12-13T18:28:39.8927143Z  75  1.41G  75  1.07G   0      0 157.0M      0   00:09   00:06   00:03 160.9M
apk	UNKNOWN STEP	2026-12-13T18:28:40.8043737Z  88  1.41G  88  1.25G   0      0 160.3M      0   00:09   00:07   00:02 161.5M
apk	UNKNOWN STEP	2026-12-13T18:28:40.8045005Z 100  1.41G 100  1.41G   0      0 162.9M      0   00:08   00:08         161.5M
apk	UNKNOWN STEP	2026-12-13T18:28:40.8046112Z 100  1.41G 100  1.41G   0      0 162.9M      0   00:08   00:08         161.5M
apk	UNKNOWN STEP	2026-12-13T18:28:40.8046868Z 100  1.41G 100  1.41G   0      0 162.9M      0   00:08   00:08         161.5M
apk	UNKNOWN STEP	2026-12-13T18:29:16.9997541Z ##[end-action id=__subosito_flutter-action.__run_3;outcome=success;conclusion=success;duration_ms=45282]
apk	UNKNOWN STEP	2026-12-13T18:29:17.0071088Z ##[group]Run # android/keys/ is not in git (and is gitignored), so it has to exist
apk	UNKNOWN STEP	2026-12-13T18:29:17.0072016Z ^[[36;1m# android/keys/ is not in git (and is gitignored), so it has to exist^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0072497Z ^[[36;1m# before either branch writes a keystore into it. Without this the^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0072959Z ^[[36;1m# secret-signed path fails on a bare `base64 -d >` into a missing dir.^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0073334Z ^[[36;1mmkdir -p android/keys^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0073589Z ^[[36;1mif [ -n "" ]; then^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0073871Z ^[[36;1m  echo "" | base64 -d > android/keys/release.jks^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0074172Z ^[[36;1melse^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0074465Z ^[[36;1m  keytool -genkeypair -v -keystore android/keys/release.jks \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0074879Z ^[[36;1m    -keyalg RSA -keysize 2048 -validity 10000 -alias madar \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0075671Z ^[[36;1m    -storepass madar-ci-pass -keypass madar-ci-pass \^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0076130Z ^[[36;1m    -dname "CN=MADAR, OU=Store, O=MADAR, L=Cairo, C=EG"^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0076588Z ^[[36;1mfi^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0076837Z ^[[36;1mcat > android/key.properties <<EOF^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0077139Z ^[[36;1mstoreFile=keys/release.jks^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0077471Z ^[[36;1mstorePassword=${ANDROID_STORE_PASSWORD:-madar-ci-pass}^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0077854Z ^[[36;1mkeyAlias=${ANDROID_KEY_ALIAS:-madar}^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0078232Z ^[[36;1mkeyPassword=${ANDROID_KEY_PASSWORD:-madar-ci-pass}^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0078544Z ^[[36;1mEOF^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:17.0101076Z shell: /usr/bin/bash -e {0}
apk	UNKNOWN STEP	2026-12-13T18:29:17.0101368Z env:
apk	UNKNOWN STEP	2026-12-13T18:29:17.0101687Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:17.0102154Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:17.0102598Z   FLUTTER_ROOT: /opt/hostedtoolcache/flutter/stable-3.50.3-x64/flutter
apk	UNKNOWN STEP	2026-12-13T18:29:17.0102958Z   PUB_CACHE: /home/runner/.pub-cache
apk	UNKNOWN STEP	2026-12-13T18:29:17.0103252Z   ANDROID_STORE_PASSWORD: 
apk	UNKNOWN STEP	2026-12-13T18:29:17.0103503Z   ANDROID_KEY_ALIAS: 
apk	UNKNOWN STEP	2026-12-13T18:29:17.0103731Z   ANDROID_KEY_PASSWORD: 
apk	UNKNOWN STEP	2026-12-13T18:29:17.0103961Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:29:17.8249837Z Generating 2,048 bit RSA key pair and self-signed certificate (SHA256withRSA) with a validity of 10,000 days
apk	UNKNOWN STEP	2026-12-13T18:29:17.8266391Z 	for: CN=MADAR, OU=Store, O=MADAR, L=Cairo, C=EG
apk	UNKNOWN STEP	2026-12-13T18:29:17.9816743Z [Storing android/keys/release.jks]
apk	UNKNOWN STEP	2026-12-13T18:29:18.2497212Z ##[group]Run flutter pub get
apk	UNKNOWN STEP	2026-12-13T18:29:18.2497676Z ^[[36;1mflutter pub get^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:18.2521155Z shell: /usr/bin/bash -e {0}
apk	UNKNOWN STEP	2026-12-13T18:29:18.2521445Z env:
apk	UNKNOWN STEP	2026-12-13T18:29:18.2521764Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:18.2522231Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:18.2522673Z   FLUTTER_ROOT: /opt/hostedtoolcache/flutter/stable-3.50.3-x64/flutter
apk	UNKNOWN STEP	2026-12-13T18:29:18.2523029Z   PUB_CACHE: /home/runner/.pub-cache
apk	UNKNOWN STEP	2026-12-13T18:29:18.2523289Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:29:20.9490803Z Resolving dependencies...
apk	UNKNOWN STEP	2026-12-13T18:29:21.1097605Z Downloading packages...
apk	UNKNOWN STEP	2026-12-13T18:29:22.4374284Z   cupertino_icons 1.0.9 (2.0.0 available)
apk	UNKNOWN STEP	2026-12-13T18:29:22.4375242Z   material_color_utilities 0.13.0 (0.13.1 available)
apk	UNKNOWN STEP	2026-12-13T18:29:22.4376270Z   test_api 0.7.14 (0.7.16 available)
apk	UNKNOWN STEP	2026-12-13T18:29:22.4376866Z   vector_math 2.4.3 (2.4.4 available)
apk	UNKNOWN STEP	2026-12-13T18:29:22.4377638Z Got dependencies!
apk	UNKNOWN STEP	2026-12-13T18:29:22.4378286Z 4 packages have newer versions incompatible with dependency constraints.
apk	UNKNOWN STEP	2026-12-13T18:29:22.4379081Z Try `flutter pub outdated` for more information.
apk	UNKNOWN STEP	2026-12-13T18:29:22.7892551Z ##[group]Run flutter analyze
apk	UNKNOWN STEP	2026-12-13T18:29:22.7893001Z ^[[36;1mflutter analyze^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:22.7893352Z ^[[36;1mflutter test^[[0m
apk	UNKNOWN STEP	2026-12-13T18:29:22.7923722Z shell: /usr/bin/bash -e {0}
apk	UNKNOWN STEP	2026-12-13T18:29:22.7924123Z env:
apk	UNKNOWN STEP	2026-12-13T18:29:22.7924600Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:22.7925516Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	UNKNOWN STEP	2026-12-13T18:29:22.7926249Z   FLUTTER_ROOT: /opt/hostedtoolcache/flutter/stable-3.50.3-x64/flutter
apk	UNKNOWN STEP	2026-12-13T18:29:22.7926817Z   PUB_CACHE: /home/runner/.pub-cache
apk	UNKNOWN STEP	2026-12-13T18:29:22.7927203Z ##[endgroup]
apk	UNKNOWN STEP	2026-12-13T18:29:23.0277056Z Resolving dependencies...
apk	UNKNOWN STEP	2026-12-13T18:29:23.0787039Z Downloading packages...
apk	UNKNOWN STEP	2026-12-13T18:29:23.0824827Z   cupertino_icons 1.0.9 (2.0.0 available)
apk	UNKNOWN STEP	2026-12-13T18:29:23.0846568Z   material_color_utilities 0.13.0 (0.13.1 available)
apk	UNKNOWN STEP	2026-12-13T18:29:23.0864070Z   test_api 0.7.14 (0.7.16 available)
apk	UNKNOWN STEP	2026-12-13T18:29:23.0876529Z   vector_math 2.4.3 (2.4.4 available)
apk	UNKNOWN STEP	2026-12-13T18:29:23.0906034Z Got dependencies!
apk	UNKNOWN STEP	2026-12-13T18:29:23.0907057Z 4 packages have newer versions incompatible with dependency constraints.
apk	UNKNOWN STEP	2026-12-13T18:29:23.0914351Z Try `flutter pub outdated` for more information.
apk	UNKNOWN STEP	2026-12-13T18:29:30.5791045Z Analyzing madar-store...                                        
apk	UNKNOWN STEP	2026-12-13T18:29:30.5810886Z 
apk	UNKNOWN STEP	2026-12-13T18:29:30.5848139Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/core/colors.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5879968Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5908327Z    info • 'GlobalMaterialLocalizations' is deprecated and shouldn't be used. Use GlobalMaterialLocalizations from package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:111:13 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5912520Z    info • 'GlobalCupertinoLocalizations' is deprecated and shouldn't be used. Use GlobalCupertinoLocalizations from package:cupertino_ui/cupertino_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:113:13 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5958935Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/state/store_state.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5977610Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/theme/app_theme.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.5987561Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/account_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6008047Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/addresses_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6026033Z 44 issues found. (ran in 6.9s)
apk	UNKNOWN STEP	2026-12-13T18:29:30.6027272Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/addresses_screen.dart:130:41 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6029424Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/app_root.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6031441Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/app_root.dart:10:8 • unused_import
apk	UNKNOWN STEP	2026-12-13T18:29:30.6033509Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/cart_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6035659Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:94:47 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6037070Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:114:59 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6038374Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:114:63 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6040917Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/categories_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6044043Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/category_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6047286Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/checkout_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6049440Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/checkout_screen.dart:9:8 • unused_import
apk	UNKNOWN STEP	2026-12-13T18:29:30.6050717Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/checkout_screen.dart:161:49 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6051959Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/checkout_screen.dart:161:53 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6053983Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/favorites_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6056993Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/home_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6059089Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:243:47 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6060380Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:292:47 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6061923Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:372:37 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6063210Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:372:41 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6065946Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/order_detail_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6068187Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/order_detail_screen.dart:184:45 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6069472Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/order_detail_screen.dart:184:49 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6071715Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/order_result_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6073858Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/order_result_screen.dart:8:8 • unused_import
apk	UNKNOWN STEP	2026-12-13T18:29:30.6076210Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/orders_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6078632Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/orders_screen.dart:55:41 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6080916Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/product_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6083070Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:106:47 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6084393Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:106:51 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6085842Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:328:53 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6088127Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/search_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6091195Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/settings_screen.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6094054Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/widgets.dart:1:1 • deprecated_member_use
apk	UNKNOWN STEP	2026-12-13T18:29:30.6096295Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:194:39 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6097566Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:194:43 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6098823Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:470:24 • unnecessary_underscores
apk	UNKNOWN STEP	2026-12-13T18:29:30.6099531Z 
apk	UNKNOWN STEP	2026-12-13T18:29:30.6120227Z ##[error]Process completed with exit code 1.
apk	UNKNOWN STEP	2026-12-13T18:29:30.7140377Z Post job cleanup.
apk	UNKNOWN STEP	2026-12-13T18:29:30.7144680Z ##[start-action display=Cache pub dependencies;id=__b23c8d6c-0b02-49e9-a85b-145c9d1a833d.cache-pub]
apk	UNKNOWN STEP	2026-12-13T18:29:30.7147539Z ##[end-action id=__b23c8d6c-0b02-49e9-a85b-145c9d1a833d.cache-pub;outcome=skipped;conclusion=skipped;duration_ms=0]
apk	UNKNOWN STEP	2026-12-13T18:29:30.7149411Z ##[start-action display=Cache Flutter;id=__b23c8d6c-0b02-49e9-a85b-145c9d1a833d.cache-flutter]
apk	UNKNOWN STEP	2026-12-13T18:29:30.7151095Z ##[end-action id=__b23c8d6c-0b02-49e9-a85b-145c9d1a833d.cache-flutter;outcome=skipped;conclusion=skipped;duration_ms=0]
apk	UNKNOWN STEP	2026-12-13T18:29:30.7841497Z Post job cleanup.
apk	UNKNOWN STEP	2026-12-13T18:29:30.9406151Z (node:2655) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
apk	UNKNOWN STEP	2026-12-13T18:29:30.9416584Z (Use `node --trace-deprecation ...` to show where the warning was created)
apk	UNKNOWN STEP	2026-12-13T18:29:30.9963692Z Post job cleanup.
apk	UNKNOWN STEP	2026-12-13T18:29:31.1103000Z [command]/usr/bin/git version
apk	UNKNOWN STEP	2026-12-13T18:29:31.1191940Z git version 2.56.1
apk	UNKNOWN STEP	2026-12-13T18:29:31.1348584Z Temporarily overriding HOME='/home/runner/work/_temp/b8be0060-3638-4550-8adb-5341514f7cf7' before making global git config changes
apk	UNKNOWN STEP	2026-12-13T18:29:31.1370842Z Adding repository directory to the temporary git global config as a safe directory
apk	UNKNOWN STEP	2026-12-13T18:29:31.1372744Z [command]/usr/bin/git config --global --add safe.directory /home/runner/work/madar-store/madar-store
apk	UNKNOWN STEP	2026-12-13T18:29:31.1808894Z [command]/usr/bin/git config --local --name-only --get-regexp core\.sshCommand
apk	UNKNOWN STEP	2026-12-13T18:29:31.1917766Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'core\.sshCommand' && git config --local --unset-all 'core.sshCommand' || :"
apk	UNKNOWN STEP	2026-12-13T18:29:31.2656596Z [command]/usr/bin/git config --local --name-only --get-regexp http\.https\:\/\/github\.com\/\.extraheader
apk	UNKNOWN STEP	2026-12-13T18:29:31.2706416Z http.https://github.com/.extraheader
apk	UNKNOWN STEP	2026-12-13T18:29:31.2776206Z [command]/usr/bin/git config --local --unset-all http.https://github.com/.extraheader
apk	UNKNOWN STEP	2026-12-13T18:29:31.2997177Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'http\.https\:\/\/github\.com\/\.extraheader' && git config --local --unset-all 'http.https://github.com/.extraheader' || :"
apk	UNKNOWN STEP	2026-12-13T18:29:31.3433123Z [command]/usr/bin/git config --local --name-only --get-regexp ^includeIf\.gitdir:
apk	UNKNOWN STEP	2026-12-13T18:29:31.3506658Z [command]/usr/bin/git submodule foreach --recursive git config --local --show-origin --name-only --get-regexp remote.origin.url
apk	UNKNOWN STEP	2026-12-13T18:29:31.4048679Z Cleaning up orphan processes
apk	UNKNOWN STEP	2026-12-13T18:29:31.4314210Z ##[warning]Node.js 20 is deprecated. The following actions target Node.js 20 but are being forced to run on Node.js 24: actions/checkout@v4, actions/setup-java@v4. For more information see: https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/
```
