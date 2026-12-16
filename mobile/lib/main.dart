import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_service.dart';
import 'database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
  final publishableKey = const String.fromEnvironment('SUPABASE_ANON_KEY');
  String? startupError;

  if (supabaseUrl.isEmpty || publishableKey.isEmpty) {
    startupError =
        'Provide SUPABASE_URL and SUPABASE_ANON_KEY using --dart-define.';
  } else {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        publishableKey: publishableKey,
      );
    } on Exception catch (error) {
      startupError = 'Could not initialize Supabase: $error';
    }
  }

  AppDatabase? database;
  if (startupError == null) {
    try {
      database = AppDatabase();
      await database.customSelect('SELECT 1').getSingle();
    } on Exception catch (error) {
      startupError = 'Could not initialize the local database: $error';
      await database?.close();
      database = null;
    }
  }

  runApp(TugmAniApp(database: database, startupError: startupError));
}

class TugmAniApp extends StatelessWidget {
  const TugmAniApp({
    super.key,
    required this.database,
    required this.startupError,
  });

  final AppDatabase? database;
  final String? startupError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TugmAni',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D6A4F)),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: startupError != null || database == null
          ? StartupErrorPage(
              message: startupError ?? 'App configuration is incomplete.',
            )
          : AuthGate(database: database!),
    );
  }
}

class StartupErrorPage extends StatelessWidget {
  const StartupErrorPage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.settings, size: 48),
              const SizedBox(height: 16),
              const Text(
                'TugmAni needs configuration',
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 12),
              Text(message, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    ),
  );
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.database});

  final AppDatabase database;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _api = TugmaniApi();
  final _profileLoads = <String, Future<void>>{};
  StreamSubscription<AuthState>? _authSubscription;
  Session? _session;
  AppProfile? _profile;
  RegistrationPayload? _registrationDraft;
  bool _loading = true;
  bool _needsProfile = false;
  bool _passwordRecovery = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _session = Supabase.instance.client.auth.currentSession;
    unawaited(_loadProfile(_session));
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      state,
    ) {
      if (state.event == AuthChangeEvent.initialSession) return;
      if (state.event == AuthChangeEvent.passwordRecovery && mounted) {
        setState(() => _passwordRecovery = true);
      }
      unawaited(_loadProfile(state.session));
    });
  }

  Future<void> _loadProfile(Session? session) async {
    if (session == null) {
      if (mounted) {
        setState(() {
          _session = null;
          _profile = null;
          _loading = false;
          _needsProfile = false;
          _error = null;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _session = session;
        _profile = null;
        _needsProfile = false;
        _error = null;
      });
    }

    final existingLoad = _profileLoads[session.accessToken];
    if (existingLoad != null) return existingLoad;

    final load = _performProfileLoad(session);
    _profileLoads[session.accessToken] = load;
    try {
      await load;
    } finally {
      _profileLoads.remove(session.accessToken);
    }
  }

  Future<void> _performProfileLoad(Session session) async {
    if (mounted) {
      setState(() {
        _session = session;
        _loading = true;
        _error = null;
      });
    }
    AppProfile? profile;
    try {
      profile = await _api.getCurrentProfile(session.accessToken);
      if (mounted) setState(() => _profile = profile);
    } on ApiException catch (error) {
      if (error.code != 'PROFILE_NOT_FOUND') {
        if (mounted) setState(() => _error = error.message);
        return;
      }
      final draft = _registrationDraft;
      if (draft != null) {
        try {
          profile = await _api.registerProfile(session.accessToken, draft);
          _registrationDraft = null;
          if (mounted) setState(() => _profile = profile);
        } on ApiException catch (registrationError) {
          if (registrationError.code == 'PROFILE_EXISTS') {
            try {
              profile = await _api.getCurrentProfile(session.accessToken);
              _registrationDraft = null;
              if (mounted) setState(() => _profile = profile);
            } on Exception catch (retryError) {
              if (mounted) setState(() => _error = retryError.toString());
            }
          } else if (mounted) {
            setState(() {
              _needsProfile = true;
              _error = registrationError.message;
            });
          }
        } on Exception catch (registrationError) {
          if (mounted) setState(() => _error = registrationError.toString());
        }
      } else if (mounted) {
        setState(() => _needsProfile = true);
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signIn(String email, String password) async {
    await Supabase.instance.client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<bool> _signUp(
    String email,
    String password,
    RegistrationPayload payload,
  ) async {
    _registrationDraft = payload;
    final response = await Supabase.instance.client.auth.signUp(
      email: email,
      password: password,
    );
    return response.session != null;
  }

  Future<void> _completeRegistration(RegistrationPayload payload) async {
    final session = _session;
    if (session == null) {
      throw StateError('Sign in before completing registration.');
    }
    final profile = await _api.registerProfile(session.accessToken, payload);
    _registrationDraft = null;
    if (mounted) {
      setState(() {
        _profile = profile;
        _needsProfile = false;
        _error = null;
      });
    }
  }

  Future<void> _sendPasswordReset(String email) async {
    await Supabase.instance.client.auth.resetPasswordForEmail(
      email,
      redirectTo: 'tugmani://reset-password',
    );
  }

  Future<void> _updatePassword(String password) async {
    await Supabase.instance.client.auth.updateUser(
      UserAttributes(password: password),
    );
    if (mounted) setState(() => _passwordRecovery = false);
  }

  Future<void> _signOut() async {
    try {
      await Supabase.instance.client.auth.signOut();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  @override
  void dispose() {
    unawaited(_authSubscription?.cancel());
    _api.close();
    unawaited(widget.database.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_passwordRecovery) {
      return PasswordRecoveryPage(onUpdate: _updatePassword);
    }
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null && _session != null && !_needsProfile) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Could not load your profile',
                    style: TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 12),
                  Text(_error!, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => _loadProfile(_session),
                    child: const Text('Try again'),
                  ),
                  TextButton(onPressed: _signOut, child: const Text('Log out')),
                ],
              ),
            ),
          ),
        ),
      );
    }
    if (_session == null) {
      return AuthPage(
        onLogin: _signIn,
        onSignup: _signUp,
        onReset: _sendPasswordReset,
      );
    }
    if (_needsProfile) {
      return RegistrationPage(onSubmit: _completeRegistration, error: _error);
    }

    final profile = _profile;
    if (profile == null) {
      return const Scaffold(body: Center(child: Text('Profile unavailable.')));
    }
    if ((profile.role == 'COOP_MANAGER' || profile.role == 'BUYER') &&
        profile.verificationStatus != 'VERIFIED') {
      return PendingVerificationPage(profile: profile, onSignOut: _signOut);
    }
    return MainShell(profile: profile, onSignOut: _signOut);
  }
}

