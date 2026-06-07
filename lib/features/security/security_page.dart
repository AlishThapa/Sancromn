import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'riverpod/security_hardening_notifier.dart';
import 'models/security_state.dart';

class SecurityPage extends ConsumerWidget {
  const SecurityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final securityState = ref.watch(securityHardeningProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 4: Security Hardening'),
        backgroundColor: Colors.redAccent,
      ),
      body: securityState.when(
        data: (state) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSecurityStatusCard(state),
              const SizedBox(height: 24),
              const Text(
                'Security Features Verified:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _SecurityFeatureTile(
                icon: Icons.lock,
                title: 'SSL/TLS Pinning',
                description: 'Active certificate fingerprint validation on every request.',
                status: state.sslPinningStatus,
              ),
              _SecurityFeatureTile(
                icon: Icons.vpn_key,
                title: 'Hardware-Backed Keys',
                description: 'Unique keypair generated inside Secure Enclave / Keystore.',
                status: state.hardwareKeysStatus,
              ),
              _SecurityFeatureTile(
                icon: Icons.assignment_turned_in,
                title: 'Request Signing',
                description: 'HMAC-SHA256 signature appended to outbound headers.',
                status: state.requestSigningStatus,
              ),
              _SecurityFeatureTile(
                icon: Icons.verified_user,
                title: 'Platform Attestation',
                description: 'Google Play Integrity / Apple App Attest verification.',
                status: state.platformAttestationStatus,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => ref.read(securityHardeningProvider.notifier).recheckIntegrity(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Re-run Integrity Audit'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (state.isCompromised)
                      TextButton.icon(
                        onPressed: () => ref.read(securityHardeningProvider.notifier).bypassSecurity(),
                        icon: const Icon(Icons.security, color: Colors.green),
                        label: const Text('Simulate Uncompromised (Demo)', style: TextStyle(color: Colors.green)),
                      )
                    else
                      TextButton.icon(
                        onPressed: () => ref.read(securityHardeningProvider.notifier).simulateCompromise(),
                        icon: const Icon(Icons.bug_report, color: Colors.red),
                        label: const Text('Simulate Compromise (Demo)', style: TextStyle(color: Colors.red)),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildSecurityStatusCard(SecurityState state) {
    if (state.isInitializing) {
      return Card(
        elevation: 4,
        color: Colors.blue.shade50,
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator.adaptive(),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Security Audit in Progress...',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      'Verifying cryptographic anchors and platform integrity.',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      elevation: 4,
      color: state.isCompromised ? Colors.red.shade50 : Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              state.isCompromised ? Icons.error : Icons.check_circle,
              color: state.isCompromised ? Colors.red : Colors.green,
              size: 48,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.isCompromised ? 'Environment Compromised' : 'Environment Secure',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: state.isCompromised ? Colors.red : Colors.green,
                    ),
                  ),
                  Text(
                    state.isCompromised ? state.failureReason ?? 'Unknown error' : 'All security checks passed successfully.',
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SecurityFeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final SecurityCheckStatus status;

  const _SecurityFeatureTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (status) {
      SecurityCheckStatus.pending => Colors.grey,
      SecurityCheckStatus.verifying => Colors.blue,
      SecurityCheckStatus.passed => Colors.green,
      SecurityCheckStatus.failed => Colors.red,
    };

    final trailingIcon = switch (status) {
      SecurityCheckStatus.pending => const Icon(Icons.circle_outlined, color: Colors.grey),
      SecurityCheckStatus.verifying => const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator.adaptive(strokeWidth: 2),
        ),
      SecurityCheckStatus.passed => const Icon(Icons.verified, color: Colors.green),
      SecurityCheckStatus.failed => const Icon(Icons.warning, color: Colors.red),
    };

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: statusColor.withValues(alpha: 0.1),
        child: Icon(icon, color: statusColor),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(description),
      trailing: trailingIcon,
    );
  }
}
