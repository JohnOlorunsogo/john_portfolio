import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../repositories/portfolio_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Contact Section - "Encrypted Comms"
/// Terminal-styled form with success animation.
class ContactSection extends StatefulWidget {
  final PortfolioRepository repository;

  const ContactSection({super.key, required this.repository});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSubmitting = false;
  bool _showSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      await widget.repository.submitContactMessage(
        ContactMessage(
          name: _nameController.text,
          email: _emailController.text,
          message: _messageController.text,
          timestamp: DateTime.now(),
        ),
      );

      setState(() {
        _isSubmitting = false;
        _showSuccess = true;
      });

      // Reset after showing success
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() => _showSuccess = false);
          _nameController.clear();
          _emailController.clear();
          _messageController.clear();
        }
      });
    } catch (e) {
      setState(() => _isSubmitting = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Transmission failed: $e'),
            backgroundColor: AppTheme.warningOrange,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      color: AppTheme.surfaceMedium.withValues(alpha: 0.5),
      child: SectionWrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Contact',
              subtitle: 'Encrypted Comms // Get in Touch',
              accentColor: AppTheme.neonCyan,
            ),
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : 600,
                ),
                child: _showSuccess
                    ? _buildSuccessState()
                    : _buildForm(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessState() {
    return GlassmorphicCard(
      borderColor: AppTheme.serverGreen,
      child: Column(
        children: [
          Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.serverGreen.withValues(alpha: 0.2),
                  border: Border.all(color: AppTheme.serverGreen, width: 2),
                ),
                child: const Icon(
                  Icons.check,
                  size: 40,
                  color: AppTheme.serverGreen,
                ),
              )
              .animate()
              .scale(begin: const Offset(0, 0), curve: Curves.elasticOut)
              .then()
              .shimmer(duration: 1000.ms),
          const SizedBox(height: 24),
          Text(
            '// TRANSMISSION SENT',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.serverGreen,
              fontFamily: 'monospace',
            ),
          ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.2),
          const SizedBox(height: 12),
          Text(
            'Message received successfully. I\'ll respond within 24 hours.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ).animate(delay: 500.ms).fadeIn(),
        ],
      ),
    ).animate().fadeIn().scale(begin: const Offset(0.9, 0.9));
  }

  Widget _buildForm(BuildContext context) {
    return GlassmorphicCard(
          borderColor: AppTheme.neonCyan,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Terminal header
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.deeperSpace,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.yellow,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.serverGreen,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'contact@johnolorunsogo.dev ~ terminal',
                          style: TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 12,
                            fontFamily: 'monospace',
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Name field
                _buildTerminalField(
                  controller: _nameController,
                  label: 'name',
                  hint: 'Enter your name...',
                  validator: (v) => v?.isEmpty == true ? 'Name required' : null,
                ),
                const SizedBox(height: 16),

                // Email field
                _buildTerminalField(
                  controller: _emailController,
                  label: 'email',
                  hint: 'Enter your email...',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v?.isEmpty == true) return 'Email required';
                    if (!v!.contains('@')) return 'Invalid email format';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Message field
                _buildTerminalField(
                  controller: _messageController,
                  label: 'message',
                  hint: 'Enter your message...',
                  maxLines: 5,
                  validator: (v) =>
                      v?.isEmpty == true ? 'Message required' : null,
                ),
                const SizedBox(height: 32),

                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitForm,
                    child: _isSubmitting
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation(
                                    AppTheme.deepSpaceBlue,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text('TRANSMITTING...'),
                            ],
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.send),
                              SizedBox(width: 8),
                              Text('SEND TRANSMISSION'),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.1, curve: Curves.easeOutCubic);
  }

  Widget _buildTerminalField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '\$ $label: ',
          style: const TextStyle(
            color: AppTheme.neonCyan,
            fontFamily: 'monospace',
            fontSize: 14,
          ),
        ),
        Expanded(
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontFamily: 'monospace',
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: AppTheme.textMuted,
                fontFamily: 'monospace',
              ),
              filled: true,
              fillColor: AppTheme.deeperSpace,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
            validator: validator,
          ),
        ),
      ],
    );
  }
}
