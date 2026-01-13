import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

class FAQ extends StatefulWidget {
  const FAQ.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'faq';
  static const String path = 'faq';

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
  final List<FAQItem> _faqItems = [
    FAQItem(
      question: 'What is Cuddle Buddies Bedtime?',
      answer:
          'Cuddle Buddies Bedtime is a pet-relaxation app designed to help ease anxiousness, separation anxiety, restlessness, and promote overall calmness and sleepiness in pets.',
    ),
    FAQItem(
      question: 'What makes this app different from other music?',
      answer:
          'All content in this app is handcrafted with original material that is scientifically designed to promote calmness and sleep. Unlike most modern music recorded at 44.1 Hz, Cuddle Buddies Bedtime uses 432 Hz frequencies, which are known to create a zen-like feeling, reduce stress, and enhance relaxation.',
    ),
    FAQItem(
      question: 'How often will there be new songs to download?',
      answer: 'Users can expect new material every 3–4 months, sometimes sooner.',
    ),
    FAQItem(
      question: 'What other content will be available for download?',
      answer:
          'Along with original handcrafted music, users can download ambient soundscapes featuring unique tones and textures that promote deep relaxation and sleep.',
    ),
    FAQItem(
      question: 'Can this app be used by humans even if you don\'t have a pet?',
      answer:
          'Yes! The same calming frequencies that soothe pets also help humans relax, unwind, and sleep more easily.',
    ),
    FAQItem(
      question: 'Can the music be used outside the app?',
      answer:
          'No. All music is tied to the in-app experience. Use outside of the app is strictly prohibited.',
    ),
    FAQItem(
      question: 'Can I cancel my subscription anytime?',
      answer:
          'Yes, you may cancel at any time. However, partial month refunds are not issued, so it\'s best to cancel close to your renewal date.',
    ),
    FAQItem(
      question: 'Can I stack yearly subscriptions?',
      answer: 'No, subscription stacking is not available at this time.',
    ),
    FAQItem(
      question: 'Will I be able to gift a yearly subscription?',
      answer: 'Yes! Gifting options will be available very soon.',
    ),
    FAQItem(
      question: 'I have a technical issue. How do I reach support?',
      answer:
          'Navigate to the Settings tab in the app and tap the Support button for guided assistance.',
    ),
    FAQItem(
      question: 'Do I need a smart device other than my cellphone to use this app?',
      answer:
          'No. Any cellphone capable of accessing an app store and connecting to a Bluetooth device is sufficient. Tablets and smart home devices may enhance the experience, but any Bluetooth-enabled device will work.',
    ),
  ];

  final Set<int> _expandedItems = {};

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedItems.contains(index)) {
        _expandedItems.remove(index);
      } else {
        _expandedItems.add(index);
      }
    });
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;

    return Scaffold(
      appBar: AppBar(title: Text('FAQ')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          spacing: 12,
          children: [
            Text(
              'Cuddle Buddies Bedtime – Frequently Asked Questions',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            20.height,
            ...List.generate(
              _faqItems.length,
              (index) => _FAQItemWidget(
                faqItem: _faqItems[index],
                isExpanded: _expandedItems.contains(index),
                onTap: () => _toggleExpansion(index),
                isDarkMode: isDarkMode,
                colorScheme: colorScheme,
                textTheme: textTheme,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({
    required this.question,
    required this.answer,
  });
}

class _FAQItemWidget extends StatelessWidget {
  final FAQItem faqItem;
  final bool isExpanded;
  final VoidCallback onTap;
  final bool isDarkMode;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _FAQItemWidget({
    required this.faqItem,
    required this.isExpanded,
    required this.onTap,
    required this.isDarkMode,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          smoothness: 1,
        ),
        color: isDarkMode
            ? colorScheme.onSurface.withValues(alpha: 0.07)
            : colorScheme.surface,
        shadows: isDarkMode
            ? null
            : [
                BoxShadow(
                  offset: Offset(0, 10),
                  color: AppColors.kBlack.withValues(alpha: 0.06),
                  blurRadius: 148.4,
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      faqItem.question,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  12.width,
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: SizedBox.shrink(),
            secondChild: Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                faqItem.answer,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.7),
                  height: 1.5,
                ),
              ),
            ),
            crossFadeState:
                isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}
