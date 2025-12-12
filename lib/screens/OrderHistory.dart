import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'client_profile.dart' as cp;

/// =====================
/// MODELOS
/// =====================
class OrderItem {
  final String productName;
  final int quantity;
  final int price;

  OrderItem({
    required this.productName,
    required this.quantity,
    required this.price,
  });
}

class Order {
  final String id;
  final String date;
  final String status;
  final int total;
  final List<OrderItem> items;
  final String shippingAddress;
  final String paymentMethod;

  Order({
    required this.id,
    required this.date,
    required this.status,
    required this.total,
    required this.items,
    required this.shippingAddress,
    required this.paymentMethod,
  });
}

/// =====================
/// SCREEN
/// =====================
class OrderHistoryScreen extends StatefulWidget {
  final Function(cp.Screen) onNavigate;

  const OrderHistoryScreen({super.key, required this.onNavigate});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  Order? selectedOrder;

  final List<Order> orders = [
    Order(
      id: 'PED2341',
      date: '22 Nov 2025, 14:30',
      status: 'Completado',
      total: 580200,
      shippingAddress: 'Calle 72 #10-34, Bogotá, Colombia',
      paymentMethod: 'Tarjeta de Crédito',
      items: [
        OrderItem(productName: 'Aceite de Coco Orgánico', quantity: 2, price: 215000),
        OrderItem(productName: 'Miel Natural Premium', quantity: 1, price: 165200),
        OrderItem(productName: 'Té Verde Matcha', quantity: 2, price: 200000),
      ],
    ),
    Order(
      id: 'PED2145',
      date: '18 Nov 2025, 16:45',
      status: 'En Proceso',
      total: 939200,
      shippingAddress: 'Avenida 6 #28-45, Cali, Colombia',
      paymentMethod: 'Transferencia Bancaria',
      items: [
        OrderItem(productName: 'Café Orgánico Premium', quantity: 4, price: 480000),
        OrderItem(productName: 'Cacao en Polvo', quantity: 3, price: 339200),
      ],
    ),
    Order(
      id: 'PED2087',
      date: '15 Nov 2025, 12:20',
      status: 'Cancelado',
      total: 269200,
      shippingAddress: 'Cartagena, Colombia',
      paymentMethod: 'Contraentrega',
      items: [
        OrderItem(productName: 'Semillas de Chía', quantity: 1, price: 98000),
      ],
    ),
  ];

  /// =====================
  /// HELPERS
  /// =====================
  String formatCurrency(int amount) {
    final formatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Completado':
        return const Color(0xFF10B981);
      case 'En Proceso':
        return Colors.blue;
      case 'Pendiente':
        return Colors.orange;
      case 'Cancelado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Icon statusIcon(String status) {
    switch (status) {
      case 'Completado':
        return const Icon(Icons.check_circle, color: Color(0xFF10B981));
      case 'En Proceso':
        return const Icon(Icons.schedule, color: Colors.blue);
      case 'Pendiente':
        return const Icon(Icons.schedule, color: Colors.orange);
      case 'Cancelado':
        return const Icon(Icons.cancel, color: Colors.red);
      default:
        return const Icon(Icons.help);
    }
  }

  /// =====================
  /// DETAIL DIALOG
  /// =====================
  void openDetail(Order order) {
    setState(() => selectedOrder = order);

    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header con botón cerrar
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pedido #${order.id}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor(order.status).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: statusColor(order.status).withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              order.status,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: statusColor(order.status),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                      color: Colors.grey.shade600,
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _info('Dirección', order.shippingAddress),
                      const SizedBox(height: 12),
                      _info('Pago', order.paymentMethod),
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Text(
                        'Productos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...order.items.map(
                        (item) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.productName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Cantidad: ${item.quantity}',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                formatCurrency(item.price),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            formatCurrency(order.total),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Botón cerrar en el footer
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Cerrar',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            '$label:',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  /// =====================
  /// UI
  /// =====================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Historial de Pedidos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => widget.onNavigate(cp.Screen.catalog),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (_, index) {
          final order = orders[index];

          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.inventory),
                      const SizedBox(width: 8),
                      Text('Pedido #${order.id}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Spacer(),
                      statusIcon(order.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(order.date, style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(
                        label: Text(order.status),
                        labelStyle: TextStyle(color: statusColor(order.status)),
                        backgroundColor: statusColor(order.status).withOpacity(0.15),
                      ),
                      Text('${order.items.length} productos'),
                    ],
                  ),

                  const Divider(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total'),
                      Text(
                        formatCurrency(order.total),
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  OutlinedButton.icon(
                    onPressed: () => openDetail(order),
                    icon: const Icon(Icons.remove_red_eye),
                    label: const Text('Ver detalle'),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: cp.ClientBottomNavigation(
        active: cp.Screen.orderHistory,
        onNavigate: (screen) {
          if (screen == cp.Screen.catalog) {
            Navigator.pushReplacementNamed(context, '/ProductCatalog');
          } else if (screen == cp.Screen.orderHistory) {
            return;
          } else if (screen == cp.Screen.clientProfile) {
            Navigator.pushReplacementNamed(context, '/ClientProfile');
          } else if (screen == cp.Screen.cart) {
            Navigator.pushReplacementNamed(context, '/ShoppingCart');
          }
        },
      ),
    );
  }
}
