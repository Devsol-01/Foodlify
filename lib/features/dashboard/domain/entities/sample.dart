// lib/features/feed/sample/sample_data.dart
import 'package:foodlify/features/dashboard/domain/entities/section.dart';
import 'package:foodlify/features/dashboard/domain/entities/vendor_summary.dart';

import '../../data/models/item_models.dart';
import 'explore_chip.dart';

// ---------- Helpers
Money ngn(int minor) => Money('NGN', minor);

// ---------- VENDORS (multi-vertical)
final vendorSpar = VendorSummary(
  id: 'v_spar',
  name: 'Spar',
  tagline: 'Fresh groceries & more',
  heroImageUrl:
      'https://images.unsplash.com/photo-1511688878353-3a2f5be94cd7?w=1200',
  logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/8/8d/SPAR_logo.svg',
  rating: 4.5,
  ratingCount: 145,
  distance: const DistanceInfo(10),
  eta: const EtaInfo(30),
  delivery: DeliveryInfo(mode: 'courier', fee: ngn(12000)), // ₦120.00
  tags: const [LabelTag('grocery', 'Grocery'), LabelTag('deals', 'Deals')],
  promos: const [
    PromoBadge('10% off all items', iconSvg: 'assets/icons/gift.svg'),
  ],
  isOpen: true,
  isFavorite: false,
  collections: const ['grocery'],
  vertical: Vertical.grocery,
);

final vendorShoprite = VendorSummary(
  id: 'v_shoprite',
  name: 'Shoprite',
  tagline: 'Low prices you can trust',
  heroImageUrl:
      'https://images.unsplash.com/photo-1542834369-f10ebf06d3cb?w=1200',
  logoUrl: null,
  rating: 4.5,
  ratingCount: 201,
  distance: const DistanceInfo(10),
  eta: const EtaInfo(32),
  delivery: DeliveryInfo(mode: 'courier', fee: ngn(0)), // Free
  tags: const [LabelTag('mall', 'Shopping mall')],
  promos: const [PromoBadge('Up to 20% off', iconSvg: 'assets/icons/gift.svg')],
  isOpen: true,
  isFavorite: false,
  collections: const ['mall', 'grocery'],
  vertical: Vertical.grocery,
);

final vendorFiveGuys = VendorSummary(
  id: 'v_five_guys',
  name: 'Five Guys',
  tagline: 'Burgers & fries',
  heroImageUrl:
      'https://images.unsplash.com/photo-1550547660-d9450f859349?w=1200',
  rating: 4.6,
  ratingCount: 842,
  distance: const DistanceInfo(10),
  eta: const EtaInfo(25),
  delivery: DeliveryInfo(mode: 'courier', fee: ngn(8000)), // ₦80.00
  tags: const [LabelTag('fast_food', 'Fast food')],
  promos: const [],
  isOpen: true,
  isFavorite: true,
  collections: const ['restaurant', 'fast_food'],
  vertical: Vertical.restaurant,
);

final vendorShoppersPharmacy = VendorSummary(
  id: 'v_shoppers',
  name: 'Shoppers Drug Mart',
  tagline: 'Pharmacy & essentials',
  heroImageUrl:
      'https://images.unsplash.com/photo-1586015555751-63bb77f432ba?w=1200',
  rating: 4.4,
  ratingCount: 96,
  distance: const DistanceInfo(10),
  eta: const EtaInfo(35),
  delivery: DeliveryInfo(mode: 'courier', fee: ngn(15000)), // ₦150.00
  tags: const [LabelTag('pharmacy', 'Pharmacy')],
  promos: const [],
  isOpen: true,
  isFavorite: false,
  collections: const ['pharmacy'],
  vertical: Vertical.pharmacy,
);

// ---------- ITEMS (generalized across verticals)

