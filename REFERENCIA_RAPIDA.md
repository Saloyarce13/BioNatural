# ⚡ Referencia Rápida - React vs Flutter

## 🔄 Tabla de Conversión Rápida

### Componentes Básicos

| React JSX | Flutter Widget |
|-----------|----------------|
| `<div>` | `Container()` |
| `<div className="flex">` | `Row()` o `Column()` |
| `<span>`/`<p>` | `Text()` |
| `<button>` | `ElevatedButton()` / `TextButton()` |
| `<input>` | `TextField()` |
| `<img src="">` | `Image.network()` |
| `<a href="">` | `InkWell()` / `GestureDetector()` |
| `<ul>` / `<ol>` | `ListView()` |
| `<form>` | `Form()` + `TextFormField()` |

### Propiedades de Estilo

| CSS/Tailwind | Flutter |
|--------------|---------|
| `background-color: green` | `color: Colors.green` |
| `padding: 16px` | `padding: EdgeInsets.all(16)` |
| `margin: 8px` | `margin: EdgeInsets.all(8)` |
| `border-radius: 12px` | `borderRadius: BorderRadius.circular(12)` |
| `width: 100%` | `width: double.infinity` |
| `height: 50px` | `height: 50` |
| `display: flex` | `Row()` o `Column()` |
| `justify-content: center` | `mainAxisAlignment: MainAxisAlignment.center` |
| `align-items: center` | `crossAxisAlignment: CrossAxisAlignment.center` |
| `box-shadow` | `boxShadow: [BoxShadow(...)]` |

### Layout

```javascript
// React + Tailwind
<div className="flex flex-col items-center justify-between p-4">
  <h1>Título</h1>
  <p>Texto</p>
  <button>Botón</button>
</div>
```

```dart
// Flutter
Column(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text('Título'),
    Text('Texto'),
    ElevatedButton(
      onPressed: () {},
      child: Text('Botón'),
    ),
  ],
)
```

---

## 🎣 Hooks vs Flutter

### Estado

```javascript
// React
const [count, setCount] = useState(0);
setCount(count + 1);
```

```dart
// Flutter
int _count = 0;
setState(() {
  _count++;
});
```

### Effect

```javascript
// React
useEffect(() => {
  fetchData();
  return () => cleanup();
}, [dependency]);
```

```dart
// Flutter
@override
void initState() {
  super.initState();
  fetchData();
}

@override
void dispose() {
  cleanup();
  super.dispose();
}
```

### Callback

```javascript
// React
const handleClick = useCallback(() => {
  doSomething();
}, [dependency]);
```

```dart
// Flutter
void _handleClick() {
  doSomething();
}
```

---

## 🧩 Componentes Comunes

### Botón

```javascript
// React
<button 
  onClick={handleClick}
  className="bg-green-600 text-white px-4 py-2 rounded-full"
>
  Click me
</button>
```

```dart
// Flutter
ElevatedButton(
  onPressed: _handleClick,
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green[600],
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(999),
    ),
  ),
  child: Text('Click me'),
)
```

### Input de Texto

```javascript
// React
<input
  type="text"
  value={text}
  onChange={(e) => setText(e.target.value)}
  placeholder="Enter text"
/>
```

```dart
// Flutter
TextField(
  controller: _textController,
  onChanged: (value) {
    // Opcional, el controller ya se actualiza
  },
  decoration: InputDecoration(
    hintText: 'Enter text',
  ),
)
```

### Imagen

```javascript
// React
<img 
  src="https://example.com/image.jpg" 
  alt="Description"
  className="w-full h-48 object-cover"
/>
```

```dart
// Flutter
Image.network(
  'https://example.com/image.jpg',
  width: double.infinity,
  height: 192,
  fit: BoxFit.cover,
)
```

### Lista

```javascript
// React
<div>
  {items.map(item => (
    <div key={item.id}>{item.name}</div>
  ))}
</div>
```

```dart
// Flutter
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Text(items[index].name);
  },
)
```

---

## 🚀 Navegación

### Ir a otra pantalla

```javascript
// React
setScreen('product-details');
```

```dart
// Flutter
Navigator.of(context).pushNamed('/product-details');
// o
Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) => ProductDetails(),
  ),
);
```

### Volver atrás

```javascript
// React
setScreen('home');
```

```dart
// Flutter
Navigator.of(context).pop();
```

### Pasar datos

```javascript
// React
<ProductDetails product={selectedProduct} />
```

```dart
// Flutter
Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) => ProductDetails(product: selectedProduct),
  ),
);
```

---

## 💾 Almacenamiento Local

### React (localStorage)

```javascript
// Guardar
localStorage.setItem('cart', JSON.stringify(cart));

// Obtener
const cart = JSON.parse(localStorage.getItem('cart') || '[]');

// Eliminar
localStorage.removeItem('cart');
```

### Flutter (SharedPreferences)

```dart
// Guardar
final prefs = await SharedPreferences.getInstance();
await prefs.setString('cart', jsonEncode(cart));

// Obtener
final cartString = prefs.getString('cart') ?? '[]';
final cart = jsonDecode(cartString);

// Eliminar
await prefs.remove('cart');
```

---

## 📡 HTTP Requests

### React (fetch)

```javascript
const response = await fetch('https://api.example.com/products');
const data = await response.json();
```

### Flutter (http package)

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

final response = await http.get(
  Uri.parse('https://api.example.com/products'),
);
final data = jsonDecode(response.body);
```

---

## 🎨 Estilos Condicionales

### React

```javascript
<div className={`p-4 ${isActive ? 'bg-green-600' : 'bg-gray-200'}`}>
  Content
