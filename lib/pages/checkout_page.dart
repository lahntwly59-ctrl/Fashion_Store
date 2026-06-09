import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/theme/app_colors.dart';
import 'AddressBookPage.dart';
import 'order_success_page.dart';
import 'paymentMethodsPage.dart';

class CheckoutPage extends StatefulWidget {
  final double total;
  const CheckoutPage({super.key, required this.total});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  Map<String, dynamic>? selectedAddress;
  Map<String, dynamic>? selectedCard;
  String paymentMethod = 'cash';

  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  Future<List<Map<String, dynamic>>> getCollection(String name) async {
    if (uid == null) return [];

    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection(name)
        .get();

    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  Future<void> placeOrder() async {
    if (uid == null) return;

    if (selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select address first')),
      );
      return;
    }

    if (paymentMethod == 'card' && selectedCard == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select payment card')),
      );
      return;
    }

    final cartRef = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('cart');

    final cartSnapshot = await cartRef.get();

    await FirebaseFirestore.instance.collection('orders').add({
      'orderNumber': '#MD${DateTime.now().millisecondsSinceEpoch}',
      'userId': uid,
      'status': 'Processing',
      'total': widget.total,
      'createdAt': Timestamp.now(),
    });

    for (final doc in cartSnapshot.docs) {
      await doc.reference.delete();
    }

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
    );
  }

  String addressText(Map<String, dynamic> a) {
    return '${a['city'] ?? ''}, ${a['country'] ?? ''} - ${a['street'] ?? ''}';
  }

  String cardText(Map<String, dynamic> c) {
    final number = (c['number'] ?? c['cardNumber'] ?? '').toString();

    if (number.length >= 4) {
      return '**** **** **** ${number.substring(number.length - 4)}';
    }

    return number;
  }

  @override
  Widget build(BuildContext context) {
    if (uid == null) {
      return const Scaffold(
        body: Center(child: Text('Please login first')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<List<Map<String, dynamic>>>>(
        future: Future.wait([
          getCollection('Address Book'),
          getCollection('paymentMethods'),
        ]),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final addresses = snapshot.data![0];
          final cards = snapshot.data![1];

          selectedAddress ??= addresses.isNotEmpty ? addresses.first : null;
          selectedCard ??= cards.isNotEmpty ? cards.first : null;

          return ListView(
            padding: const EdgeInsets.all(18),
            children: [
              _title('Shipping Address'),
              const SizedBox(height: 12),

              if (addresses.isEmpty)
                _tile(
                  Icons.add_location_alt_outlined,
                  'Add Address',
                  'No address added yet',
                      () => _openPage(const AddressBookPage()),
                )
              else
                 DropdownButtonFormField<Map<String, dynamic>>(
                  value: selectedAddress,
                  decoration: const InputDecoration(
                    labelText: 'Choose Address',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                  items: addresses.map((address) {
                    return DropdownMenuItem(
                      value: address,
                      child: Text(
                        addressText(address),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => selectedAddress = value);
                  },
                ),

              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _openPage(const AddressBookPage()),
                icon: const Icon(Icons.add),
                label: const Text('Add New Address'),
              ),

              const SizedBox(height: 24),
              _title('Payment Method'),
              const SizedBox(height: 12),

              RadioListTile(
                value: 'cash',
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() => paymentMethod = value!);
                },
                title: const Text('Cash on Delivery'),
                subtitle: const Text('Pay when you receive your order'),
              ),

              RadioListTile(
                value: 'card',
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() => paymentMethod = value!);
                },
                title: const Text('Credit / Visa Card'),
                subtitle: const Text('Pay securely with your card'),
              ),

              if (paymentMethod == 'card') ...[
                const SizedBox(height: 12),

                if (cards.isEmpty)
                  _tile(
                    Icons.credit_card,
                    'Add Card',
                    'No payment cards added',
                        () => _openPage(const PaymentMethodsPage()),
                  )
                else
                  DropdownButtonFormField<Map<String, dynamic>>(
                    value: selectedCard,
                    decoration: const InputDecoration(
                      labelText: 'Choose Card',
                      prefixIcon: Icon(Icons.credit_card),
                    ),
                    items: cards.map((card) {
                      return DropdownMenuItem(
                        value: card,
                        child: Text(cardText(card)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedCard = value);
                    },
                  ),

                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _openPage(const PaymentMethodsPage()),
                  icon: const Icon(Icons.add),
                  label: const Text('Add New Card'),
                ),
              ],

              const SizedBox(height: 24),
              _totalBox(),
              const SizedBox(height: 24),

              FilledButton.icon(
                onPressed: placeOrder,
                icon: const Icon(Icons.lock_outline),
                label: const Text('Place Order'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _openPage(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );

    if (mounted) setState(() {});
  }

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _totalBox() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Total',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            '\$${widget.total.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}