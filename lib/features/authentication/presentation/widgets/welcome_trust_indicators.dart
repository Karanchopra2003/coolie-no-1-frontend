import 'package:material_ui/material_ui.dart';

import 'welcome_trust_card.dart';

class WelcomeTrustIndicators extends StatelessWidget {
  const WelcomeTrustIndicators({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        WelcomeTrustCard(
          icon: Icons.verified_user_outlined,
          title: 'Verified Porters',
          description: 'Verified profiles',
        ),
        WelcomeTrustCard(
          icon: Icons.train_outlined,
          title: 'Platform Meet',
          description: 'Meet at your platform',
        ),
        WelcomeTrustCard(
          icon: Icons.policy_outlined,
          title: 'Clear Policy',
          description: 'Transparent policies',
        ),
      ],
    );
  }
}
