import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'privacy-policy';
  static const String path = 'privacy-policy';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Privacy Policy')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Text(
          'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.\n\nLorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.\n\nLorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.\n\nLorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
          style: textTheme.labelMedium,
        ),
      ),
    );
  }
}