// Food item with options (sizes + add-ons)
final itemPizza = ItemSummary(
  id: 'i_pizza_margherita',
  kind: ProductKind.food,
  vendorId: vendorFiveGuys.id,
  vendorName: vendorFiveGuys.name,
  title: 'Pizza Margherita',
  imageUrl: 'https://images.unsplash.com/photo-1548366086-7dfb3f3b4dfe?w=1200',
  price: Price(current: ngn(200000)), // ₦2,000.00
  hasOptions: true,
  isFavorite: false,
  rating: 4.6,
  promos: const [],
  tags: const [LabelTag('italian', 'Italian'), LabelTag('pizza', 'Pizza')],
  compliance: const ComplianceFlags(),
);

// Full details for the pizza (option groups)
final pizzaDetails = ItemDetails(
  base: itemPizza,
  description: 'Classic Margherita with San Marzano tomatoes and fresh basil.',
  groups: const [
    OptionGroup(
      id: 'g_size',
      name: 'Size',
      type: GroupType.single,
      minSelect: 1,
      maxSelect: 1,
      options: [
        OptionItem(id: 'opt_s', label: 'Small 8"', priceDelta: null),
        OptionItem(
          id: 'opt_m',
          label: 'Medium 12"',
          priceDelta: Money('NGN', 50000),
        ),
        OptionItem(
          id: 'opt_l',
          label: 'Large 16"',
          priceDelta: Money('NGN', 120000),
        ),
      ],
    ),
    OptionGroup(
      id: 'g_toppings',
      name: 'Extra toppings',
      type: GroupType.multi,
      minSelect: 0,
      maxSelect: 4,
      options: [
        OptionItem(
          id: 't_cheese',
          label: 'Extra Cheese',
          priceDelta: Money('NGN', 30000),
        ),
        OptionItem(
          id: 't_mushroom',
          label: 'Mushroom',
          priceDelta: Money('NGN', 25000),
        ),
        OptionItem(
          id: 't_olives',
          label: 'Olives',
          priceDelta: Money('NGN', 20000),
        ),
      ],
    ),
  ],
  attrs: const ItemAttributes(
    allergens: [Allergen('gluten', 'Gluten')],
    nutrition: Nutrition(
      kcal: 780,
      proteinG: 28,
      fatG: 32,
      carbsG: 90,
      basisLabel: 'per serving',
    ),
  ),
);

// Drink item (non-alcoholic)
final itemSoftDrink = ItemSummary(
  id: 'i_soft_drink_500',
  kind: ProductKind.drink,
  vendorId: vendorFiveGuys.id,
  vendorName: vendorFiveGuys.name,
  title: 'Soft Drink 500ml',
  imageUrl: 'https://images.unsplash.com/photo-1551024709-8f23befc6cf7?w=1200',
  price: const Price(
    current: Money('NGN', 60000),
    per: Unit(label: '500 ml', system: 'ml'),
  ),
  hasOptions: false,
  isFavorite: false,
  rating: 4.2,
  promos: const [],
  tags: const [LabelTag('drink', 'Drink'), LabelTag('soda', 'Soda')],
  compliance: const ComplianceFlags(),
);

// Pharmacy item (requires prescription)
final itemParacetamol = ItemSummary(
  id: 'i_paracetamol_500',
  kind: ProductKind.pharmacy,
  vendorId: vendorShoppersPharmacy.id,
  vendorName: vendorShoppersPharmacy.name,
  title: 'Paracetamol 500mg (10 tablets)',
  imageUrl:
      'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=1200',
  price: const Price(
    current: Money('NGN', 85000),
    per: Unit(label: '10 tablets', system: 'tablet'),
  ),
  hasOptions: false,
  isFavorite: false,
  rating: 4.8,
  promos: const [],
  tags: const [LabelTag('pain_relief', 'Pain relief')],
  compliance: const ComplianceFlags(ageRestricted: false),
);

final paracetamolDetails = ItemDetails(
  base: itemParacetamol,
  description: 'Analgesic/antipyretic. Contains paracetamol 500mg.',
  attrs: const ItemAttributes(
    requiresPrescription: false,
    activeIngredients: 'Paracetamol 500mg',
    dosage: '1 tablet every 8 hours (max 4/day)',
    expiryDate: null,
  ),
);