enum AuthMode { login, register, forgot }

class AuthPage extends StatefulWidget {
  const AuthPage({
    super.key,
    required this.onLogin,
    required this.onSignup,
    required this.onReset,
  });

  final Future<void> Function(String email, String password) onLogin;
  final Future<bool> Function(
    String email,
    String password,
    RegistrationPayload payload,
  )
  onSignup;
  final Future<void> Function(String email) onReset;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  AuthMode _mode = AuthMode.login;

  @override
  Widget build(BuildContext context) {
    if (_mode == AuthMode.register) {
      return RegistrationPage(
        includeCredentials: true,
        onSubmitWithCredentials: widget.onSignup,
        onBack: () => setState(() => _mode = AuthMode.login),
      );
    }
    if (_mode == AuthMode.forgot) {
      return ForgotPasswordPage(
        onReset: widget.onReset,
        onBack: () => setState(() => _mode = AuthMode.login),
      );
    }
    return LoginPage(
      onLogin: widget.onLogin,
      onRegister: () => setState(() => _mode = AuthMode.register),
      onForgot: () => setState(() => _mode = AuthMode.forgot),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.onLogin,
    required this.onRegister,
    required this.onForgot,
  });

  final Future<void> Function(String email, String password) onLogin;
  final VoidCallback onRegister;
  final VoidCallback onForgot;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() {
      _error = null;
      _busy = true;
    });
    try {
      await widget.onLogin(_email.text.trim(), _password.text);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Log in to TugmAni',
    children: [
      TextField(
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        decoration: const InputDecoration(labelText: 'Email'),
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _password,
        obscureText: true,
        autofillHints: const [AutofillHints.password],
        decoration: const InputDecoration(labelText: 'Password'),
      ),
      if (_error != null) ErrorText(_error!),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'Signing in…' : 'Log in'),
      ),
      TextButton(
        onPressed: widget.onForgot,
        child: const Text('Forgot password'),
      ),
      TextButton(
        onPressed: widget.onRegister,
        child: const Text('Create account'),
      ),
    ],
  );
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({
    super.key,
    this.onSubmit,
    this.onSubmitWithCredentials,
    this.includeCredentials = false,
    this.onBack,
    this.error,
  });

  final Future<void> Function(RegistrationPayload payload)? onSubmit;
  final Future<bool> Function(
    String email,
    String password,
    RegistrationPayload payload,
  )?
  onSubmitWithCredentials;
  final bool includeCredentials;
  final VoidCallback? onBack;
  final String? error;

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _fullName = TextEditingController();
  final _phone = TextEditingController();
  final _farmName = TextEditingController();
  final _businessName = TextEditingController();
  String _role = 'FARMER';
  String _buyerType = 'OTHER';
  bool _consent = false;
  bool _busy = false;
  String? _error;
  String? _message;

  Future<void> _submit() async {
    if (!_consent) {
      setState(() => _error = 'Data privacy consent is required.');
      return;
    }
    if (_fullName.text.trim().length < 2) {
      setState(() => _error = 'Enter your full name.');
      return;
    }
    if (_role == 'BUYER' && _businessName.text.trim().isEmpty) {
      setState(() => _error = 'Enter your business name.');
      return;
    }

    final payload = RegistrationPayload(
      fullName: _fullName.text.trim(),
      role: _role,
      consent: true,
      phone: _phone.text.trim(),
      profile: _role == 'FARMER'
          ? {'farmName': _farmName.text.trim()}
          : _role == 'BUYER'
          ? {'businessName': _businessName.text.trim(), 'buyerType': _buyerType}
          : null,
    );
    setState(() {
      _error = widget.error;
      _message = null;
      _busy = true;
    });
    try {
      if (widget.includeCredentials) {
        final hasSession = await widget.onSubmitWithCredentials!(
          _email.text.trim(),
          _password.text,
          payload,
        );
        if (!hasSession) {
          setState(
            () => _message =
                'Check your email to confirm your account, then log in to complete your profile.',
          );
        }
      } else {
        await widget.onSubmit!(payload);
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _fullName.dispose();
    _phone.dispose();
    _farmName.dispose();
    _businessName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: widget.includeCredentials
        ? 'Create account'
        : 'Complete your profile',
    children: [
      if (widget.includeCredentials) ...[
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _password,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Password'),
        ),
        const SizedBox(height: 16),
      ],
      TextField(
        controller: _fullName,
        decoration: const InputDecoration(labelText: 'Full name'),
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _phone,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(labelText: 'Phone (optional)'),
      ),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(
        initialValue: _role,
        decoration: const InputDecoration(labelText: 'Account type'),
        items: const [
          DropdownMenuItem(value: 'FARMER', child: Text('Farmer')),
          DropdownMenuItem(
            value: 'COOP_MANAGER',
            child: Text('Cooperative manager'),
          ),
          DropdownMenuItem(value: 'BUYER', child: Text('Buyer')),
        ],
        onChanged: (value) => setState(() => _role = value ?? 'FARMER'),
      ),
      if (_role == 'FARMER') ...[
        const SizedBox(height: 16),
        TextField(
          controller: _farmName,
          decoration: const InputDecoration(labelText: 'Farm name (optional)'),
        ),
      ],
      if (_role == 'BUYER') ...[
        const SizedBox(height: 16),
        TextField(
          controller: _businessName,
          decoration: const InputDecoration(labelText: 'Business name'),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _buyerType,
          decoration: const InputDecoration(labelText: 'Business type'),
          items: const [
            DropdownMenuItem(value: 'RESTAURANT', child: Text('Restaurant')),
            DropdownMenuItem(value: 'WHOLESALER', child: Text('Wholesaler')),
            DropdownMenuItem(value: 'RETAILER', child: Text('Retailer')),
            DropdownMenuItem(
              value: 'PUBLIC_MARKET',
              child: Text('Public market'),
            ),
            DropdownMenuItem(value: 'LGU_PROGRAM', child: Text('LGU program')),
            DropdownMenuItem(value: 'OTHER', child: Text('Other')),
          ],
          onChanged: (value) => setState(() => _buyerType = value ?? 'OTHER'),
        ),
      ],
      const SizedBox(height: 8),
      CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        value: _consent,
        onChanged: (value) => setState(() => _consent = value ?? false),
        title: const Text('I consent to data processing under RA 10173.'),
      ),
      if (_error != null) ErrorText(_error!),
      if (_message != null) Text(_message!),
      const SizedBox(height: 8),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'Submitting…' : 'Continue'),
      ),
      if (widget.onBack != null)
        TextButton(
          onPressed: widget.onBack,
          child: const Text('Back to log in'),
        ),
    ],
  );
}

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({
    super.key,
    required this.onReset,
    required this.onBack,
  });

  final Future<void> Function(String email) onReset;
  final VoidCallback onBack;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _email = TextEditingController();
  String? _message;
  String? _error;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() {
      _message = null;
      _error = null;
      _busy = true;
    });
    try {
      await widget.onReset(_email.text.trim());
      if (mounted) {
        setState(
          () => _message = 'If the account exists, a reset link has been sent.',
        );
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Reset password',
    children: [
      TextField(
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(labelText: 'Email'),
      ),
      if (_error != null) ErrorText(_error!),
      if (_message != null) Text(_message!),
      const SizedBox(height: 12),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'Sending…' : 'Send reset link'),
      ),
      TextButton(onPressed: widget.onBack, child: const Text('Back to log in')),
    ],
  );
}

