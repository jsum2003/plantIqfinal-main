import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'package:plantiq/main.dart';
import '../dashboard/dashboard_screen.dart';
import '../auth/login_screen.dart';
import 'package:plantiq/generated/l10n.dart';

class HoverText extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final Color normalColor;
  final Color hoverColor;

  const HoverText({
    super.key,
    required this.text,
    required this.onTap,
    required this.normalColor,
    required this.hoverColor,
  });

  @override
  State<HoverText> createState() => _HoverTextState();
}

class _HoverTextState extends State<HoverText> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click, // 👆 cambia cursor
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: _isHovered ? widget.hoverColor : widget.normalColor,
            decoration:TextDecoration.none, // ✅ subrayado en hover
          ),
        ),
      ),
    );
  }
}

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController =
      TextEditingController();

  bool _isHovered = false; // 👈 para el hover del botón

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colors.secondary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              width: 600,
              height: 600,
              padding: const EdgeInsets.all(40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaginaInicio(),
                        ),
                      );
                    },
                    child: Image.asset(
                      'assets/images/Logo_blanco.png',
                      width: 350,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    localizations.resetPasswordTitlePas,
                    style: TextStyle(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //password
                        TextFormField(
                          controller: _passwordController,
                          style: TextStyle(
                            color: colors.onSecondary,
                            fontWeight: FontWeight.normal,
                            fontSize: 15,
                          ),
                          cursorColor: colors.onSecondary,
                          decoration: InputDecoration(
                            labelText: localizations.passwordLabelPas,
                            labelStyle: TextStyle(
                              color: colors.onSecondary,
                              fontWeight: FontWeight.normal,
                              fontSize: 15,
                            ),
                            prefixIcon: Icon(
                              Icons.password,
                              color: colors.onSecondary,
                              size: 20,
                            ),
                            filled: true,
                            fillColor: colors.tertiary,
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: colors.onPrimary,
                                width: 1,
                              ),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: colors.secondary,
                                width: 1,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localizations.passwordEmptyError;
                            }
                            if (value.length < 6) {
                              return localizations.passwordTooShortError;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 40),

                        TextFormField(
                          controller: _confirmpasswordController,
                          style: TextStyle(
                            color: colors.onSecondary,
                            fontWeight: FontWeight.normal,
                            fontSize: 15,
                          ),
                          cursorColor: colors.onSecondary,
                          decoration: InputDecoration(
                            labelText: localizations.confirmPasswordLabelPas,
                            labelStyle: TextStyle(
                              color: colors.onSecondary,
                              fontWeight: FontWeight.normal,
                              fontSize: 15,
                            ),
                            prefixIcon: Icon(
                              Icons.password,
                              color: colors.onSecondary,
                              size: 20,
                            ),
                            filled: true,
                            fillColor: colors.tertiary,
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: colors.onPrimary,
                                width: 1,
                              ),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: colors.secondary,
                                width: 1,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localizations.confirmPasswordEmptyError;
                            }
                            if (value.length < 6) {
                              return localizations.passwordTooShortError;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 40),

                        // 🔹 BOTÓN CUADRADO COMO ELEVATEDBUTTON
                        Center(
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            onEnter: (_) => setState(() => _isHovered = true),
                            onExit: (_) => setState(() => _isHovered = false),
                            child: GestureDetector(
                              onTap: _submitForm,
                              child: AnimatedContainer(
                                duration: const Duration(
                                  milliseconds: 200,
                                ), // animación suave
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 26,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  // 👇 Cambiamos el color según el hover
                                  color: _isHovered
                                      ? colors.onBackground.withOpacity(
                                          0.85,
                                        ) // más claro
                                      : colors.onBackground,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: _isHovered
                                          ? 8
                                          : 16, // efecto hover
                                      offset: const Offset(2, 4),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  localizations.resetButton,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: colors.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        //enlace registro
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: colors.onPrimary,
                                fontSize: 16
                              ),
                              children: [
                                TextSpan(text: localizations.notRegisteredPas),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: HoverText(
                                    text: localizations.herePas,
                                    normalColor: colors.onBackground,
                                    hoverColor: colors.onPrimary,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const RegisterScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // enlace login
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: colors.onPrimary,
                                fontSize: 16
                              ),
                              children: [
                                TextSpan(text: localizations.loginTextPas),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: HoverText(
                                    text: localizations.herePas,
                                    normalColor: colors.onBackground,
                                    hoverColor: colors.onPrimary,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const LoginScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
