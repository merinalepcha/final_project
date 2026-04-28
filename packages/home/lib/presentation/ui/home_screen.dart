part of home;

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MainAppScaffold(
      widget: Center(
        child: Image.asset(
          'assets/images/final_design.png',
          package: 'home',
          errorBuilder: (context, error, stackTrace) {
            return const Text('Image failed to load');
          },
        ),
      ),
    );
  }
}