// Grocery item (pack info)
final itemMilk = ItemSummary(
  id: 'i_milk_pack',
  kind: ProductKind.grocery,
  vendorId: vendorSpar.id,
  vendorName: vendorSpar.name,
  title: 'Whole Milk 1L',
  imageUrl:
      'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=1200',
  price: const Price(
    current: Money('NGN', 120000),
    per: Unit(label: '1 L', system: 'L'),
  ),
  hasOptions: false,
  rating: 4.3,
  promos: const [PromoBadge('Best price')],
  tags: const [LabelTag('dairy', 'Dairy')],
  compliance: const ComplianceFlags(),
);

final milkDetails = ItemDetails(
  base: itemMilk,
  description: 'Fresh whole milk, pasteurized. Keep refrigerated.',
  attrs: const ItemAttributes(packInfo: '1L carton'),
);

// ---------- EXPLORE CHIPS
final exploreChips = <ExploreChip>[
  const ExploreChip(
    id: 'chinese',
    label: 'Chinese',
    iconSvg: 'assets/explore/chinese.svg',
    navigateToken: 'tag=chinese',
  ),
  const ExploreChip(
    id: 'burgers',
    label: 'Burgers',
    iconSvg: 'assets/explore/burger.svg',
    navigateToken: 'tag=burgers',
  ),
  const ExploreChip(
    id: 'coffee',
    label: 'Coffee',
    iconSvg: 'assets/explore/coffee.svg',
    navigateToken: 'tag=coffee',
  ),
  const ExploreChip(
    id: 'local_food',
    label: 'Local food',
    iconSvg: 'assets/explore/local.svg',
    navigateToken: 'tag=local_food',
  ),
  const ExploreChip(
    id: 'pastries',
    label: 'Pastries',
    iconSvg: 'assets/explore/pastries.svg',
    navigateToken: 'tag=pastries',
  ),
];

// ---------- SECTIONS (for lanes)

// Featured vendors (sponsored)
// final sectionFeaturedVendors = Section<VendorSummary>(
//   meta: const SectionMeta(
//     title: 'Featured',
//     subtitle: 'Sponsored',
//     sponsored: true,
//     kind: SectionKind.featuredVendors,
//     viewMoreToken: 'lane=featured_vendors',
//     hints: DisplayHints(cardAspect: 1.25, showFavorite: true),
//   ),
//   data: [vendorSpar, vendorShoprite],
// );
//
// // Fast food vendors
// final sectionFastFood = Section<VendorSummary>(
//   meta: const SectionMeta(
//     title: 'Fast food',
//     kind: SectionKind.vendors,
//     viewMoreToken: 'collection=fast_food',
//   ),
//   data: [vendorFiveGuys],
// );
//
// // Pharmacy vendors
// final sectionPharmacy = Section<VendorSummary>(
//   meta: const SectionMeta(
//     title: 'Pharmacy',
//     kind: SectionKind.vendors,
//     viewMoreToken: 'collection=pharmacy',
//   ),
//   data: [vendorShoppersPharmacy],
// );
//
// // Recommended items (mixed verticals)
// final sectionRecommended = Section<ItemSummary>(
//   meta: const SectionMeta(
//     title: 'Recommended for you',
//     kind: SectionKind.items,
//     viewMoreToken: 'lane=recommended',
//     hints: DisplayHints(cardAspect: 0.95),
//   ),
//   data: [itemPizza, itemSoftDrink, itemMilk, itemParacetamol],
// );
//
// // Explore chips
// final sectionExplore = Section<ExploreChip>(
//   meta: const SectionMeta(
//     title: 'Explore',
//     kind: SectionKind.exploreChips,
//   ),
//   data: exploreChips,
// );
//
// // ---------- Bundle everything for the dashboard
// final demoFeed = <Section<dynamic>>[
//   sectionFeaturedVendors,
//   sectionFastFood,
//   sectionPharmacy,
//   sectionRecommended,
//   sectionExplore,
// ];
