<div align="center">

# Men’s Clothing E-Commerce Inventory Knowledge Base System

**University term project · SWI-Prolog · Logic programming · Knowledge-based inventory queries**

[![SWI-Prolog](https://img.shields.io/badge/SWI--Prolog-8%2B-E34F26?style=flat&logo=prolog&logoColor=white)](https://www.swi-prolog.org/)
[![Project type](https://img.shields.io/badge/Project-University%20term-blue.svg)]()

</div>

---

## 📌 Project title

**Men’s Clothing E-Commerce Inventory Knowledge Base System**

A declarative inventory layer for a men’s clothing online store: products, variants (sizes and colors), stock levels, and prices are modeled as **Prolog facts**; common merchandising questions are answered through **rules** and interactive queries.

---

## 📖 Project description

This project implements a **logic programming** solution to e-commerce **stock management** for men’s apparel and footwear. Instead of hard-coding reports in a spreadsheet or imperative script, the catalog is stored as a **knowledge base** of `product/7` facts. **Rules** encapsulate recurring questions—such as which items offer a given size, which are still sellable, or which fall under a price ceiling—so new questions can often be added without restructuring the underlying data.

The implementation targets **SWI-Prolog**, a widely used, ISO-oriented Prolog system suitable for teaching and small production prototypes.

**Technologies**

| Area | Technology |
|------|----------------|
| Language & runtime | [SWI-Prolog](https://www.swi-prolog.org/) |
| Paradigm | Logic programming, relational rules over facts |
| Data model | Knowledge base (`product/7` + derived predicates) |

---

## ✨ Features

| Feature | What it does |
|---------|----------------|
| **Structured catalog** | Each SKU line is one fact with ID, category, name, sizes, colors, stock, and price. |
| **Variant discovery** | Retrieve all sizes or all colors offered for a product **by product ID**—useful for PDP (product detail) logic or warehouse picking lists. |
| **Merchandising filters** | Query by **category**, **size**, or **color** to support storefront filters or internal “what do we have in M / navy?” checks. |
| **Stock awareness** | **`in_stock/1`** treats zero quantity as unavailable; **`available_products/1`** lists all IDs that can still be sold. |
| **Price bands** | **`products_under_price/2`** supports promotions and budget caps (strictly below a threshold). |
| **Reporting helper** | **`product_row/7`** exposes a full tuple for a single ID—handy for dumps, CLI tables, or integration stubs. |

Together, these features demonstrate how **declarative** rules stay close to business questions while the fact database remains easy to extend.

---

## 🏷️ Product categories

Categories are represented as **atoms** in the second argument of `product/7`. The knowledge base includes nine merchandising classes:

| Atom (Prolog) | Typical retail meaning |
|----------------|-------------------------|
| `t_shirt` | T-shirts |
| `shirt` | Shirts (e.g. Oxford, dress) |
| `jogger` | Joggers |
| `trouser` | Trousers / dress pants |
| `hoodie` | Hoodies |
| `sweatshirt` | Sweatshirts |
| `jacket` | Jackets / outer layers |
| `jeans` | Jeans (waist sizes as numbers) |
| `shoe` | Shoes (EU-style numeric sizes in the sample data) |

Letter sizes (`xs` … `xxl`) appear on tops and bottoms where appropriate; **jeans** and **shoes** use **numeric** size lists to mirror real catalog practice.

---

## 🧱 Knowledge base structure

### Predicate: `product/7`

```prolog
product(ProductId, Category, ProductName, AvailableSizes, AvailableColors,
        StockQuantity, Price).
```

| Argument | Type (conceptual) | Role |
|----------|-------------------|------|
| `ProductId` | atom (e.g. `p001`) | Stable primary key for lookups |
| `Category` | atom | Merchandising class (see table above) |
| `ProductName` | atom (quoted if spaces) | Display name |
| `AvailableSizes` | list | Sizes offered for that product line |
| `AvailableColors` | list | Color options for that line |
| `StockQuantity` | integer | Units on hand; `0` means out of stock |
| `Price` | number | Unit price (single implied currency) |

The file declares `:- discontiguous product/7.` so future edits may interleave clauses safely under SWI-Prolog’s discontiguity rules.

### Derived rules (high level)

- **Required by assignment:** `product_sizes/2`, `product_colors/2`
- **Extensions:** `products_by_category/2`, `products_by_size/2`, `products_by_color/2`, `in_stock/1`, `products_under_price/2`, `available_products/1`, `product_row/7`

All rules are defined in [`inventory.pl`](inventory.pl).

---

## 📦 Example product fact

The following is a **real excerpt** from the knowledge base (classic tee with multiple sizes and colors):

```prolog
product(p001, t_shirt, 'Classic Crew Neck Tee',
        [xs, s, m, l, xl, xxl], [black, white, navy, grey], 120, 19.99).
```

An **out-of-stock** example (`p019`) is included on purpose so queries like `in_stock/1` and `available_products/1` can be demonstrated with both `true` and `false` outcomes.

---

## 💻 Installation and usage

### Prerequisites

- **[SWI-Prolog](https://www.swi-prolog.org/download/stable)** 8.x or newer installed and available on your `PATH` (Windows: installer can add `swipl` to PATH).

Verify from a terminal:

```bash
swipl --version
```

### Getting the project

Clone or copy this repository/folder so that `inventory.pl` sits in your working directory (or note its full path for consulting).

---

## 🚀 How to run (SWI-Prolog)

### Interactive session (recommended for coursework demos)

1. Open a terminal in the project directory (the folder that contains `inventory.pl`).
2. Start SWI-Prolog:

   ```bash
   swipl
   ```

3. At the `?-` prompt, **consult** the knowledge base:

   ```prolog
   ?- [inventory].
   ```

   You should see `true.` if the file loaded without errors.

4. Run queries (examples below). Press `;` for the next solution, or `.` to stop.

### One-shot check from the shell (optional)

From the project directory (paths may need quoting on Windows if spaces appear in folder names):

```bash
swipl -q -g "[inventory], product_sizes(p001,S), writeln(S), halt."
```

---

## 🎬 Demo

**Goal:** In a few seconds, prove the KB loads and answers a realistic merchandising question.

```text
SWI-Prolog ...
?- [inventory].
true.

?- product_sizes(p001, Sizes), product_colors(p001, Colors).
Sizes = [xs, s, m, l, xl, xxl],
Colors = [black, white, navy, grey].

?- products_by_category(hoodie, Id).
Id = p009 ;
Id = p010.

?- in_stock(p019).
false.

?- findall(Id, products_under_price(50.0, Id), CheapIds).
CheapIds = [p001, p002, p005, p006, p011, p012, p019].
```

*(Exact list order for `findall/3` may vary; membership is what matters for grading and demos.)*

---

## 🔍 Example queries with explanations

Below, **`Id`** or **`ProductId`** refers to atoms like `p001` … `p019` defined in [`inventory.pl`](inventory.pl).

### Sizes and colors (core requirements)

```prolog
?- product_sizes(p003, S).
% S = sizes offered for the Oxford shirt line.

?- product_colors(p009, C).
% C = color atoms for the pullover hoodie.
```

### Filter by category, size, or color

```prolog
?- products_by_category(jeans, Id).
% Each Id is a product whose category is jeans.

?- products_by_size(m, Id).
% Id unifies for every product whose size list contains m.

?- products_by_color(navy, Id).
% Id unifies for every product offering navy.
```

### Stock and availability

```prolog
?- in_stock(p001).
% true if stock > 0.

?- available_products(Id).
% Enumerates all in-stock product IDs (excludes zero-stock lines).
```

### Price ceiling

```prolog
?- products_under_price(50.0, Id).
% Strictly below 50.0 (floating-point literal matches prices in facts).
```

### Full row (reporting)

```prolog
?- product_row(p015, Cat, Name, Sz, Col, Stock, Price).
% Binds all seven fields for one product—useful for tabular output.
```

### Aggregates (SWI-Prolog builtins)

```prolog
?- findall(Id, products_by_category(hoodie, Id), List).
% List = all hoodie product IDs in one list.
```

---

## 📁 Project structure

```text
Mens Clothing/
├── inventory.pl          # Knowledge base (facts) + rules (queries)
├── PROJECT_REPORT.md     # Written project report (course submission)
└── README.md             # This file — GitHub-oriented documentation
```

If you publish the repo publicly, consider adding a `LICENSE` file so others know how they may reuse your work.

---

## 🎓 Educational purpose

This repository is designed as a **university term project** artifact. It illustrates:

- How **facts** represent relational inventory data.
- How **rules** generalize questions without duplicating rows.
- How **unification** and **backtracking** enumerate multiple answers (e.g. all products in a category).
- How a small logic program can stand in for a slice of an e-commerce **catalog + query** layer.

It is **not** a full web stack: there is no HTTP server or database engine—only the **logic programming** core, which keeps the scope appropriate for coursework while remaining extensible.

---

## 🤖 AI usage note

Parts of this **README** (structure, wording, and GitHub-style presentation) may have been drafted or refined with **AI assistance**. The **Prolog source** in `inventory.pl` remains the authoritative implementation; any AI-generated documentation should be verified against that file and your course’s **academic integrity** and **citation** policies.

---

## 🔮 Future improvements

- **Persistency:** Load facts from CSV/SQLite and assert them at startup, or use SWI’s persistent libraries for larger catalogs.
- **Orders & reservations:** Rules for `can_fulfill(OrderLine)` and decrementing stock in transactions (with careful side-effect design).
- **Multi-currency / tax:** Separate price fields or conversion rules.
- **REST or CLI wrapper:** Small Python or Node service that calls SWI-Prolog for demos.
- **Tests:** PlUnit tests for each predicate with fixed expected solutions.

---

## ✅ Conclusion

The **Men’s Clothing E-Commerce Inventory Knowledge Base System** shows that a compact **Prolog** program can model a realistic apparel catalog and answer **inventory and merchandising queries** through clear, reusable rules. The project is intentionally small and readable so it works well as a **teaching** and **portfolio** piece; extending it follows the natural path: add `product/7` facts, then add or compose rules for new business questions.

---

<div align="center">

**Built with SWI-Prolog · Logic programming · Knowledge-based design**

</div>
