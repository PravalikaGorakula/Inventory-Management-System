REPORT zsupplier_report.

TYPES: BEGIN OF ty_supplier,
         id    TYPE i,
         name  TYPE string,
         phone TYPE string,
         city  TYPE string,
       END OF ty_supplier.

DATA: lt_supplier TYPE TABLE OF ty_supplier,
      ls_supplier TYPE ty_supplier.

START-OF-SELECTION.

ls_supplier-id = 1.
ls_supplier-name = 'ABC Traders'.
ls_supplier-phone = '9876543210'.
ls_supplier-city = 'Mumbai'.
APPEND ls_supplier TO lt_supplier.

ls_supplier-id = 2.
ls_supplier-name = 'XYZ Electronics'.
ls_supplier-phone = '9123456780'.
ls_supplier-city = 'Pune'.
APPEND ls_supplier TO lt_supplier.

WRITE: / 'SUPPLIER REPORT'.
ULINE.

LOOP AT lt_supplier INTO ls_supplier.
  WRITE: / ls_supplier-id,
           ls_supplier-name,
           ls_supplier-phone,
           ls_supplier-city.
ENDLOOP.