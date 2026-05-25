import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_state.dart';
import 'package:dots/src/features/authentication/domain/usecases/check_username_availability.dart';
import 'package:dots/src/features/authentication/domain/usecases/update_username.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../cubit/change_username_cubit.dart';
import '../cubit/change_username_state.dart';

class ChangeUsernamePage extends StatelessWidget {
  const ChangeUsernamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangeUsernameCubit(
        updateUsername: context.read<UpdateUsername>(),
        checkUsernameAvailability: context.read<CheckUsernameAvailability>(),
      ),
      child: const _ChangeUsernameView(),
    );
  }
}

class _ChangeUsernameView extends StatefulWidget {
  const _ChangeUsernameView();

  @override
  State<_ChangeUsernameView> createState() => _ChangeUsernameViewState();
}

class _ChangeUsernameViewState extends State<_ChangeUsernameView> {
  final TextEditingController _controller = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _isValidUsername(String value) {
    final trimmed = value.trim();
    if (trimmed.length < 3 || trimmed.length > 15) return false;
    final regex = RegExp(r'^[a-zA-Z0-9_]+( [a-zA-Z0-9_]+)*$');
    return regex.hasMatch(trimmed);
  }

  void _submit(UserProfileLoaded profileState) {
    final current = profileState.profile.username.trim();
    final next = _controller.text.trim();

    if (next.isEmpty) {
      setState(() => _validationError = 'Username is required.');
      return;
    }

    if (!_isValidUsername(next)) {
      setState(
        () => _validationError =
            'Use 3-15 letters, numbers, spaces, or underscores.',
      );
      return;
    }

    if (next.toLowerCase() == current.toLowerCase()) {
      setState(() => _validationError = 'Choose a new username.');
      return;
    }

    setState(() => _validationError = null);

    context.read<ChangeUsernameCubit>().submit(
          uid: profileState.profile.uid,
          username: next,
        );
  }

  @override
  Widget build(BuildContext context) {
    return AppGradientBackground(
      backgroundType: 2,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocListener<ChangeUsernameCubit, ChangeUsernameState>(
            listener: (context, state) {
              if (state.didSave) {
                final userState = context.read<UserProfileCubit>().state;
                if (userState is UserProfileLoaded) {
                  context.read<UserProfileCubit>().loadProfile(
                        userState.profile.uid,
                      );
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Username updated')),
                );
                context.pop();
              }
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 120),
              children: [
                _Header(onBack: () => context.pop()),
                const Gap(20),
                Text(
                  'Choose a unique username that represents you in the dots community.',
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.65),
                    fontSize: 13,
                  ),
                ),
                const Gap(20),
                BlocBuilder<UserProfileCubit, UserProfileState>(
                  builder: (context, state) {
                    if (state is UserProfileLoaded) {
                      return _CurrentUsernameCard(username: state.profile.username);
                    }
                    return const _CurrentUsernameCard(username: '');
                  },
                ),
                const Gap(18),
                _Label(text: 'New Username'),
                const Gap(8),
                _InputField(
                  controller: _controller,
                  hintText: 'Enter new username',
                ),
                const Gap(8),
                Text(
                  _validationError ??
                      'Usernames must be 3-15 characters and can include spaces or underscores.',
                  style: GoogleFonts.inter(
                    color: _validationError == null
                        ? Colors.white.withOpacity(0.45)
                        : const Color(0xFFFF6B6B),
                    fontSize: 11,
                  ),
                ),
                const Gap(20),
                BlocBuilder<ChangeUsernameCubit, ChangeUsernameState>(
                  builder: (context, state) {
                    final userState = context.read<UserProfileCubit>().state;
                    final canSubmit = userState is UserProfileLoaded;
                    final loadedState =
                        userState is UserProfileLoaded ? userState : null;
                    return _PrimaryButton(
                      label: state.isSaving ? 'Saving...' : 'Save Changes',
                      onTap: state.isSaving || !canSubmit
                          ? null
                          : () => _submit(loadedState!),
                    );
                  },
                ),
                const Gap(12),
                BlocBuilder<ChangeUsernameCubit, ChangeUsernameState>(
                  builder: (context, state) {
                    if (state.errorMessage == null) return const SizedBox.shrink();
                    return Text(
                      state.errorMessage!,
                      style: const TextStyle(color: Colors.redAccent),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onBack;

  const _Header({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(20),
          child: const SizedBox(
            height: 36,
            width: 36,
            child: Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),
        const Gap(8),
        Text(
          'Change Username',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: Colors.white.withOpacity(0.65),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _CurrentUsernameCard extends StatelessWidget {
  final String username;

  const _CurrentUsernameCard({required this.username});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1B33),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF12274A)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Username',
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                const Gap(6),
                Text(
                  username.isEmpty ? 'Loading...' : username,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit, color: Colors.white38, size: 18),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const _InputField({required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
      cursorColor: Colors.white70,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(
          color: Colors.white.withOpacity(0.35),
          fontSize: 13,
        ),
        filled: true,
        fillColor: const Color(0xFF07162C),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF162C52)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4A76FF)),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: onTap == null ? const Color(0xFF0C1F3E) : const Color(0xFF0E2B5F),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF193B75)),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
