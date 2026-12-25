const demo = {
  "customer": [
    {
      "customer_id": "C1001",
      "customer_name": "ABC Technologies",
      "city": "Chennai",
      "country": "IN",
      "email": ""
    },
    {
      "customer_id": "C1002",
      "customer_name": "Global Electronics",
      "city": "Bengaluru",
      "country": "IN",
      "email": ""
    },
    {
      "customer_id": "C1003",
      "customer_name": "Star Computers",
      "city": "Coimbatore",
      "country": "IN",
      "email": ""
    }
  ],
  "material": [
    {
      "material_id": "M1001",
      "material_name": "Laptop",
      "category": "Electronics",
      "base_unit": "EA"
    },
    {
      "material_id": "M1002",
      "material_name": "Smartphone",
      "category": "Electronics",
      "base_unit": "EA"
    },
    {
      "material_id": "M1003",
      "material_name": "Keyboard",
      "category": "Accessories",
      "base_unit": "EA"
    }
  ],
  "salesorg": [
    {
      "sales_org": "1000",
      "sales_org_name": "Chennai Sales",
      "region": "South"
    },
    {
      "sales_org": "2000",
      "sales_org_name": "Bengaluru Sales",
      "region": "South"
    }
  ],
  "so_header": [
    {
      "sales_order": "SO1001",
      "customer_id": "C1001",
      "sales_org": "1000",
      "order_date": "20260110",
      "currency": "INR",
      "created_by": "DEMO"
    },
    {
      "sales_order": "SO1002",
      "customer_id": "C1002",
      "sales_org": "2000",
      "order_date": "20260215",
      "currency": "INR",
      "created_by": "DEMO"
    },
    {
      "sales_order": "SO1003",
      "customer_id": "C1003",
      "sales_org": "1000",
      "order_date": "20260320",
      "currency": "INR",
      "created_by": "DEMO"
    }
  ],
  "so_item": [
    {
      "sales_order": "SO1001",
      "item_no": "000010",
      "material_id": "M1001",
      "quantity": 10,
      "unit": "EA",
      "unit_price": 50000,
      "net_amount": 500000,
      "currency": "INR"
    },
    {
      "sales_order": "SO1002",
      "item_no": "000010",
      "material_id": "M1002",
      "quantity": 5,
      "unit": "EA",
      "unit_price": 20000,
      "net_amount": 100000,
      "currency": "INR"
    },
    {
      "sales_order": "SO1003",
      "item_no": "000010",
      "material_id": "M1003",
      "quantity": 20,
      "unit": "EA",
      "unit_price": 1000,
      "net_amount": 20000,
      "currency": "INR"
    }
  ],
  "bill_header": [
    {
      "billing_doc": "B1001",
      "billing_date": "20260115",
      "currency": "INR",
      "is_cancelled": ""
    },
    {
      "billing_doc": "B1002",
      "billing_date": "20260220",
      "currency": "INR",
      "is_cancelled": ""
    },
    {
      "billing_doc": "B1003",
      "billing_date": "20260325",
      "currency": "INR",
      "is_cancelled": "X"
    }
  ],
  "bill_item": [
    {
      "billing_doc": "B1001",
      "billing_item": "000010",
      "sales_order": "SO1001",
      "sales_item": "000010",
      "billed_qty": 6,
      "unit": "EA",
      "billed_amount": 300000,
      "currency": "INR"
    },
    {
      "billing_doc": "B1002",
      "billing_item": "000010",
      "sales_order": "SO1002",
      "sales_item": "000010",
      "billed_qty": 5,
      "unit": "EA",
      "billed_amount": 100000,
      "currency": "INR"
    },
    {
      "billing_doc": "B1003",
      "billing_item": "000010",
      "sales_order": "SO1003",
      "sales_item": "000010",
      "billed_qty": 20,
      "unit": "EA",
      "billed_amount": 20000,
      "currency": "INR"
    }
  ]
};
