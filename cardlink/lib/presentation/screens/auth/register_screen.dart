import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../providers/auth_provider.dart';

// ─── Password Strength ────────────────────────────────────────────────────────

enum PasswordStrength { none, tooShort, weak, fair, strong }

PasswordStrength _calculateStrength(String password) {
  if (password.isEmpty) return PasswordStrength.none;
  if (password.length < 8) return PasswordStrength.tooShort;
  int score = 0;
  if (password.length >= 8) score++;
  if (RegExp(r'[a-zA-Z]').hasMatch(password)) score++;
  if (RegExp(r'[0-9]').hasMatch(password)) score++;
  if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) score++;
  return PasswordStrength.values[score.clamp(0, 4)];
}

Color _strengthColor(PasswordStrength s) {
  switch (s) {
    case PasswordStrength.none:
    case PasswordStrength.tooShort:
      return AppColors.error;
    case PasswordStrength.weak:
      return const Color(0xFFF7A600);
    case PasswordStrength.fair:
      return AppColors.warning;
    case PasswordStrength.strong:
      return AppColors.success;
  }
}

String _strengthLabel(PasswordStrength s) {
  switch (s) {
    case PasswordStrength.none:
      return '';
    case PasswordStrength.tooShort:
      return 'Too short';
    case PasswordStrength.weak:
      return 'Weak';
    case PasswordStrength.fair:
      return 'Fair';
    case PasswordStrength.strong:
      return 'Strong';
  }
}

// ─── Progress Indicator ───────────────────────────────────────────────────────

class _StepProgress extends StatelessWidget {
  final int currentStep;
  const _StepProgress(this.currentStep);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 3 dots / active pill
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (i) {
            final isActive = i == currentStep;
            final isDone = i < currentStep;
            return Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: isActive ? 40 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: isDone
                        ? AppColors.success
                        : isActive
                            ? AppColors.primary
                            : AppColors.border,
                  ),
                ),
                if (i < 2) const SizedBox(width: 6),
              ],
            );
          }),
        ),
        const SizedBox(height: AppSpacing.lg),
        // Step circles with labels
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _stepCircle(label: 'Account', step: 1),
            _stepConnector(1),
            _stepCircle(label: 'Verify', step: 2),
            _stepConnector(2),
            _stepCircle(label: 'Profile', step: 3),
          ],
        ),
      ],
    );
  }

  Widget _stepCircle({required String label, required int step}) {
    final isDone = step < currentStep + 1 && !(step == currentStep + 1 && currentStep == 3);
    final isActive = step == currentStep + 1;
    final actuallyDone = step <= currentStep;

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: actuallyDone ? AppColors.success : AppColors.surface,
            border: Border.all(
              color: actuallyDone ? AppColors.success : AppColors.border,
              width: 2,
            ),
          ),
          child: Center(
            child: actuallyDone
                ? const Icon(Icons.check, color: Colors.white, size: 18)
                : Text(
                    '$step',
                    style: TextStyle(
                      color: isActive ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _stepConnector(int afterStep) {
    final isDone = afterStep <= currentStep;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        width: 32,
        height: 2,
        color: isDone ? AppColors.success : AppColors.border,
      ),
    );
  }
}

// ─── Step 1: Account ───────────────────────────────────────────────────────────

class _StepAccount extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onContinue;

  const _StepAccount({
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.onContinue,
  });

  @override
  State<_StepAccount> createState() => _StepAccountState();
}

class _StepAccountState extends State<_StepAccount> {
  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  void _validateAndContinue() {
    setState(() {
      _nameError = widget.nameController.text.trim().isEmpty ? 'Full name is required' : null;
      _emailError = _validateEmail(widget.emailController.text.trim());
      _passwordError = _validatePassword(widget.passwordController.text);
    });
    if (_nameError == null && _emailError == null && _passwordError == null && _agreedToTerms) {
      widget.onContinue();
    } else if (!(_nameError == null && _emailError == null && _passwordError == null)) {
      // Field errors shown inline
    }
  }

