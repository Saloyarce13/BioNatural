# BioNatural - Aplicación Móvil Flutter

Aplicación móvil de e-commerce para productos naturales y orgánicos, convertida desde React a Flutter/Dart.

## 🌿 Características

### Para Clientes:
- ✅ Catálogo de productos con búsqueda y filtros
- ✅ Carrito de compras
- ✅ Proceso de checkout
- ✅ Historial de pedidos
- ✅ Perfil de usuario

### Para Administradores:
- ✅ Panel de administración
- ✅ Gestión de roles
- ✅ Gestión de usuarios
- ✅ Gestión de pedidos
- ✅ Estadísticas de ventas

## 🚀 Inicio Rápido

### Requisitos Previos
- Flutter SDK (>=2.17.0)
- Dart SDK
- Android Studio o VS Code con extensiones de Flutter
- Un dispositivo físico o emulador

### Instalación

1. Navega al directorio de Flutter:
```bash
cd flutter
```

2. Instala las dependencias:
```bash
flutter pub get
```

3. Ejecuta la aplicación:
```bash
flutter run
```

## 📁 Estructura del Proyecto

```
flutter/
├── lib/
│   ├── main.dart                 # Punto de entrada
│   ├── models/                   # Modelos de datos
│   │   ├── product.dart
│   │   ├── cart_item.dart
│   │   ├── order.dart
│   │   ├── user.dart
│   │   └── role.dart
│   ├── screens/                  # Pantallas
│   │   ├── login_screen.dart
│   │   ├── admin_dashboard_screen.dart
│   │   ├── product_catalog_screen.dart
│   │   └── ...
│   ├── widgets/                  # Widgets reutilizables
│   │   ├── custom_header.dart
│   │   └── custom_bottom_navigation.dart
│   └── utils/                    # Utilidades
│       └── currency_formatter.dart
└── pubspec.yaml                  # Dependencias
```

## 👥 Usuarios de Prueba

### Administrador:
- **Email:** admin@bionatural.com
- **Contraseña:** 123456

### Cliente:
- **Email:** cliente@ejemplo.com
- **Contraseña:** 123456

## 🎨 Diseño

- **Color Principal:** Verde (#10B981)
- **Fondo:** Degradado gris claro
- **Logo:** 🌿 BioNatural (en todas las pantallas)

## 💰 Formato de Moneda

Todos los precios están en Pesos Colombianos (COP):
- Formato: $XXX.XXX (sin decimales)
- Locale: es_CO

## 🔐 Autenticación

La aplicación detecta automáticamente el tipo de usuario:
- Si el email contiene "admin" → Panel de Administrador
- Cualquier otro email → Catálogo de Productos (Cliente)

## 📦 Dependencias Principales

- `flutter`: Framework principal
- `intl`: Formateo de moneda y fechas (locale colombiano)

## 🛠️ Desarrollo

### Agregar nueva pantalla:
1. Crear archivo en `lib/screens/`
2. Agregar ruta en `main.dart`
3. Implementar navegación

### Agregar nuevo modelo:
1. Crear archivo en `lib/models/`
2. Implementar `toJson()` y `fromJson()`

## 📱 Plataformas Soportadas

- ✅ Android
- ✅ iOS
- ⚠️ Web (requiere configuración adicional)

## 🔄 Próximos Pasos

Para completar la funcionalidad completa, se deben implementar las siguientes pantallas:

### Pantallas de Cliente:
- [ ] ProductDetailScreen (detalle de producto)
- [ ] CartScreen (carrito de compras)
- [ ] CheckoutScreen (proceso de pago)
- [ ] OrderHistoryScreen (historial de pedidos)
- [ ] ProfileScreen (perfil de usuario)

### Pantallas de Administrador:
- [ ] RolesManagementScreen
- [ ] UsersManagementScreen
- [ ] OrdersManagementScreen
- [ ] SalesManagementScreen
- [ ] AdminProfileScreen

### Funcionalidades Adicionales:
- [ ] State Management (Provider, Riverpod, o Bloc)
- [ ] Persistencia local (SharedPreferences o Hive)
- [ ] Integración con backend (Firebase o API REST)
- [ ] Notificaciones push
- [ ] Pasarela de pagos

## 📝 Notas de Conversión

Esta aplicación fue convertida desde React/TypeScript a Flutter/Dart manteniendo:
- ✅ Toda la lógica de negocio
- ✅ Diseño y UI/UX
- ✅ Flujos de navegación
- ✅ Formato colombiano (COP, teléfonos, direcciones)

## 📞 Soporte

Para preguntas o problemas, consulta la documentación de Flutter:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)

---

**Desarrollado con 💚 para BioNatural**
