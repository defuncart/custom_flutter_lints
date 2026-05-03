// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:custom_flutter_lints/src/prefer_mediaquery_field_of.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

import '../setup.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(PreferMediaQueryFieldOfRuleTest);
  });
}

@reflectiveTest
class PreferMediaQueryFieldOfRuleTest extends AnalysisRuleTest with MockingUtils {
  @override
  void setUp() {
    rule = PreferMediaQueryFieldOfRule();
    super.setUp();
  }

  void test_has_MediaQuery_of() async {
    await assertDiagnostics(
      r'''
import 'package:flutter/widgets.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container();
  }
}
''',
      [lint(149, 22)],
    );
  }

  void test_has_MediaQuery_param() async {
    await assertNoDiagnostics(r'''
import 'package:flutter/widgets.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container();
  }
}
''');
  }
}
