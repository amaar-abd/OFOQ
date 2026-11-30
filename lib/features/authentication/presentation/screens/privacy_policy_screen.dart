import 'package:flutter/material.dart';
import 'package:ofoq/features/authentication/presentation/screens/legal_document_screen.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _sections = [
    LegalSection(
      title: 'privacy_intro_title',
      content: 'privacy_intro',
    ),
    LegalSection(
      title: 'privacy_data_title',
      content: 'privacy_data',
    ),
    LegalSection(
      title: 'privacy_usage_title',
      content: 'privacy_usage',
    ),
    LegalSection(
      title: 'privacy_sharing_title',
      content: 'privacy_sharing',
    ),
    LegalSection(
      title: 'privacy_security_title',
      content: 'privacy_security',
    ),
    LegalSection(
      title: 'privacy_rights_title',
      content: 'privacy_rights',
    ),
    LegalSection(
      title: 'privacy_changes_title',
      content: 'privacy_changes',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentScreen(
      title: 'privacy_policy',
      subtitle: 'privacy_subtitle',
      icon: Icons.privacy_tip_outlined,
      sections: _sections,
    );
  }
}