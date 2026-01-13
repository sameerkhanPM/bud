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
          '''
Privacy Policy for Cuddle Buddies Bedtime
Last Updated: 12/9/2025
Key Change Entertainment LLC (“Company,” “we,” “us,” or “our”) is committed to protecting your
privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information
when you use the Cuddle Buddies Bedtime mobile application (“App”).
1. Information We Collect
A. Personal Information You Provide
We may collect personal information you voluntarily provide when using the App, including:
- Account information: name, email address, username, profile photo.
- Contact information: email used for customer support or feedback.
- Payment information: processed by third-party payment providers.
B. Automatically Collected Information
We may automatically collect device information, usage data, log data, cookies, and similar
technologies.
C. Children’s Data
We do not knowingly collect personal information from children under 13 without parental consent.
2. How We Use Your Information
We use your information to operate and improve the App, personalize your experience, process
transactions, provide support, ensure legal compliance, and prevent fraudulent activity.
3. Sharing Your Information
We do not sell your information. We may share data with service providers, for legal reasons, or during
business transfers.
4. Your Choices and Rights
You may access, correct, or request deletion of your data, depending on your jurisdiction.
5. Data Security
We implement reasonable safeguards but cannot guarantee absolute security.
6. International Data Transfers
Your information may be processed in the United States.
7. Third-Party Links and Services
We are not responsible for third-party privacy practices.
8. Changes to This Privacy Policy
We may update this Policy; continued use of the App indicates acceptance.
9. Contact Us
Key Change Entertainment LLC
Email: support@keychangeentertainment.com
Address: 123 Main St, Anytown, USA 12345
''',
          style: textTheme.labelMedium,
        ),
      ),
    );
  }
}
