import 'package:flutter/material.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms and Conditions'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: const Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  'DigiECS (Digi Enterprise Compliance Software)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Digicode Software Private Limited',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TnCSection(
                          heading: '1. Acceptance of Terms',
                          content:
                          'By downloading, accessing, or using DigiECS, you agree to be bound by these Terms and Conditions and our Privacy Policy. If you do not agree, please do not use the App.',
                        ),
                        _TnCSection(
                          heading: '2. Use of the App',
                          content:
                          'You agree to use the App only for lawful purposes and in accordance with these Terms. You must not:',
                          bulletPoints: [
                            'Violate any applicable laws or regulations.',
                            'Infringe upon the rights of others.',
                            'Attempt to disrupt or compromise the app’s functionality.',
                          ],
                        ),
                        _TnCSection(
                          heading: '3. User Accounts',
                          content:
                          'To use certain features, you may need to create an account. You agree to:',
                          bulletPoints: [
                            'Provide accurate and complete information.',
                            'Maintain the confidentiality of your login credentials.',
                            'Accept responsibility for all activities under your account.',
                          ],
                        ),
                        _TnCSection(
                          heading: '4. Intellectual Property',
                          content:
                          'All content in the App—including text, graphics, logos, and software—is the property of Digicode Software Private Limited or its licensors and is protected by copyright, trademark, and other laws.\nYou may not copy, modify, distribute, or create derivative works from our content without prior written permission.',
                        ),
                        _TnCSection(
                          heading: '5. User-Generated Content',
                          content: 'If the App allows users to post content (e.g., comments, reviews): You retain ownership of your content.',
                        ),
                        _TnCSection(
                          heading: '7. Termination',
                          content:
                          'We may terminate or suspend access to the App without notice for conduct that we believe violates these Terms or is harmful to other users or us.',
                        ),
                        _TnCSection(
                          heading: '9. Limitation of Liability',
                          content:
                          'To the fullest extent permitted by law, we shall not be liable for any indirect, incidental, special, or consequential damages resulting from your use of the App.',
                        ),
                        _TnCSection(
                          heading: '11. Changes to These Terms',
                          content:
                          'We may update these Terms from time to time. Continued use of the App after changes means you accept the revised Terms. We’ll notify you via the App or email if the changes are significant.',
                        ),
                        _TnCSection(
                          heading: '12. Contact Us',
                          content:
                          'If you have questions about these Terms, contact us at: support@digicodesoftware.com',
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                // SizedBox(
                //   width: double.infinity,
                //   child: ElevatedButton(
                //     onPressed: () {},
                //     child: const Text('Accept'),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TnCSection extends StatelessWidget {
  final String heading;
  final String content;
  final List<String>? bulletPoints;

  const _TnCSection({
    required this.heading,
    required this.content,
    this.bulletPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(content),
          if (bulletPoints != null) ...[
            const SizedBox(height: 6),
            ...bulletPoints!.map((point) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• ', style: TextStyle(fontSize: 14)),
                Expanded(child: Text(point)),
              ],
            )),
          ]
        ],
      ),
    );
  }
}
