REPORT zinventory_check.

DATA: lv_stock TYPE i VALUE 25.

START-OF-SELECTION.

WRITE: / 'INVENTORY STATUS'.
ULINE.

WRITE: / 'Available Stock:', lv_stock.

IF lv_stock < 20.
  WRITE: / '⚠ Low Stock Alert'.
ELSE.
  WRITE: / 'Stock is Healthy'.
ENDIF.