class PasswordRecoveryPage extends StatefulWidget {
  const PasswordRecoveryPage({super.key, required this.onUpdate});

  final Future<void> Function(String password) onUpdate;

  @override
  State<PasswordRecoveryPage> createState() => _PasswordRecoveryPageState();
}

class _PasswordRecoveryPageState extends State<PasswordRecoveryPage> {
  final _password = TextEditingController();
  String? _message;
  String? _error;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() {
      _error = null;
      _message = null;
      _busy = true;
    });
    try {
      await widget.onUpdate(_password.text);
      if (mounted) setState(() => _message = 'Password updated.');
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Choose a new password',
    children: [
      TextField(
        controller: _password,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'New password'),
      ),
      if (_error != null) ErrorText(_error!),
      if (_message != null) Text(_message!),
      const SizedBox(height: 12),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'Updating…' : 'Update password'),
      ),
    ],
  );
}

class PendingVerificationPage extends StatelessWidget {
  const PendingVerificationPage({
    super.key,
    required this.profile,
    required this.onSignOut,
  });

  final AppProfile profile;
  final Future<void> Function() onSignOut;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.hourglass_top, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Pending verification',
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 12),
              Text(
                'Your ${profile.role.toLowerCase().replaceAll('_', ' ')} account is awaiting administrator verification.',
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: onSignOut, child: const Text('Log out')),
            ],
          ),
        ),
      ),
    ),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.profile, required this.onSignOut});

  final AppProfile profile;
  final Future<void> Function() onSignOut;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = [
    ('Home', Icons.home),
    ('Harvests', Icons.grass),
    ('Availability', Icons.inventory_2),
    ('Notifications', Icons.notifications),
    ('Profile', Icons.person),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(_pages[_index].$1),
      actions: [
        IconButton(
          tooltip: 'Log out',
          onPressed: widget.onSignOut,
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: Column(
      children: [
        const LinearProgressIndicator(value: 1),
        Expanded(
          child: Center(
            child: _index == 4
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.person, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        widget.profile.fullName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(widget.profile.email),
                      Text(widget.profile.role.replaceAll('_', ' ')),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_pages[_index].$2, size: 48),
                      const SizedBox(height: 16),
                      Text('${_pages[_index].$1} placeholder'),
                    ],
                  ),
          ),
        ),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (value) => setState(() => _index = value),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.grass), label: 'Harvests'),
        NavigationDestination(
          icon: Icon(Icons.inventory_2),
          label: 'Availability',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications),
          label: 'Notifications',
        ),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'TugmAni',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                const Text('Philippine agricultural supply chain'),
                const SizedBox(height: 24),
                Text(title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 20),
                ...children,
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class ErrorText extends StatelessWidget {
  const ErrorText(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Text(
      message,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    ),
  );
}
