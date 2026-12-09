# Pokecenter Stored Procedure Planning Template

Use this worksheet to decide and document which stored procedures you need. It contains no SQL procedure code. Check only the operations your application requires; not every table needs every operation.

## Procedure inventory

```text
Table               Create   Read/list   Read one   Update   Delete
------------------  -------  ----------  ---------  -------  -------
REGIONS             [ ]      [x]         [x]        [ ]      [ ]
SPECIES             [ ]      [x]         [x]        [ ]      [ ]
TYPES               [ ]      [x]         [x]        [ ]      [ ]
WEAKNESSES          [ ]      [x]         [x]        [ ]      [ ]
STRENGTHES          [ ]      [x]         [x]        [ ]      [ ]
SHOPTYPES           [ ]      [x]         [x]        [ ]      [ ]
CHARACTERS          [x]      [x]         [x]        [x]      [x]
EMPLOYEES           [x]      [x]         [x]        [x]      [x]
VENDORS             [x]      [x]         [x]        [x]      [x]
WAREHOUSES          [x]      [x]         [x]        [x]      [x]
SHOPS               [x]      [x]         [x]        [x]      [x]
POKEMON             [x]      [x]         [x]        [x]      [x]
PRODUCTS            [x]      [x]         [x]        [x]      [x]
STORAGES            [ ]      [ ]         [x]        [ ]      [ ]
STORAGE_SLOTS       [x]      [x]         [x]        [x]      [x]
STOCK               [ ]      [x]         [x]        [x]      [ ]
SALES               [x]      [x]         [x]        [ ]      [ ]
SALES_LINE          [x]      [x]         [x]        [ ]      [ ]
WAREHOUSE_ITEM      [ ]      [x]         [x]        [x]      [ ]
VENDOR_ORDERS       [x]      [x]         [x]        [ ]      [ ]
VENDOR_ORDER_LINE   [x]      [x]         [x]        [ ]      [ ]
```

**Special procedures / notes:** Use the details section below to plan procedures that do not fit the common operations.

## Details to record for each procedure

Copy this section for every checked operation and each special procedure.

### Procedure: ______________________________

- **Table(s) involved:**
- **Purpose / when it is used:**
- **Inputs:** (name, data type, required or optional)
- **Rules and validation:** (required fields, allowed values, quantity or price limits)
- **Related records:** (foreign keys or other tables affected)
- **Expected result:** (returned record(s), status, or generated ID)
- **What should happen if the record is not found or input is invalid?**
- **What should happen if the operation conflicts with related records?**
- **Example use case:**

## Table-specific reminders

- **WEAKNESSES / STRENGTHES:** Decide whether you need procedures to look up relationships by type, in addition to maintaining them.
- **STORAGE_SLOTS, STOCK, SALES_LINE, WAREHOUSE_ITEM, VENDOR_ORDER_LINE:** Consider procedures that change quantities and procedures that retrieve related names/details, not just individual-row operations.
- **SALES / VENDOR_ORDERS:** Decide whether the procedure should work with the related line items as one complete transaction.
- **POKEMON:** Consider lookups by trainer (character), species, or type if those are needed by the application.
- **CHARACTERS, EMPLOYEES, VENDORS, WAREHOUSES:** Consider lookups by region if those are needed.

