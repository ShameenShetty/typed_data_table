# TypedDataTable

`TypedDataTable` is a lightweight, high-performance, and strictly type-safe data table package for Flutter. Built from the ground up to eliminate the boilerplate and runtime risks of native `DataTable` or loose `Map` structures, it leverages Dart generics (`TypedDataTable<T>`) to bind directly to your domain models with zero heavy external dependencies.

> **v1 Note:** This package is currently released in its **v1.0 (bare-bones)** form. It provides the core high-performance virtualized table engine and type-safe accessors, with a robust feature roadmap planned for subsequent releases.

---

## Current Features (Bare-Bones Release)

* **Strict Type Safety:** Generic architecture (`TypedDataTable<T>`) catches property mismatches or renames at compile time.
* **Function-Based Accessors:** Clean separation of data extraction and formatting using closures (e.g., `accessor: (p) => formatCurrency(p.price)`).
* **Flexible Cell Rendering:** Supports both clean string outputs and rich custom widget builders (`Widget Function(T item)`).
* **Virtualized Rendering Core:** Powered by `ListView.builder` for constant memory usage and smooth scrolling across large datasets.
* **Zero Bloat:** Lightweight footprint with minimal core dependencies.

---

## Quick Start Example

```dart
import 'package:flutter/material.dart';
import 'package:typed_data_table/typed_data_table.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final String status;

  Product({required this.id, required this.name, required this.price, required this.status});
}

class ProductTableExample extends StatelessWidget {
  final List<Product> products = [
    Product(id: 1, name: 'MacBook Air M1', price: 999.00, status: 'In Stock'),
    Product(id: 2, name: 'Flutter Development Guide', price: 29.99, status: 'Pre-order'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Directory')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: TypedDataTable<Product>(
          data: products,
          columns: [
            ColumnConfig(
              label: 'Product Name',
              accessor: (product) => product.name,
            ),
            ColumnConfig(
              label: 'Price',
              accessor: (product) => '\$${product.price.toStringAsFixed(2)}',
            ),
            ColumnConfig(
              label: 'Status',
              accessor: (product) => Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: product.status == 'In Stock' ? Colors.green.shade100 : Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  product.status,
                  style: TextStyle(
                    color: product.status == 'In Stock' ? Colors.green.shade800 : Colors.orange.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## API Reference

| Parameter | Type | Description |
| :--- | :--- | :--- |
| `data` | `List<T>` | The strongly typed source dataset. |
| `columns` | `List<ColumnConfig<T>>` | Configuration list defining headers and data accessors. |

### `ColumnConfig<T>`
* `label`: `String` — The header title displayed at the top of the column.
* `accessor`: `dynamic Function(T item)` — A closure extracting or rendering cell data from the model instance `T`.

---

## Roadmap & Planned Features

### 🚀 Upcoming Releases
* **Row Selection State:** Single and multi-select hooks with callback support (`onRowSelected`).
* **Column-Level Sorting:** Built-in sorting comparators and tap-to-sort header indicators.
* **Sticky Headers:** Pinned header support for continuous column visibility during long scrolls.
* **Custom Width & Flex Constraints:** Detailed column sizing configurations (`flex`, `width`).
* **Filter Row Integration:** Search and filter bars embedded directly under table headers.