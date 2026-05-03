import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';

import 'src/prefer_mediaquery_field_of.dart';

final plugin = CustomFlutterLintsPlugin();

class CustomFlutterLintsPlugin extends Plugin {
  @override
  String get name => 'custom_flutter_lints';

  @override
  void register(PluginRegistry registry) {
    registry.registerLintRule(PreferMediaQueryFieldOfRule());
  }
}
