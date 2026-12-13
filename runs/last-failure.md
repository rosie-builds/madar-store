# Last failed run #49147005781

https://github.com/rosie-builds/madar-store/actions/runs/49147005781

```
apk	Analyse and test	﻿2026-12-13T18:29:22.7892531Z ##[group]Run flutter analyze
apk	Analyse and test	2026-12-13T18:29:22.7892996Z ^[[36;1mflutter analyze^[[0m
apk	Analyse and test	2026-12-13T18:29:22.7893348Z ^[[36;1mflutter test^[[0m
apk	Analyse and test	2026-12-13T18:29:22.7923702Z shell: /usr/bin/bash -e {0}
apk	Analyse and test	2026-12-13T18:29:22.7924118Z env:
apk	Analyse and test	2026-12-13T18:29:22.7924585Z   JAVA_HOME: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	Analyse and test	2026-12-13T18:29:22.7925508Z   JAVA_HOME_17_X64: /opt/hostedtoolcache/Java_Temurin-Hotspot_jdk/17.0.21-2/x64
apk	Analyse and test	2026-12-13T18:29:22.7926245Z   FLUTTER_ROOT: /opt/hostedtoolcache/flutter/stable-3.50.3-x64/flutter
apk	Analyse and test	2026-12-13T18:29:22.7926813Z   PUB_CACHE: /home/runner/.pub-cache
apk	Analyse and test	2026-12-13T18:29:22.7927200Z ##[endgroup]
apk	Analyse and test	2026-12-13T18:29:23.0277008Z Resolving dependencies...
apk	Analyse and test	2026-12-13T18:29:23.0786991Z Downloading packages...
apk	Analyse and test	2026-12-13T18:29:23.0824790Z   cupertino_icons 1.0.9 (2.0.0 available)
apk	Analyse and test	2026-12-13T18:29:23.0846535Z   material_color_utilities 0.13.0 (0.13.1 available)
apk	Analyse and test	2026-12-13T18:29:23.0864044Z   test_api 0.7.14 (0.7.16 available)
apk	Analyse and test	2026-12-13T18:29:23.0876401Z   vector_math 2.4.3 (2.4.4 available)
apk	Analyse and test	2026-12-13T18:29:23.0906006Z Got dependencies!
apk	Analyse and test	2026-12-13T18:29:23.0907030Z 4 packages have newer versions incompatible with dependency constraints.
apk	Analyse and test	2026-12-13T18:29:23.0914332Z Try `flutter pub outdated` for more information.
apk	Analyse and test	2026-12-13T18:29:30.5790994Z Analyzing madar-store...                                        
apk	Analyse and test	2026-12-13T18:29:30.5810848Z 
apk	Analyse and test	2026-12-13T18:29:30.5848097Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/core/colors.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5879869Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5908299Z    info • 'GlobalMaterialLocalizations' is deprecated and shouldn't be used. Use GlobalMaterialLocalizations from package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:111:13 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5912509Z    info • 'GlobalCupertinoLocalizations' is deprecated and shouldn't be used. Use GlobalCupertinoLocalizations from package:cupertino_ui/cupertino_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:113:13 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5958856Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/state/store_state.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5977582Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/theme/app_theme.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.5987537Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/account_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6007525Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/addresses_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6026012Z 44 issues found. (ran in 6.9s)
apk	Analyse and test	2026-12-13T18:29:30.6027266Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/addresses_screen.dart:130:41 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6029418Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/app_root.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6031436Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/app_root.dart:10:8 • unused_import
apk	Analyse and test	2026-12-13T18:29:30.6033488Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/cart_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6035647Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:94:47 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6037066Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:114:59 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6038370Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/cart_screen.dart:114:63 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6040912Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/categories_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6044025Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/category_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6047278Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/checkout_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6049437Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/checkout_screen.dart:9:8 • unused_import
apk	Analyse and test	2026-12-13T18:29:30.6050714Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/checkout_screen.dart:161:49 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6051956Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/checkout_screen.dart:161:53 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6053965Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/favorites_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6056985Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/home_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6059084Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:243:47 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6060377Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:292:47 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6061665Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:372:37 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6063207Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/home_screen.dart:372:41 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6065937Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/order_detail_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6068182Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/order_detail_screen.dart:184:45 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6069469Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/order_detail_screen.dart:184:49 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6071696Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/order_result_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6073845Z warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/order_result_screen.dart:8:8 • unused_import
apk	Analyse and test	2026-12-13T18:29:30.6076201Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/orders_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6078623Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/orders_screen.dart:55:41 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6080894Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/product_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6083066Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:106:47 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6084389Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:106:51 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6085836Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/product_screen.dart:328:53 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6088122Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/search_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6091163Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/settings_screen.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6094043Z    info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/widgets.dart:1:1 • deprecated_member_use
apk	Analyse and test	2026-12-13T18:29:30.6096287Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:194:39 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6097563Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:194:43 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6098820Z    info • Unnecessary use of multiple underscores. Try using '_' • lib/ui/widgets.dart:470:24 • unnecessary_underscores
apk	Analyse and test	2026-12-13T18:29:30.6099525Z 
apk	Analyse and test	2026-12-13T18:29:30.6119993Z ##[error]Process completed with exit code 1.
```
