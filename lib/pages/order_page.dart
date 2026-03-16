import 'package:flutter/material.dart';

import '../models/cart_item.dart';

class OrderPageArgs {
  const OrderPageArgs({required this.items});

  final List<CartItem> items;
}

class OrderPage extends StatefulWidget {
  const OrderPage({super.key, required this.args});

  static const routeName = '/order';
  final OrderPageArgs args;

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _noteController = TextEditingController();
  String _paymentMethod = 'Kapida odeme';

  List<CartItem> get _items => widget.args.items;

  double get _subtotal {
    return _items.fold<double>(0, (sum, item) => sum + item.totalPrice);
  }

  double get _shipping => _subtotal >= 1500 ? 0 : 45;

  double get _grandTotal => _subtotal + _shipping;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _submitOrder() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Siparis alindi'),
          content: Text(
            '${_nameController.text}, siparisin hazirlaniyor.\nToplam: EUR ${_grandTotal.toStringAsFixed(2)}',
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context, true);
              },
              child: const Text('Tamam'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Siparis Olustur')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Siparis Ozeti',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ..._items.map(
            (item) => Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.product.imageUrl,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.image_not_supported_outlined),
                  ),
                ),
                title: Text(item.product.name),
                subtitle: Text('Adet: ${item.quantity}'),
                trailing: Text('EUR ${item.totalPrice.toStringAsFixed(2)}'),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _PriceRow(label: 'Ara Toplam', value: _subtotal),
                  _PriceRow(label: 'Kargo', value: _shipping),
                  const Divider(),
                  _PriceRow(label: 'Genel Toplam', value: _grandTotal, bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Teslimat Bilgileri',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Ad Soyad'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ad Soyad zorunludur.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Telefon'),
                  validator: (value) {
                    if (value == null || value.trim().length < 10) {
                      return 'Gecerli bir telefon girin.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _addressController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Adres'),
                  validator: (value) {
                    if (value == null || value.trim().length < 10) {
                      return 'Adres bilgisi cok kisa.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _paymentMethod,
                  decoration: const InputDecoration(labelText: 'Odeme Yontemi'),
                  items: const [
                    DropdownMenuItem(
                      value: 'Kapida odeme',
                      child: Text('Kapida odeme'),
                    ),
                    DropdownMenuItem(
                      value: 'Kart ile odeme',
                      child: Text('Kart ile odeme'),
                    ),
                    DropdownMenuItem(
                      value: 'Havale/EFT',
                      child: Text('Havale/EFT'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      _paymentMethod = value;
                    });
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _noteController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Siparis Notu (Opsiyonel)',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _submitOrder,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Siparisi Onayla'),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final double value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text('EUR ${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
