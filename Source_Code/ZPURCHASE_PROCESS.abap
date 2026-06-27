REPORT zpurchase_process.

DATA: lv_qty   TYPE i,
      lv_price TYPE p DECIMALS 2,
      lv_total TYPE p DECIMALS 2.

PARAMETERS: p_qty TYPE i,
            p_price TYPE p DECIMALS 2.

START-OF-SELECTION.

lv_qty = p_qty.
lv_price = p_price.

lv_total = lv_qty * lv_price.

WRITE: / 'PURCHASE PROCESS'.
ULINE.
WRITE: / 'Quantity :', lv_qty.
WRITE: / 'Price    :', lv_price.
WRITE: / 'Total    :', lv_total.