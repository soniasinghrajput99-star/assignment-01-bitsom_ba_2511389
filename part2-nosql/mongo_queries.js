// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  {
    product_id: "E101",
    name: "Smartphone X",
    category: "Electronics",
    price: 45000,
    specs: { warranty_years: 2, voltage: "220V" }
  },
  {
    product_id: "C101",
    name: "Men Jacket",
    category: "Clothing",
    price: 3000,
    sizes: ["M", "L", "XL"]
  },
  {
    product_id: "G101",
    name: "Milk",
    category: "Groceries",
    price: 60,
    expiry_date: ISODate("2024-12-31")
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: ISODate("2025-01-01") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { product_id: "E101" },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex() — create an index on category field
db.products.createIndex({ category: 1 });

// Explanation:
// Index on category makes queries faster when searching products by category,
// especially when the dataset is large.