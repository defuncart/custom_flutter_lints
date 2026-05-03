import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';

mixin MockingUtils on AnalysisRuleTest {
  @override
  bool get addFlutterPackageDep => true;

  @override
  void setUp() {
    super.setUp();

    addMediaQuery();
  }

  void addMediaQuery() {
    final flutterRootPath = addFlutter().parent.path;
    newFile(
      join(
        flutterRootPath,
        'lib',
        'src',
        'widgets',
        'media_query.dart',
      ),
      _mediaQueryMock,
    );
  }
}

const _mediaQueryMock = '''
class MediaQuery extends Widget {
  static MediaQueryData of(BuildContext context) {}
  static Size sizeOf(BuildContext context) {}
}

class MediaQueryData {
  final Size size;
}
''';