  String? _validateEmail(String v) {
    if (v.isEmpty) return 'Email is required';
    if (!v.contains('@') || !v.contains('.')) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String v) {
    if (v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final strength = _calculateStrength(widget.passwordController.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.md),
        // Full Name
        TextFormField(
          controller: widget.nameController,
          textCapitalization: TextCapitalization.words,
          onChanged: (_) => setState(() => _nameError = null),
          decoration: InputDecoration(
            labelText: 'Full Name',
            prefixIcon: const Icon(Icons.person_outlined, size: 20),
            errorText: _nameError,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        // Email
        TextFormField(
          controller: widget.emailController,
          keyboardType: TextInputType.emailAddress,
          onChanged: (_) => setState(() => _emailError = null),
          decoration: InputDecoration(
            labelText: 'Email',
            prefixIcon: const Icon(Icons.email_outlined, size: 20),
            errorText: _emailError,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        // Password
        TextFormField(
          controller: widget.passwordController,
          obscureText: _obscurePassword,
          onChanged: (_) => setState(() => _passwordError = null),
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: const Icon(Icons.lock_outlined, size: 20),
            errorText: _passwordError,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                size: 20,
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        // Strength meter
        _PasswordStrengthMeter(strength: strength),
        const SizedBox(height: AppSpacing.md),
        // Terms
        GestureDetector(
          onTap: () => setState(() => _agreedToTerms = !_agreedToTerms),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: Checkbox(
                  value: _agreedToTerms,
                  onChanged: (v) => setState(() => _agreedToTerms = v ?? false),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  activeColor: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'I agree to the Terms of Service and Privacy Policy',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // Continue
        ElevatedButton(
          onPressed: _agreedToTerms ? _validateAndContinue : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.border,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            elevation: 0,
          ),
          child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}

class _PasswordStrengthMeter extends StatelessWidget {
  final PasswordStrength strength;
  const _PasswordStrengthMeter({required this.strength});

  @override
  Widget build(BuildContext context) {
    if (strength == PasswordStrength.none) return const SizedBox.shrink();
    final filled = strength.index;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) {
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: i < filled ? _strengthColor(strength) : AppColors.border,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Text(
          _strengthLabel(strength),
          style: TextStyle(
            fontSize: 11,
            color: _strengthColor(strength),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ─── Step 2: Verify ───────────────────────────────────────────────────────────

class _StepVerify extends StatefulWidget {
  final String email;
  final VoidCallback onVerify;
  final VoidCallback onResend;

  const _StepVerify({
    required this.email,
    required this.onVerify,
    required this.onResend,
  });

  @override
  State<_StepVerify> createState() => _StepVerifyState();
}

class _StepVerifyState extends State<_StepVerify> {
  final List<TextEditingController> _controllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  String _code = '';
  bool _isVerifying = false;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 6; i++) {
      _controllers[i].addListener(() => _onDigitChanged(i));
    }
  }

  void _onDigitChanged(int index) {
    final val = _controllers[index].text;
    if (val.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    setState(() {
      _code = _controllers.map((c) => c.text).join();
    });
  }

  void _onKey(int index, RawKeyEvent event) {
    if (event is RawKeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.length != 6) return;
    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _isVerifying = false);
      widget.onVerify();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.md),
        Text(
          'Verify your email',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Enter the 6-digit code sent to\n${widget.email}',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // OTP boxes
        Row(
          children: List.generate(6, (i) {
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: i < 5 ? 8 : 0),
                child: RawKeyboardListener(
                  focusNode: FocusNode(),
                  onKey: (e) => _onKey(i, e),
                  child: TextField(
                    controller: _controllers[i],
                    focusNode: _focusNodes[i],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton(
          onPressed: _code.length == 6 && !_isVerifying ? _verify : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.border,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            elevation: 0,
          ),
          child: _isVerifying
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : const Text('Verify', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Didn't receive a code? ", style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            GestureDetector(
              onTap: () {
                widget.onResend();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Verification code resent'),
                    backgroundColor: AppColors.success,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Resend',
                style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Step 3: Profile ─────────────────────────────────────────────────────────

class _StepProfile extends StatefulWidget {
  final VoidCallback onComplete;

  const _StepProfile({required this.onComplete});

  @override
  State<_StepProfile> createState() => _StepProfileState();
}

class _StepProfileState extends State<_StepProfile> {
  final _phoneController = TextEditingController();
  bool _isCompleting = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    setState(() => _isCompleting = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) {
      setState(() => _isCompleting = false);
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.md),
        Text(
          'Complete your profile',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Add a photo and phone number (optional)',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // Avatar
        Center(
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Photo picker coming soon'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryLight,
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary, size: 28),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Add Photo',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // Phone
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Phone (optional)',
            prefixIcon: const Icon(Icons.phone_outlined, size: 20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            hintText: '+1 (555) 000-0000',
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton(
          onPressed: _isCompleting ? null : _complete,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.border,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
            elevation: 0,
          ),
          child: _isCompleting
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : const Text('Complete Setup', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}

// ─── Main Register Screen ─────────────────────────────────────────────────────

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  late PageController _pageController;
  int _currentStep = 0;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoadingStep1 = false;
  String? _step1Error;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goToStep(int step) {
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    setState(() => _currentStep = step);
  }

  Future<void> _step1Continue() async {
    // Validate terms
    // Already validated in _StepAccount

    setState(() {
      _isLoadingStep1 = true;
      _step1Error = null;
    });

    try {
      final success = await ref.read(authStateProvider.notifier).register(
        _emailController.text.trim(),
        _passwordController.text,
        _nameController.text.trim(),
      );

      if (mounted) {
        if (success) {
          _goToStep(1);
        } else {
          final authState = ref.read(authStateProvider);
          setState(() => _step1Error = authState.error ?? 'Registration failed. Please try again.');
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _step1Error = _extractError(e));
      }
    } finally {
      if (mounted) setState(() => _isLoadingStep1 = false);
    }
  }

  String _extractError(dynamic error) {
    final msg = error.toString();
    if (msg.contains('409') || msg.contains('already exists')) return 'Email already registered';
    if (msg.contains('400')) return 'Invalid registration data';
    if (msg.contains('connection') || msg.contains('SocketException')) return 'Cannot connect to server';
    if (msg.contains('timeout')) return 'Connection timed out';
    return 'Registration failed. Please try again.';
  }

  void _step2Verify() {
    // Backend verify call is a placeholder — always succeeds after OTP entry
    _goToStep(2);
  }

  void _step2Resend() {
    // Placeholder: call POST /api/auth/verify with {email, action: 'resend'}
  }

  Future<void> _step3Complete() async {
    // Placeholder: PUT /api/auth/profile with {phone, avatar}
    // Store token as 'token' per spec
    try {
      final storage = ref.read(secureStorageProvider);
      final authState = ref.read(authStateProvider);
      if (authState.user != null) {
        // Token already stored by auth provider under 'auth_token'
        // Re-store under 'token' per spec
        final token = await storage.read(key: 'auth_token');
        if (token != null) {
          await storage.write(key: 'token', value: token);
        }
      }
    } catch (_) {}
    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for auth errors
    ref.listen<AuthState>(authStateProvider, (prev, next) {
      if (next.error != null && prev?.error != next.error && _currentStep == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_extractError(next.error!)),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 0),
              child: Column(
                children: [
                  // Back button + title
                  Row(
                    children: [
                      if (_currentStep > 0)
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                          onPressed: () => _goToStep(_currentStep - 1),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        )
                      else
                        const SizedBox(width: 40),
                      Expanded(
                        child: Text(
                          'Create Account',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Progress
                  _StepProgress(_currentStep),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            // Error banner for step 1
            if (_step1Error != null && _currentStep == 0)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: AppColors.error, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _step1Error!,
                          style: const TextStyle(fontSize: 13, color: AppColors.error),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => _step1Error = null),
                        child: const Icon(Icons.close, color: AppColors.error, size: 16),
                      ),
                    ],
                  ),
                ),
              ),
            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (step) => setState(() => _currentStep = step),
                children: [
                  // Step 1: Account
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: _isLoadingStep1
                        ? const SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(color: AppColors.primary),
                            ),
                          )
                        : _StepAccount(
                            nameController: _nameController,
                            emailController: _emailController,
                            passwordController: _passwordController,
                            onContinue: _step1Continue,
                          ),
                  ),
                  // Step 2: Verify
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: _StepVerify(
                      email: _emailController.text.trim(),
                      onVerify: _step2Verify,
                      onResend: _step2Resend,
                    ),
                  ),
                  // Step 3: Profile
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: _StepProfile(onComplete: _step3Complete),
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
