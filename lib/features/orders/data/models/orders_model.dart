class DemoCartItem {
  final String id;
  final String name;
  final String description;
  final double basePrice;
  int qty;
  List<String> extras; // demo only
  DemoCartItem({
    required this.id,
    required this.name,
    required this.description,
    required this.basePrice,
    this.qty = 1,
    this.extras = const [],
  });
}

class DemoVendorGroup {
  final String id;
  final String vendorName;
  final String? vendorLogoAsset; // optional
  final List<DemoCartItem> items;
  DemoVendorGroup({
    required this.id,
    required this.vendorName,
    this.vendorLogoAsset,
    required this.items,
  });
}



final demoVendors = <DemoVendorGroup>[
  DemoVendorGroup(
    id: 'v1',
    vendorName: 'Crisp',
    vendorLogoAsset: 'assets/images/crisp_logo.png',
    items: [
      DemoCartItem(
        id: 'i1',
        name: 'Tokio Smash Burger',
        description: 'Double beef, cheddar, grilled onions, house sauce.',
        basePrice: 5000,
        qty: 1,
      ),
      DemoCartItem(
        id: 'i2',
        name: 'Fries Box',
        description: 'Crispy, golden, share size.',
        basePrice: 2500,
        qty: 1,
      ),
    ],
  ),
  DemoVendorGroup(
    id: 'v2',
    vendorName: 'Five Guys',
    vendorLogoAsset: 'assets/images/fiveguys_logo.png',
    items: [
      DemoCartItem(
        id: 'i3',
        name: 'Cheese Burger',
        description: 'Beef, cheese, pickles, ketchup.',
        basePrice: 5000,
        qty: 1,
      ),
    ],
  ),
];
