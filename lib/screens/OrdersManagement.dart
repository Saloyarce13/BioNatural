import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum Screen { adminDashboard }

class OrdersManagementScreen extends StatefulWidget {
  final void Function(Screen screen) onNavigate;
  const OrdersManagementScreen({super.key, required this.onNavigate});

  @override
  State<OrdersManagementScreen> createState() =>
      _OrdersManagementScreenState();
}

/* =======================
   MODELOS
======================= */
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
  final String status;
  final String date;
  final String time;
  final int total;
  final String customerName;
  final String customerEmail;
  final String shippingAddress;
  final String paymentMethod;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.status,
    required this.date,
    required this.time,
    required this.total,
    required this.customerName,
    required this.customerEmail,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.items,
  });
}

/* =======================
   SCREEN
======================= */
class _OrdersManagementScreenState extends State<OrdersManagementScreen> {
  Order? selectedOrder;

  final orders = <Order>[
    Order(
      id: 'PED001',
      status: 'Pendiente',
      date: '15 Nov 2025',
      time: '10:30',
      total: 1142000,
      customerName: 'Juan Pérez',
      customerEmail: 'juan.perez@mail.com',
      shippingAddress: 'Calle 72 #10-34, Bogotá, Colombia',
      paymentMethod: 'Tarjeta de Crédito',
      items: [
        OrderItem(
            productName: 'Aceite de Coco Orgánico',
            quantity: 2,
            price: 502000),
        OrderItem(
            productName: 'Miel Natural Premium',
            quantity: 1,
            price: 340000),
      ],
    ),
    Order(
      id: 'PED002',
      status: 'Completado',
      date: '14 Nov 2025',
      time: '16:45',
      total: 1649200,
      customerName: 'María García',
      customerEmail: 'maria.garcia@mail.com',
      shippingAddress: 'Carrera 15 #85-23, Medellín',
      paymentMethod: 'PSE',
      items: [
        OrderItem(
            productName: 'Quinoa Roja Orgánica',
            quantity: 5,
            price: 720000),
      ],
    ),
    Order(
      id: 'PED003',
      status: 'Cancelado',
      date: '12 Nov 2025',
      time: '09:15',
      total: 380800,
      customerName: 'Ana Martínez',
      customerEmail: 'ana.martinez@mail.com',
      shippingAddress: 'Sevilla, España',
      paymentMethod: 'Tarjeta Débito',
      items: [
        OrderItem(
            productName: 'Proteína de Guisante',
            quantity: 1,
            price: 380800),
      ],
    ),
  ];

  String money(int value) {
    return NumberFormat.currency(
            locale: 'es_CO', symbol: r'$', decimalDigits: 0)
        .format(value);
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Pendiente':
        return Colors.orange;
      case 'Completado':
        return const Color(0xFF10B981);
      case 'Cancelado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void openDetail(Order order) {
    setState(() => selectedOrder = order);
    showDialog(
      context: context,
      builder: (_) => _OrderDetailDialog(
        order: order,
        money: money,
        statusColor: statusColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Gestión de Pedidos'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => widget.onNavigate(Screen.adminDashboard),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (_, i) {
          final o = orders[i];
          return InkWell(
            onTap: () => openDetail(o),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.shade200,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pedido #${o.id}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${o.date} - ${o.time}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          money(o.total),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor(o.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor(o.status).withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      o.status,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: statusColor(o.status),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/* =======================
   DIALOGO DETALLE
======================= */
class _OrderDetailDialog extends StatelessWidget {
  final Order order;
  final String Function(int) money;
  final Color Function(String) statusColor;

  const _OrderDetailDialog({
    required this.order,
    required this.money,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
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
                    _info('Cliente', order.customerName),
                    const SizedBox(height: 12),
                    _info('Email', order.customerEmail),
                    const SizedBox(height: 12),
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
                      (it) => Container(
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
                                    it.productName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Cantidad: ${it.quantity}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              money(it.price),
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
                          money(order.total),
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
}
