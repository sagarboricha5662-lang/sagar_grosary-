import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import 'order_confirmation_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  String _paymentMethod = 'COD'; // COD, UPI, Card

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Delivery Address'),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  validator: (value) => value!.isEmpty ? 'Enter Name' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Phone Number'),
                  keyboardType: TextInputType.phone,
                  validator: (value) => value!.isEmpty ? 'Enter Phone' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Address Line 1',
                  ),
                  validator: (value) => value!.isEmpty ? 'Enter Address' : null,
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(labelText: 'City'),
                        validator: (value) =>
                            value!.isEmpty ? 'Enter City' : null,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(labelText: 'Pincode'),
                        keyboardType: TextInputType.number,
                        validator: (value) =>
                            value!.isEmpty ? 'Enter Pincode' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Payment Method'),
                RadioListTile(
                  title: const Text('Cash on Delivery (COD)'),
                  value: 'COD',
                  groupValue: _paymentMethod,
                  activeColor: AppColors.primary,
                  onChanged: (value) =>
                      setState(() => _paymentMethod = value.toString()),
                ),
                RadioListTile(
                  title: const Text('UPI (GPay, PhonePe)'),
                  value: 'UPI',
                  groupValue: _paymentMethod,
                  activeColor: AppColors.primary,
                  onChanged: (value) =>
                      setState(() => _paymentMethod = value.toString()),
                ),
                RadioListTile(
                  title: const Text('Credit/Debit Card'),
                  value: 'Card',
                  groupValue: _paymentMethod,
                  activeColor: AppColors.primary,
                  onChanged: (value) =>
                      setState(() => _paymentMethod = value.toString()),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Order Summary'),
                ListTile(
                  title: const Text('Subtotal'),
                  trailing: Text('\$${cart.totalAmount.toStringAsFixed(2)}'),
                ),
                ListTile(
                  title: const Text('Delivery Fee'),
                  trailing: const Text('\$5.00'),
                ),
                ListTile(
                  title: const Text(
                    'Total',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Text(
                    '\$${(cart.totalAmount + 5).toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        cart.clear(); // Clear cart after order
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OrderConfirmationScreen(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('PLACE ORDER'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
