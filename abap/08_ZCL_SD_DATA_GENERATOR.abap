CLASS zcl_sd_data_generator DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_sd_data_generator IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_customer TYPE STANDARD TABLE OF zsd_customer WITH EMPTY KEY.
    lt_customer = VALUE #(
      ( customer_id = 'C1001'
        customer_name = 'ABC Technologies'
        city = 'Chennai'
        country = 'IN'
        email = '' )
      ( customer_id = 'C1002'
        customer_name = 'Global Electronics'
        city = 'Bengaluru'
        country = 'IN'
        email = '' )
      ( customer_id = 'C1003'
        customer_name = 'Star Computers'
        city = 'Coimbatore'
        country = 'IN'
        email = '' )
    ).
    MODIFY zsd_customer FROM TABLE @lt_customer.

    DATA lt_material TYPE STANDARD TABLE OF zsd_material WITH EMPTY KEY.
    lt_material = VALUE #(
      ( material_id = 'M1001'
        material_name = 'Laptop'
        category = 'Electronics'
        base_unit = 'EA' )
      ( material_id = 'M1002'
        material_name = 'Smartphone'
        category = 'Electronics'
        base_unit = 'EA' )
      ( material_id = 'M1003'
        material_name = 'Keyboard'
        category = 'Accessories'
        base_unit = 'EA' )
    ).
    MODIFY zsd_material FROM TABLE @lt_material.

    DATA lt_salesorg TYPE STANDARD TABLE OF zsd_salesorg WITH EMPTY KEY.
    lt_salesorg = VALUE #(
      ( sales_org = '1000'
        sales_org_name = 'Chennai Sales'
        region = 'South' )
      ( sales_org = '2000'
        sales_org_name = 'Bengaluru Sales'
        region = 'South' )
    ).
    MODIFY zsd_salesorg FROM TABLE @lt_salesorg.

    DATA lt_so_header TYPE STANDARD TABLE OF zsd_so_header WITH EMPTY KEY.
    lt_so_header = VALUE #(
      ( sales_order = 'SO1001'
        customer_id = 'C1001'
        sales_org = '1000'
        order_date = '20260110'
        currency = 'INR'
        created_by = 'DEMO' )
      ( sales_order = 'SO1002'
        customer_id = 'C1002'
        sales_org = '2000'
        order_date = '20260215'
        currency = 'INR'
        created_by = 'DEMO' )
      ( sales_order = 'SO1003'
        customer_id = 'C1003'
        sales_org = '1000'
        order_date = '20260320'
        currency = 'INR'
        created_by = 'DEMO' )
    ).
    MODIFY zsd_so_header FROM TABLE @lt_so_header.

    DATA lt_so_item TYPE STANDARD TABLE OF zsd_so_item WITH EMPTY KEY.
    lt_so_item = VALUE #(
      ( sales_order = 'SO1001'
        item_no = '000010'
        material_id = 'M1001'
        quantity = '10'
        unit = 'EA'
        unit_price = '50000'
        net_amount = '500000'
        currency = 'INR' )
      ( sales_order = 'SO1002'
        item_no = '000010'
        material_id = 'M1002'
        quantity = '5'
        unit = 'EA'
        unit_price = '20000'
        net_amount = '100000'
        currency = 'INR' )
      ( sales_order = 'SO1003'
        item_no = '000010'
        material_id = 'M1003'
        quantity = '20'
        unit = 'EA'
        unit_price = '1000'
        net_amount = '20000'
        currency = 'INR' )
    ).
    MODIFY zsd_so_item FROM TABLE @lt_so_item.

    DATA lt_bill_header TYPE STANDARD TABLE OF zsd_bill_header WITH EMPTY KEY.
    lt_bill_header = VALUE #(
      ( billing_doc = 'B1001'
        billing_date = '20260115'
        currency = 'INR'
        is_cancelled = '' )
      ( billing_doc = 'B1002'
        billing_date = '20260220'
        currency = 'INR'
        is_cancelled = '' )
      ( billing_doc = 'B1003'
        billing_date = '20260325'
        currency = 'INR'
        is_cancelled = 'X' )
    ).
    MODIFY zsd_bill_header FROM TABLE @lt_bill_header.

    DATA lt_bill_item TYPE STANDARD TABLE OF zsd_bill_item WITH EMPTY KEY.
    lt_bill_item = VALUE #(
      ( billing_doc = 'B1001'
        billing_item = '000010'
        sales_order = 'SO1001'
        sales_item = '000010'
        billed_qty = '6'
        unit = 'EA'
        billed_amount = '300000'
        currency = 'INR' )
      ( billing_doc = 'B1002'
        billing_item = '000010'
        sales_order = 'SO1002'
        sales_item = '000010'
        billed_qty = '5'
        unit = 'EA'
        billed_amount = '100000'
        currency = 'INR' )
      ( billing_doc = 'B1003'
        billing_item = '000010'
        sales_order = 'SO1003'
        sales_item = '000010'
        billed_qty = '20'
        unit = 'EA'
        billed_amount = '20000'
        currency = 'INR' )
    ).
    MODIFY zsd_bill_item FROM TABLE @lt_bill_item.

    COMMIT WORK.
    out->write( 'Demo records saved' ).
  ENDMETHOD.
ENDCLASS.
