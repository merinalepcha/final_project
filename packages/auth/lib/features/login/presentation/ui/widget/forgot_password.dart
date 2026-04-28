part of '../../../../../auth.dart';

class ForgotPassword extends ConsumerWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        const Spacer(),
        TextButton(
          onPressed: () {
            // Navigate to forgot password screen
            context.push('/forgot-password');
          },
          child: Text(
            context.localizations('auth.forgotPassword'),
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
