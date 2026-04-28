part of '../../../../../auth.dart';

class PasswordFormField extends ConsumerWidget {
  final TextEditingController passwordController;
  const PasswordFormField({super.key, required this.passwordController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isObscure = ref.watch(
      loginControllerProvider.select((value) => value.isPasswordVisible),
    );

    return TextFormField(
      controller: passwordController,
      obscureText: isObscure ? false : true,
      decoration: InputDecoration(
        labelText: context.localizations('auth.password'),
        labelStyle: const TextStyle(color: Colors.blue),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(kSmall)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(kSmall)),
          borderSide: BorderSide(color: Colors.blue, width: 2),
        ),
        suffixIcon: const PasswordVisibility(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations('auth.passwordEmptyMessage');
        } else if (value.length < 8) {
          return context.localizations('auth.passwordMinLengthMessage');
        }
        return null;
      },
    );
  }
}
