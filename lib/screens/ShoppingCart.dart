import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import 'client_profile.dart' as cp;

/* =====================
   SHOPPING CART
===================== */

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final cartService = CartService.instance;
  bool showCheckout = false;

  // Formulario
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  String paymentMethod = 'Tarjeta de Crédito';

  // Campos de tarjeta / transferencia
  final cardNumberCtrl = TextEditingController();
  final cardNameCtrl = TextEditingController();
  final cardExpiryCtrl = TextEditingController();
  final cardCvvCtrl = TextEditingController();
  final bankNameCtrl = TextEditingController();
  final bankRefCtrl = TextEditingController();


  @override
  void initState() {
    super.initState();
    cartService.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    cartService.removeListener(_onCartChanged);
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    cardNumberCtrl.dispose();
    cardNameCtrl.dispose();
    cardExpiryCtrl.dispose();
    cardCvvCtrl.dispose();
    bankNameCtrl.dispose();
    bankRefCtrl.dispose();
    super.dispose();
  }


  void _onCartChanged() => setState(() {});

  void updateItem(String productId, int quantity) {
    cartService.updateQuantity(productId, quantity);
  }

  double get subtotal => cartService.subtotal;
  double get total => subtotal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text('Mi Carrito'),
      ),
      body: Column(
        children: [
          Expanded(child: cartService.items.isEmpty ? _emptyCart() : _cartContent()),
          if (cartService.items.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300, width: 1)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      Text(
                        _formatCurrency(total.toInt()),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF10B981),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _showCheckoutForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Proceder al Pago',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      bottomNavigationBar: cp.ClientBottomNavigation(
        active: cp.Screen.cart,
        onNavigate: (screen) {
          if (screen == cp.Screen.cart) return;
          if (screen == cp.Screen.catalog) {
            Navigator.pushReplacementNamed(context, '/ProductCatalog');
          } else if (screen == cp.Screen.orderHistory) {
            Navigator.pushReplacementNamed(context, '/OrderHistory');
          } else if (screen == cp.Screen.clientProfile) {
            Navigator.pushReplacementNamed(context, '/ClientProfile');
          }
        },
      ),
    );
  }

  /* =====================
     CARRITO VACÍO
  ===================== */

  Widget _emptyCart() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.shopping_bag_outlined,
                  size: 60, color: Colors.green.shade400),
            ),
            const SizedBox(height: 24),
            const Text(
              'Tu carrito está vacío',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            const Text(
              'Agrega productos para comenzar tu compra',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushReplacementNamed(context, '/ProductCatalog'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.shopping_bag, color: Colors.white),
              label: const Text('Explorar Productos', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  /* =====================
     CONTENIDO CARRITO
  ===================== */

  Widget _cartContent() {
    final cart = cartService.items;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...cart.map(_cartItem),
        const SizedBox(height: 16),
        _orderSummary(),
        const SizedBox(height: 120),
      ],
    );
  }

  Widget _cartItem(CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300, width: 1),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.network(item.product.image, fit: BoxFit.cover, errorBuilder: (c, e, st) {
              return Icon(Icons.image_not_supported, color: Colors.grey.shade400);
            }),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style:
                            const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                      onPressed: () => cartService.removeProduct(item.product.id),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  _formatCurrency(item.product.price.toInt()),
                  style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          _qtyButton(Icons.remove,
                            () => updateItem(item.product.id, item.quantity - 1)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w600)),
                          ),
                          _qtyButton(Icons.add,
                            () => updateItem(item.product.id, item.quantity + 1)),
                        ],
                      ),
                    ),
                    Text(
                      _formatCurrency((item.product.price * item.quantity).toInt()),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Color(0xFF10B981), fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: Colors.grey.shade700),
      ),
    );
  }

  /* =====================
     RESUMEN
  ===================== */

  Widget _orderSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        children: [
          const Text('Resumen de Compra',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black87)),
          const SizedBox(height: 16),
          _row('Subtotal', subtotal, isHighlight: false),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(thickness: 1),
          ),
          _row('Total', total, isTotal: true),
        ],
      ),
    );
  }

  Widget _row(String label, double value, {bool isTotal = false, bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              fontSize: isTotal ? 16 : 14,
              color: Colors.black87,
            ),
          ),
          Text(
            _formatCurrency(value.toInt()),
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? const Color(0xFF10B981) : (isHighlight ? const Color(0xFF10B981) : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  String _formatCurrency(int amount) {
    return '\$ ${amount.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (Match m) => '.')}';
  }

  Widget _confirmationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF10B981), size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF10B981), width: 2),
        ),
      ),
    );
  }

  Widget _buildOrderSummaryCheckout() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF10B981).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Resumen de Compra',
              style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black87, fontSize: 14)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal:', style: TextStyle(color: Colors.black87, fontSize: 13)),
              Text(_formatCurrency(subtotal.toInt()), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ),
          const Divider(height: 16, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total:', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black87, fontSize: 14)),
              Text(_formatCurrency(total.toInt()),
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 16)),
            ],
          ),
        ],
      ),
    );
  }

  void _showCheckoutForm() {
    final height = MediaQuery.of(context).size.height * 0.92;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SizedBox(
        height: height,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Center(
                    child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(4))),
                  ),
                  const SizedBox(height: 12),
                  const Text('Información de Contacto',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87)),
                  const SizedBox(height: 16),
                  _buildTextField(nameCtrl, 'Nombre Completo', Icons.person_outline),
                  const SizedBox(height: 14),
                  _buildTextField(emailCtrl, 'Correo Electrónico', Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 14),
                  _buildTextField(phoneCtrl, 'Teléfono', Icons.phone_outlined, keyboardType: TextInputType.phone),
                  const SizedBox(height: 18),
                  const Text('Método de Pago', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: paymentMethod,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'Tarjeta de Crédito', child: Text('💳 Tarjeta de Crédito')),
                        DropdownMenuItem(value: 'Transferencia Bancaria', child: Text('🏦 Transferencia Bancaria')),
                      ],
                      onChanged: (value) => setState(() => paymentMethod = value ?? 'Tarjeta de Crédito'),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Campos según método de pago
                  if (paymentMethod == 'Tarjeta de Crédito') ...[
                    _buildTextField(cardNumberCtrl, 'Número de Tarjeta', Icons.credit_card, keyboardType: TextInputType.number),
                    const SizedBox(height: 12),
                    _buildTextField(cardNameCtrl, 'Nombre en la Tarjeta', Icons.person, keyboardType: TextInputType.name),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: _buildTextField(cardExpiryCtrl, 'MM/AA', Icons.event, keyboardType: TextInputType.datetime)),
                      const SizedBox(width: 12),
                      SizedBox(width: 120, child: _buildTextField(cardCvvCtrl, 'CVV', Icons.lock_outline, keyboardType: TextInputType.number)),
                    ]),
                  ] else if (paymentMethod == 'Transferencia Bancaria') ...[
                    _buildTextField(bankNameCtrl, 'Banco', Icons.account_balance, keyboardType: TextInputType.text),
                    const SizedBox(height: 12),
                    _buildTextField(bankRefCtrl, 'Referencia de Pago', Icons.receipt_long, keyboardType: TextInputType.text),
                    const SizedBox(height: 8),
                    const Text('Envía el comprobante y guarda la referencia para seguimiento.', style: TextStyle(color: Colors.black54, fontSize: 13)),
                  ],

                  const SizedBox(height: 18),
                  _buildOrderSummaryCheckout(),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _completePurchase,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.check_circle, color: Colors.white),
                      label: const Text('Confirmar Compra', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: const Text('Cancelar', style: TextStyle(color: Colors.black54)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _completePurchase() {
    if (nameCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa todos los campos')),
      );
      return;
    }

    // Validar email
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(emailCtrl.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ingresa un correo válido')),
      );
      return;
    }

    // Validar teléfono (mínimo 7 dígitos)
    if (!RegExp(r'^[0-9]{7,}$').hasMatch(phoneCtrl.text.replaceAll(' ', ''))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ingresa un teléfono válido')),
      );
      return;
    }

    // Validación por método de pago
    if (paymentMethod == 'Tarjeta de Crédito') {
      final cardNum = cardNumberCtrl.text.replaceAll(' ', '');
      if (cardNum.length < 12) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Número de tarjeta inválido')));
        return;
      }
      if (cardNameCtrl.text.isEmpty || cardExpiryCtrl.text.isEmpty || cardCvvCtrl.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Por favor completa los datos de la tarjeta')));
        return;
      }
      if (!RegExp(r'^[0-9]{3,4} ').hasMatch('')) {
        // noop placeholder to avoid analyzer false-positive about unused regexp
      }
    } else if (paymentMethod == 'Transferencia Bancaria') {
      if (bankNameCtrl.text.isEmpty || bankRefCtrl.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Por favor completa los datos de la transferencia')));
        return;
      }
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('¡Compra Confirmada!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text('Tu pedido ha sido confirmado correctamente',
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _confirmationRow('Nombre:', nameCtrl.text),
            _confirmationRow('Correo:', emailCtrl.text),
            _confirmationRow('Teléfono:', phoneCtrl.text),
            _confirmationRow('Método de Pago:', paymentMethod),
            if (paymentMethod == 'Tarjeta de Crédito')
              _confirmationRow(
  'Tarjeta:',
  cardNumberCtrl.text.isNotEmpty
      ? '**** **** **** ${cardNumberCtrl.text.replaceAll(' ', '').substring(
            cardNumberCtrl.text.replaceAll(' ', '').length > 4
                ? cardNumberCtrl.text.replaceAll(' ', '').length - 4
                : 0)}'
      : '',
),

            if (paymentMethod == 'Transferencia Bancaria') ...[
              _confirmationRow('Banco:', bankNameCtrl.text),
              _confirmationRow('Referencia:', bankRefCtrl.text),
            ],
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total a Pagar:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text(_formatCurrency(total.toInt()),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF10B981))),
              ],
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              cartService.clear();
              nameCtrl.clear();
              emailCtrl.clear();
              phoneCtrl.clear();
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/OrderHistory');
            },
            child: const Text('Ver mis Pedidos'),          ),
        ],
      ),
    );
  }
}