</div>
```

### Flutter

```dart
Container(
  padding: EdgeInsets.all(16),
  color: isActive ? Colors.green[600] : Colors.grey[200],
  child: Text('Content'),
)
```

---

## 🔄 Operadores Útiles

### Renderizado Condicional

```javascript
// React
{isLoading && <Spinner />}
{isLoading ? <Spinner /> : <Content />}
```

```dart
// Flutter
if (isLoading) Spinner(),
isLoading ? Spinner() : Content(),
```

### Listas

```javascript
// React
{items.map(item => <Item key={item.id} data={item} />)}
```

```dart
// Flutter
...items.map((item) => Item(data: item)),
```

---

## 📝 Formularios

### React

```javascript
const [email, setEmail] = useState('');
const [errors, setErrors] = useState({});

const validate = () => {
  if (!email.includes('@')) {
    setErrors({ email: 'Invalid email' });
    return false;
  }
  return true;
};

<input
  value={email}
  onChange={(e) => setEmail(e.target.value)}
/>
{errors.email && <span>{errors.email}</span>}
```

### Flutter

```dart
final _formKey = GlobalKey<FormState>();
final _emailController = TextEditingController();

void _validate() {
  if (_formKey.currentState!.validate()) {
    // Formulario válido
  }
}

Form(
  key: _formKey,
  child: TextFormField(
    controller: _emailController,
    validator: (value) {
      if (value == null || !value.contains('@')) {
        return 'Invalid email';
      }
      return null;
    },
  ),
)
```

---

## 🔔 Notificaciones

### React (Toast)

```javascript
import { toast } from 'sonner';
toast.success('Success!');
toast.error('Error!');
```

### Flutter (SnackBar)

```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Success!'),
    backgroundColor: Colors.green,
  ),
);
```

---

## ⏱️ Timers

### React

```javascript
useEffect(() => {
  const timer = setTimeout(() => {
    doSomething();
  }, 1000);
  
  return () => clearTimeout(timer);
}, []);
```

### Flutter

```dart
@override
void initState() {
  super.initState();
  Future.delayed(Duration(seconds: 1), () {
    doSomething();
  });
}
```

---

## 🎯 Gestos

### React

```javascript
<div 
  onClick={handleClick}
  onDoubleClick={handleDoubleClick}
  onMouseEnter={handleHover}
>
  Click me
</div>
```

### Flutter

```dart
GestureDetector(
  onTap: _handleClick,
  onDoubleTap: _handleDoubleClick,
  onLongPress: _handleLongPress,
  child: Text('Click me'),
)
```

---

## 🎨 Animaciones Básicas

### React (CSS transitions)

```javascript
<div className="transition-all duration-300 hover:scale-110">
  Animated
</div>
```

### Flutter

```dart
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  transform: Matrix4.identity()..scale(isHovered ? 1.1 : 1.0),
  child: Text('Animated'),
)
```

---

## 🔍 Debugging

### React

```javascript
console.log('Debug:', value);
console.error('Error:', error);
```

### Flutter

```dart
print('Debug: $value');
debugPrint('Error: $error');
```

---

## 📦 Imports

### React

```javascript
import React, { useState, useEffect } from 'react';
import { Button } from './components/Button';
import './styles.css';
```

### Flutter

```dart
import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
// No hay imports de CSS, los estilos son inline
```

---

## 🎯 Cheat Sheet Rápido

| Tarea | React | Flutter |
|-------|-------|---------|
| Crear componente | `function MyComponent()` | `class MyWidget extends StatelessWidget` |
| Usar estado | `useState(0)` | `StatefulWidget` + `setState()` |
| Efecto al montar | `useEffect(() => {}, [])` | `initState()` |
| Navegar | `navigate('/page')` | `Navigator.push()` |
| Mostrar lista | `map()` | `ListView.builder()` |
| Estilo | `className` | `decoration:` |
| Evento click | `onClick` | `onPressed` / `onTap` |
| Condicional | `{condition && <Widget/>}` | `if (condition) Widget()` |
| Async/await | ✅ Igual | ✅ Igual |
| JSON | `JSON.parse()` | `jsonDecode()` |

---

## 💡 Tips Importantes

1. **En Flutter TODO es un Widget**
2. **No hay CSS separado**, estilos son inline
3. **`const` es tu amigo** - úsalo para performance
4. **Hot reload** con `r` en terminal
5. **Hot restart** con `R` en terminal
6. **`flutter doctor`** para problemas de configuración
7. **`flutter clean`** cuando algo no funciona
8. **Null safety** es obligatorio en Dart

---

## 🚨 Errores Comunes

| Error | Solución |
|-------|----------|
| "setState called during build" | Mueve setState a un callback |
| "RenderBox not laid out" | Usa `Expanded` o da dimensiones fijas |
| "Vertical viewport given unbounded height" | Usa `shrinkWrap: true` o `Expanded` |
| "A build function returned null" | Widgets siempre deben retornar algo |
| "Looking up a deactivated widget's ancestor" | No uses BuildContext después de async |

---

## 📚 Aprende Más

- **Widgets**: flutter.dev/docs/development/ui/widgets
- **Cookbook**: flutter.dev/docs/cookbook
- **Samples**: flutter.github.io/samples
- **Packages**: pub.dev

---

¡Guarda este archivo como referencia rápida mientras desarrollas! 🚀
