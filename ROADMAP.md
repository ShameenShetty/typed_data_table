# TypedDataTable — Planned Features & Technical Roadmap

This document outlines the planned feature set, architectural refactors, and enterprise capabilities scheduled for future releases of the `TypedDataTable` package for Flutter.

---

## 1. Core Architecture & Type Safety

### 1.1 Strict Type-Safe Models & Accessors
* **Status:** Implemented (v0.1.0-alpha)
* **Scope:** Direct domain model binding via generics (`TypedDataTable<T>`) combined with functional accessors (`accessor: (item) => item.property`) to ensure compile-time safety and eliminate runtime schema mismatch risks.

### 1.2 Stable Primary Key Extraction (`getRowId`)
* **Status:** Planned
* **Scope:** Introduce an optional primary key extractor (`getRowId: (T item) => String`) to guarantee state reliability for row selection, active editing states, and efficient rendering during dataset updates or sorts.

---

## 2. Dynamic Cell Rendering & Action Systems

### 2.1 Rich Widget Cell Injection
* **Status:** Planned / Expanding
* **Scope:** Allow accessors to return complex custom widgets (`Widget Function(T item)`), enabling seamless embedding of status chips, badge containers, and interactive elements directly inside grid cells without breaking type safety.

### 2.2 Declarative Row Actions Engine
* **Status:** Planned
* **Scope:** Implement a reusable `TableAction<T>` configuration array to handle standard row operations (view, edit, delete) with built-in custom iconography, tooltips, click handlers, and conditional row-level visibility rules (`visibleWhen`).

---

## 3. Data Querying & In-Table Filtering

### 3.1 Integrated Header Filter Row
* **Status:** Planned
* **Scope:** An injectable filter row positioned directly beneath table headers containing compact inputs per column, supporting both client-side auto-filtering and server-side query state emission via callbacks.

### 3.2 Column-Level Sorting
* **Status:** Planned
* **Scope:** Opt-in sortable column headers with visual sort indicators, built-in client-side comparators for primitive values, and custom sort handlers for complex objects.

---

## 4. Theming, Styling & Ergonomics

### 4.1 Native Theme Alignment & Overrides
* **Status:** Planned / In Progress
* **Scope:** Deep integration with Flutter's `Theme.of(context)` for automatic styling, paired with a dedicated `TypedDataTableTheme` class to safely customize header background colors, alternate row tones, border colors, and padding tokens.

### 4.2 Row Selection & Interaction States
* **Status:** Planned
* **Scope:** Single and multi-row selection hooks (`onRowSelected`, `selectedRowIds`) with integrated checkbox columns and visual highlight styling for enterprise data workflows.