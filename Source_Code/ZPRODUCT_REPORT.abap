REPORT zproduct_report.

TYPES: BEGIN OF ty_product,
         id    TYPE i,
         name  TYPE string,
         cat   TYPE string,
         price TYPE p DECIMALS 2,
         qty   TYPE i,
       END OF ty_product.

DATA: lt_product TYPE TABLE OF ty_product,
      ls_product TYPE ty_product.

* Sample Data
START-OF-SELECTION.

ls_product-id = 101.
ls_product-name = 'Laptop'.
ls_product-cat = 'Electronics'.
ls_product-price = 55000.
ls_product-qty = 10.
APPEND ls_product TO lt_product.

ls_product-id = 102.
ls_product-name = 'Mouse'.
ls_product-cat = 'Electronics'.
ls_product-price = 500.
ls_product-qty = 50.
APPEND ls_product TO lt_product.

WRITE: / 'PRODUCT REPORT'.
ULINE.

LOOP AT lt_product INTO ls_product.
  WRITE: / ls_product-id,
           ls_product-name,
           ls_product-cat,
           ls_product-price,
           ls_product-qty.
ENDLOOP.