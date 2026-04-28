part of '../../you.dart';

class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MainAppScaffold(
      widget: Column(
        children: [
          // profile
          ListTile(
            title: Text('Profile'),
            subtitle: Text('Manage your profile'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/profile');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('/you/profile');
            },
          ),

          // Orders
          ListTile(
            title: Text('Orders'),
            subtitle: Text('Manage your orders'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/orders');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('/you/orders');
            },
          ),
          // Buy Again
          ListTile(
            title: Text('Buy Again'),
            subtitle: Text('Manage your buy again'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/buy-again');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('/you/buy-again');
            },
          ),
          // My Account
          ListTile(
            title: Text('My Account'),
            subtitle: Text('Manage your account'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/account');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('');
            },
          ),
          // Addresses
          ListTile(
            title: Text('Addresses'),
            subtitle: Text('Manage your addresses'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/addresses');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('');
            },
          ),
          // Wishlist
          ListTile(
            title: Text('Wishlist'),
            subtitle: Text('Manage your wishlist'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/wishlist');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('');
            },
          ),
          //Cart
          ListTile(
            title: Text('Cart'),
            subtitle: Text('Manage your cart'),
            trailing: IconButton(
              onPressed: () {
                context.go('/you/cart');
              },
              icon: const Icon(Icons.navigate_next),
            ),
            onTap: () {
              context.go('');
            },
          ),
        ],
      ),
    );
  }
}
