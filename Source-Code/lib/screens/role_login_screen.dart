import 'package:flutter/material.dart';

import '../models/signal_sync_role.dart';
import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/signal_sync_logo.dart';

class RoleLoginScreen extends StatefulWidget {
  const RoleLoginScreen({
    super.key,
    required this.role,
  });

  final SignalSyncRole role;

  @override
  State<RoleLoginScreen> createState() => _RoleLoginScreenState();
}

class _RoleLoginScreenState extends State<RoleLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailFieldKey = GlobalKey<FormFieldState<String>>();
  final _accountController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;
  String? _loginError;

  @override
  void dispose() {
    _accountController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Enter your password.';
    if (value.length < 8) return 'Use at least 8 characters.';
    return null;
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() {
      _loginError = isValid
          ? 'Demo login unavailable: authentication is not connected.'
          : null;
    });
  }

  void _forgotPassword() {
    if (!(_emailFieldKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password reset is demo-only; no email was sent.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back to role selection',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.large,
            AppSpacing.small,
            AppSpacing.large,
            AppSpacing.xLarge,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: SignalSyncLogo(size: 72)),
                  const SizedBox(height: AppSpacing.large),
                  Text(
                    widget.role.signInTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Continue to your ${widget.role.title.toLowerCase()} workspace.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xLarge),
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          key: _emailFieldKey,
                          controller: _accountController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          validator: _validateEmail,
                          onChanged: (_) {
                            if (_loginError != null) {
                              setState(() => _loginError = null);
                            }
                          },
                          decoration: InputDecoration(
                            labelText: widget.role.accountLabel,
                            prefixIcon:
                                const Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.standard),
                        TextFormField(
                          key: const ValueKey('login-password'),
                          controller: _passwordController,
                          obscureText: !_passwordVisible,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          validator: _validatePassword,
                          onFieldSubmitted: (_) => _submit(),
                          onChanged: (_) {
                            if (_loginError != null) {
                              setState(() => _loginError = null);
                            }
                          },
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon:
                                const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              tooltip: _passwordVisible
                                  ? 'Hide password'
                                  : 'Show password',
                              onPressed: () => setState(
                                () => _passwordVisible = !_passwordVisible,
                              ),
                              icon: Icon(
                                _passwordVisible
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _forgotPassword,
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          child: _loginError == null
                              ? const SizedBox.shrink(
                                  key: ValueKey('no-login-error'),
                                )
                              : _LoginErrorBanner(
                                  key: const ValueKey('login-error'),
                                  message: _loginError!,
                                ),
                        ),
                        const SizedBox(height: AppSpacing.standard),
                        FilledButton(
                          onPressed: _submit,
                          child: const Text('Login'),
                        ),
                        if (widget.role == SignalSyncRole.trafficAuthority) ...[
                          const SizedBox(height: AppSpacing.small),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(context)
                                .pushNamed(AppRoutes.trafficAuthorityDashboard),
                            icon: const Icon(Icons.dashboard_outlined),
                            label: const Text('Preview sample dashboard'),
                          ),
                        ],
                        if (widget.role == SignalSyncRole.maintenanceTeam) ...[
                          const SizedBox(height: AppSpacing.small),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(context)
                                .pushNamed(AppRoutes.maintenanceTeamDashboard),
                            icon: const Icon(Icons.dashboard_outlined),
                            label: const Text('Preview sample dashboard'),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.large),
                  if (widget.role == SignalSyncRole.citizen) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'New to SignalSync?',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.citizenRegistration),
                          child: const Text('Create account'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.small),
                  ],
                  Text(
                    'Frontend preview · No account data is sent',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginErrorBanner extends StatelessWidget {
  const _LoginErrorBanner({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline_rounded, color: colors.onErrorContainer),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onErrorContainer,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
