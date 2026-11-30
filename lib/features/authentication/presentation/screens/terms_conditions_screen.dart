import 'package:flutter/material.dart';
import 'package:ofoq/features/authentication/presentation/screens/legal_document_screen.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  static const _sections = [
    LegalSection(title: 'terms_intro_title', content: 'terms_intro'),
    LegalSection(title: 'terms_account_title', content: 'terms_account'),
    LegalSection(
      title: 'terms_responsibility_title',
      content: 'terms_responsibility',
    ),
    LegalSection(title: 'terms_jobs_title', content: 'terms_jobs'),
    LegalSection(title: 'terms_content_title', content: 'terms_content'),
    LegalSection(
      title: 'terms_availability_title',
      content: 'terms_availability',
    ),
    LegalSection(
      title: 'terms_termination_title',
      content: 'terms_termination',
    ),
    LegalSection(title: 'terms_changes_title', content: 'terms_changes'),
  ];

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentScreen(
      title: 'terms_conditions',
      subtitle: 'terms_subtitle',
      icon: Icons.gavel_outlined,
      sections: _sections,
    );
  }
}
