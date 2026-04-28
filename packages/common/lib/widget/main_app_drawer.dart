part of common;

class MainAppDrawer extends ConsumerWidget with ConfirmDialogMixin {
  const MainAppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Drawer(
        width: MediaQuery.sizeOf(context).width / 1.4,
        shape: const RoundedRectangleBorder(),
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            SizedBox(
              height: 150,
              child: DrawerHeader(
                child: Center(
                  child: Text(
                    context.localizations('appName'),
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),

            // profile menu
            Consumer(
              builder: (context, ref, child) {
                return ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(context.localizations('drawer.myProfile')),
                  onTap: () {
                    context.push('/$youRoute/$profileRoute');
                  },
                );
              },
            ),
            //settings  menu
            Consumer(
              builder: (context, ref, child) {
                return ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  onTap: () {
                    context.push('/$settingRoute/$profileRoute');
                  },
                );
              },
            ),
            // my wishlist menu
            Consumer(
              builder: (context, ref, child) {
                return ListTile(
                  leading: const Icon(Icons.favorite),
                  title: const Text('My Wishlist'),
                  onTap: () {
                    context.push('/wishlist');
                  },
                );
              },
            ),
            const SizedBox(height: kSmall),
            Divider(),
            const SizedBox(height: kSmall),
            VersionInfo(),
          ],
        ),
      ),
    );
  }
}
