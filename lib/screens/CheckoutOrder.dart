import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// ===== MODELOS =====
class Product {
  final String id;
  final String name;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });
}

/// ===== CHECKOUT SCREEN =====
class CheckoutOrder extends StatefulWidget {
  final List<CartItem> cart;
  final VoidCallback onCompleteOrder;
  final VoidCallback onBack;

  const CheckoutOrder({
    super.key,
    required this.cart,
    required this.onCompleteOrder,
    required this.onBack,
  });

  @override
  State<CheckoutOrder> createState() => _CheckoutOrderState();
}

class _CheckoutOrderState extends State<CheckoutOrder> {
  String? selectedPayment;
  bool isProcessing = false;

  final _formKey = GlobalKey<FormState>();

  final shipping = 15000;

  double get subtotal {
    return widget.cart.fold(
      0,
      (sum, item) => sum + item.product.price * item.quantity,
    );
  }

  double get total => subtotal + shipping;

  String formatCurrency(num amount) {
    return NumberFormat.currency(
      locale: 'es_CO',
      symbol: r'$',
      decimalDigits: 0,
    ).format(amount);
  }

  void handleCompleteOrder() {
    if (!_formKey.currentState!.validate()) return;
    if (selectedPayment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona un método de pago')),
      );
      return;
    }

    setState(() => isProcessing = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Pedido realizado con éxito!'),
        duration: Duration(seconds: 2),
      ),
    );

    Timer(const Duration(seconds: 1), () {
      widget.onCompleteOrder();
      setState(() => isProcessing = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finalizar Compra'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBack,
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _orderSummary(),
                  const SizedBox(height: 12),
                  _shippingInfo(),
                  const SizedBox(height: 12),
                  _paymentMethod(),
                  const SizedBox(height: 12),
                  _priceSummary(),
                ],
              ),
            ),
          ),

          /// BOTÓN FIJO
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey)),
              ),
              child: ElevatedButton(
                onPressed: isProcessing ? null : handleCompleteOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  isProcessing ? 'Procesando...' : 'Confirmar Pedido',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===== SECCIONES =====

  Widget _orderSummary() {
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Resumen del Pedido', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          ...widget.cart.take(3).map(
            (item) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 48,
                height: 48,
                color: Colors.grey[200],
                child: item.product.image.isNotEmpty
                    ? Image.network(item.product.image, fit: BoxFit.cover)
                    : const Icon(Icons.image),
              ),
              title: Text(item.product.name, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                '${item.quantity} x ${formatCurrency(item.product.price)}',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: Text(
                formatCurrency(item.product.price * item.quantity),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _shippingInfo() {
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on, color: const Color(0xFF10B981)),
              SizedBox(width: 8),
              Text('Información de Envío', style: TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          _input('Nombre completo'),
          _input('Dirección'),
          Row(
            children: [
              Expanded(child: _input('Ciudad')),
              const SizedBox(width: 12),
              Expanded(child: _input('Código Postal')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _paymentMethod() {
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.credit_card, color: const Color(0xFF10B981)),
              SizedBox(width: 8),
              Text('Método de Pago', style: TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          _paymentOption('card', 'Tarjeta de Crédito/Débito', Icons.credit_card),
          _paymentOption('pse', 'PSE', Icons.account_balance),
          _paymentOption('cash', 'Efectivo Contraentrega', Icons.wallet),
          if (selectedPayment == 'card') ...[
            const Divider(),
            _input('Número de Tarjeta'),
            Row(
              children: [
                Expanded(child: _input('Vencimiento')),
                const SizedBox(width: 12),
                Expanded(child: _input('CVV')),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _priceSummary() {
    return _card(
      Column(
        children: [
          _row('Subtotal', formatCurrency(subtotal)),
          _row('Envío', formatCurrency(shipping)),
          const Divider(),
          _row(
            'Total',
            formatCurrency(total),
            valueStyle: const TextStyle(
              fontSize: 18,
              color: Color(0xFF10B981),
            ),
          ),
        ],
      ),
    );
  }

  /// ===== COMPONENTES =====

  Widget _paymentOption(String id, String label, IconData icon) {
    return RadioListTile<String>(
      value: id,
      groupValue: selectedPayment,
      onChanged: (value) => setState(() => selectedPayment = value),
      title: Text(label),
      secondary: Icon(icon),
    );
  }

  Widget _input(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Campo obligatorio' : null,
      ),
    );
  }

  Widget _row(String label, String value,
      {TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: valueStyle),
        ],
      ),
    );
  }

  Widget _card(Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          ),
        ],
      ),
      child: child,
    );
  }
}
