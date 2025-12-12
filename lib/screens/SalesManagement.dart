import 'package:flutter/material.dart';

class Sale {
  final String id;
  final String status;
  final String date;
  final String time;
  final double total;

  Sale({
    required this.id,
    required this.status,
    required this.date,
    required this.time,
    required this.total,
  });
}

class SalesManagement extends StatelessWidget {
  const SalesManagement({super.key});

  List<Sale> get sales => [
        Sale(
            id: 'VENT001',
            status: 'Completado',
            date: '22 Nov 2025',
            time: '14:30',
            total: 145.00),
        Sale(
            id: 'VENT002',
            status: 'Completado',
            date: '22 Nov 2025',
            time: '12:15',
            total: 89.50),
        Sale(
            id: 'VENT003',
            status: 'Completado',
            date: '21 Nov 2025',
            time: '16:45',
            total: 234.80),
        Sale(
            id: 'VENT004',
            status: 'Pendiente',
            date: '21 Nov 2025',
            time: '11:20',
            total: 67.30),
      ];

  Color statusBackground(String status) {
    switch (status) {
      case 'Completado':
        return const Color(0xFF10B981).withOpacity(0.1);
      case 'Pendiente':
        return Colors.orange.shade100;
      case 'Cancelado':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color statusText(String status) {
    switch (status) {
      case 'Completado':
        return const Color(0xFF10B981);
      case 'Pendiente':
        return Colors.orange.shade700;
      case 'Cancelado':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Gestión de Ventas'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sales.length,
        itemBuilder: (context, index) {
          final sale = sales[index];

          return InkWell(
            onTap: () => _showSaleDetail(context, sale),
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
                            'Venta #${sale.id}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${sale.date} - ${sale.time}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '\$${sale.total.toStringAsFixed(2)}',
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
                              color: statusBackground(sale.status),
                              borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusText(sale.status).withOpacity(0.3),
                        width: 1,
                      ),
                            ),
                            child: Text(
                              sale.status,
                              style: TextStyle(
                                fontSize: 12,
                                color: statusText(sale.status),
                        fontWeight: FontWeight.w600,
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

  void _showSaleDetail(BuildContext context, Sale sale) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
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
                          const Text(
                            'Detalle de Venta',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'ID: ${sale.id}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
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
                      _infoDetail('ID', sale.id),
                      const SizedBox(height: 16),
                      _infoDetail('Fecha', sale.date),
                      const SizedBox(height: 16),
                      _infoDetail('Hora', sale.time),
                      const SizedBox(height: 16),
                      _infoDetail('Estado', sale.status),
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
                            '\$${sale.total.toStringAsFixed(2)}',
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

  Widget _infoDetail(String label, String value) {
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
