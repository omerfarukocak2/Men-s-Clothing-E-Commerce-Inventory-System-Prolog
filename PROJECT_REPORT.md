# Men’s Clothing E-Commerce Inventory Knowledge Base System

**Course term project (SWI-Prolog)**  
**Artifact:** `inventory.pl`

---

## 1. Problem definition

Small and medium e-commerce shops need a consistent way to record what they sell, which variants exist (sizes and colors), how many units are on hand, and what each item costs. Spreadsheets work for a while, but they are weak at flexible questions such as “which hoodies do we have in medium?” or “what is still in stock under 50 currency units?”.

This project models a **men’s clothing inventory** as a **logic knowledge base** in **SWI-Prolog**. Products are stored as structured facts. **Rules** encode common inventory questions so the same database can answer many queries without changing the underlying data for each new question.

---

## 2. Product fact fields

Each product is represented by a single `product/7` fact with these fields, in order:

| Position | Field            | Role |
|----------|------------------|------|
| 1        | Product ID       | Stable identifier (e.g. `p001`) for lookups |
| 2        | Category         | Garment or footwear class (t-shirt, shirt, jogger, etc.) |
| 3        | Product name     | Human-readable label |
| 4        | Available sizes  | List of sizes (clothing letters or numeric waist/shoe sizes) |
| 5        | Available colors | List of color atoms offered for that SKU line |
| 6        | Stock quantity   | Non-negative integer; zero means out of stock |
| 7        | Price            | Decimal price in a single assumed currency |

Shoes use numeric shoe sizes; jeans use numeric waist sizes; tops and outerwear use letter sizes, reflecting typical retail practice.

---

## 3. Knowledge base sample view

The file defines multiple sample products across **nine** categories: t-shirts, shirts, joggers, trousers, hoodies, sweatshirts, jackets, jeans, and shoes. One product (`p019`) is deliberately **out of stock** to demonstrate stock-related rules.

Conceptually, one row looks like this:

- **ID:** p009  
- **Category:** hoodie  
- **Name:** Pullover Fleece Hoodie  
- **Sizes:** XS … XXL  
- **Colors:** black, grey, burgundy, navy  
- **Stock:** 110  
- **Price:** 54.99  

The actual Prolog source is the authoritative listing; consult `inventory.pl` in SWI-Prolog to browse or extend it.

---

## 4. Rules and their purposes

| Rule / predicate | Purpose |
|------------------|---------|
| `product_sizes/2` | **Required:** returns the size list for a product ID |
| `product_colors/2` | **Required:** returns the color list for a product ID |
| `products_by_category/2` | Lists product IDs in a given category |
| `products_by_size/2` | Lists product IDs that offer a given size |
| `products_by_color/2` | Lists product IDs that offer a given color |
| `in_stock/1` | Succeeds if stock for that product ID is greater than zero |
| `products_under_price/2` | Lists product IDs with price strictly below a threshold |
| `available_products/1` | Lists product IDs that are in stock (reuses `in_stock/1`) |
| `product_row/7` | Optional convenience rule to fetch a full product tuple |

The core inventory data lives in `product/7` facts; rules only **derive** answers from those facts.

---

## 5. Usage examples

1. **Start SWI-Prolog** and consult the file (from the project directory):

   ```text
   ?- [inventory].
   ```

2. **Sizes and colors** for a product:

   ```text
   ?- product_sizes(p001, S).
   ?- product_colors(p001, C).
   ```

3. **Category, size, color filters:**

   ```text
   ?- products_by_category(hoodie, Id).
   ?- products_by_size(m, Id).
   ?- products_by_color(navy, Id).
   ```

4. **Stock and price:**

   ```text
   ?- in_stock(p019).
   ?- products_under_price(50.0, Id).
   ?- available_products(Id).
   ```

5. **Collect all matches** (e.g. for a report):

   ```text
   ?- findall(Id, products_by_category(jeans, Id), L).
   ```

Inline comments at the bottom of `inventory.pl` contain additional example goals and illustrative expected bindings.

---

## 6. Conclusion

The project shows how a **declarative** Prolog knowledge base can represent **structured catalog data** (sizes, colors, stock, price) and support **reusable queries** through a small set of rules. Extending the shop means adding or editing `product/7` facts; new question patterns can often be added as short rules without redesigning the whole system.

---

## 7. AI usage note

Parts of this submission (report wording structure, example query comments, and sample product variety) were drafted or refined with **AI assistance** as a writing and scaffolding aid. The **Prolog design**, **predicate names**, **fact layout**, and **rule logic** were reviewed to match the assignment requirements and SWI-Prolog conventions. The author remains responsible for correctness, testing in SWI-Prolog, and any course-specific citation rules the instructor requires.
