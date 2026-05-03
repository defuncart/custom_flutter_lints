import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';

class PreferMediaQueryFieldOfRule extends AnalysisRule {
  static const code = LintCode(
    'prefer_mediaquery_field_of',
    'Prefer using MediaQuery.sizeOf, paddingOf etc. instead of MediaQuery.of(context).',
    correctionMessage: 'Prefer using MediaQuery.sizeOf, paddingOf etc. instead of MediaQuery.of(context).',
    severity: DiagnosticSeverity.ERROR,
  );

  PreferMediaQueryFieldOfRule()
    : super(
        name: 'prefer_mediaquery_field_of',
        description:
            'Prefer using MediaQuery.sizeOf, paddingOf etc. instead of MediaQuery.of(context). This helps reduce unnecessary rebuilds.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    final visitor = _Visitor(this, context);
    registry.addMethodInvocation(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final AnalysisRule rule;
  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final name = node.methodName.name;
    if (name == 'of') {
      final target = node.target;
      if (target is Identifier) {
        // when text is MediaQuery.of(...)
        if (target.name == 'MediaQuery') {
          rule.reportAtNode(node);
        }
      } else if (target is PrefixedIdentifier) {
        // when text is widgets.MediaQuery.of
        if (target.identifier.name == 'MediaQuery') {
          rule.reportAtNode(node);
        }
      }
    }
  }
}
