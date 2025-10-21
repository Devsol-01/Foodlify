import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../data/models/orders_model.dart';

class CartTab extends StatelessWidget {
  final List<DemoVendorGroup> groups;
  final VoidCallback onUpdate;
  const CartTab({super.key, required this.groups, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) return const EmptyCartView();
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, i) =>
          VendorCartCard(group: groups[i], onChanged: onUpdate),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: groups.length,
    );
  }
}

class OngoingTab extends StatelessWidget {
  const OngoingTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const EmptyOrdersView(message: 'You have no ongoing orders');
  }
}

// ===================================
// lib/features/orders/tabs/completed_tab.dart
// ===================================

class CompletedTab extends StatelessWidget {
  const CompletedTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const EmptyOrdersView(message: 'You have no completed orders');
  }
}

// ===================================
// lib/features/orders/widgets/empty_state.dart
// ===================================

class EmptyCartView extends StatelessWidget {
  const EmptyCartView({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svg/basket_empty.svg', width: 120),
            const SizedBox(height: 16),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {},
              child: const Text('Add items to cart'),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyOrdersView extends StatelessWidget {
  final String message;
  const EmptyOrdersView({super.key, required this.message});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svg/basket_empty.svg', width: 120),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: () {}, child: const Text('Order now')),
          ],
        ),
      ),
    );
  }
}

class VendorCartCard extends StatelessWidget {
  final DemoVendorGroup group;
  final VoidCallback onChanged;
  const VendorCartCard({
    super.key,
    required this.group,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final subtotal = group.items.fold<double>(
      0,
      (s, i) => s + i.basePrice * i.qty,
    );
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              group.vendorName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              '${group.items.length} items • ₦${subtotal.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () {
                    group.items.clear();
                    onChanged();
                  },
                  child: const Text('Cancel order'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () async {
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (_) => VendorOrderSheet(group: group),
                    );
                    onChanged();
                  },
                  child: const Text('Check out'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VendorOrderSheet extends StatefulWidget {
  final DemoVendorGroup group;
  const VendorOrderSheet({super.key, required this.group});

  @override
  State<VendorOrderSheet> createState() => _VendorOrderSheetState();
}

class _VendorOrderSheetState extends State<VendorOrderSheet> {
  @override
  Widget build(BuildContext context) {
    double subtotal = widget.group.items.fold(
      0,
      (s, i) => s + i.basePrice * i.qty,
    );
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.88,
      builder: (_, controller) => Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: controller,
              padding: const EdgeInsets.all(16),
              itemCount: widget.group.items.length,
              itemBuilder: (_, i) => OrderLineItem(
                item: widget.group.items[i],
                onChanged: () => setState(() {}),
                onRemove: () => setState(() => widget.group.items.removeAt(i)),
              ),
            ),
          ),
          _SheetFooter(
            subtotal: subtotal,
            onSave: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class _SheetFooter extends StatelessWidget {
  final double subtotal;
  final VoidCallback onSave;
  const _SheetFooter({required this.subtotal, required this.onSave});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Row(
          children: [
            Text(
              'Subtotal  ₦${subtotal.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            FilledButton(onPressed: onSave, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}

class OrderLineItem extends StatelessWidget {
  final DemoCartItem item;
  final VoidCallback onChanged;
  final VoidCallback onRemove;
  const OrderLineItem({
    super.key,
    required this.item,
    required this.onChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage('assets/images/demo_burger.jpg'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        item.description,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text('₦${item.basePrice.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    if (item.qty > 1) {
                      item.qty--;
                      onChanged();
                    }
                  },
                ),
                Text('${item.qty}'),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () {
                    item.qty++;
                    onChanged();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onRemove,
                ),
              ],
            ),
            const SizedBox(height: 8),
            ExtrasDropdown(item: item, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

class ExtrasDropdown extends StatefulWidget {
  final DemoCartItem item;
  final VoidCallback onChanged;
  const ExtrasDropdown({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  State<ExtrasDropdown> createState() => _ExtrasDropdownState();
}

class _ExtrasDropdownState extends State<ExtrasDropdown> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final summary = widget.item.extras.isEmpty
        ? 'No extras'
        : widget.item.extras.join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).dividerColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Text('Extras'),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    summary,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Icon(_expanded ? Icons.expand_less : Icons.expand_more),
              ],
            ),
          ),
        ),
        if (_expanded) ...[
          const SizedBox(height: 8),
          _ExtrasList(
            value: widget.item.extras,
            onChanged: (list) {
              setState(() => widget.item.extras = list);
              widget.onChanged();
            },
          ),
        ],
      ],
    );
  }
}

class _ExtrasList extends StatefulWidget {
  final List<String> value;
  final ValueChanged<List<String>> onChanged;
  const _ExtrasList({required this.value, required this.onChanged});

  @override
  State<_ExtrasList> createState() => _ExtrasListState();
}

class _ExtrasListState extends State<_ExtrasList> {
  late List<String> _selected = List.of(widget.value);

  @override
  Widget build(BuildContext context) {
    final options = const [
      {'label': 'King fries', 'price': 5000},
      {'label': 'Coke', 'price': 1000},
      {'label': 'Extra sauce', 'price': 700},
    ];

    return Card(
      child: Column(
        children: [
          for (final opt in options)
            CheckboxListTile(
              title: Text("${opt['label']} +₦${opt['price']}"),
              value: _selected.contains(opt['label']),
              onChanged: (v) {
                setState(() {
                  v == true
                      ? _selected.add(opt['label'] as String)
                      : _selected.remove(opt['label']);
                });
                widget.onChanged(_selected);
              },
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8, right: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() => _selected.clear());
                  widget.onChanged(_selected);
                },
                child: const Text('Reset extras'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
