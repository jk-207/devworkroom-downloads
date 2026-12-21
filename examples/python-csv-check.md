# Why Python’s strict CSV reader still accepts a shifted column

A shop imports a T-shirt called **Tee, Navy**. The stock quantity is **7**. One supplier file drops the quotes around the name. What lands in the quantity field?

| Input row | Fields | Value under `quantity` |
| --- | ---: | --- |
| `T01,"Tee Navy",7` | 3 | `'7'` |
| `T01,"Tee, Navy",7` | 3 | `'7'` |
| `T01,Tee, Navy,7` | 4 | `' Navy'` |
| `T01,"Tee, Navy"` | 2 | `None` |
| `T01,"Tee, Navy",` | 3 | `''` |

With the default comma delimiter, the third row is valid CSV syntax. The parser sees four separate fields. Only your importer knows that the shop expects exactly three. If you discard the extra field, you lose the real quantity.

## Run the five cases

Run both blocks in order with Python 3.8 or later. No extra packages, accounts, store credentials or real orders are needed. All data is fictional.

```python
import csv
import io

cases = [
    ('T01,"Tee Navy",7', '7', None),
    ('T01,"Tee, Navy",7', '7', None),
    ('T01,Tee, Navy,7', ' Navy', ['7']),
    ('T01,"Tee, Navy"', None, None),
    ('T01,"Tee, Navy",', '', None),
]

for line, expected_qty, expected_extra in cases:
    text = "sku,name,quantity\n" + line + "\n"
    rows = csv.DictReader(io.StringIO(text, newline=""),
                          restkey="_extra", restval=None, strict=True)
    row = next(rows)
    assert row["quantity"] == expected_qty
    assert row.get("_extra") == expected_extra
    print(repr(row["quantity"]), row.get("_extra"))
```

The third result is `' Navy' ['7']`. The leading space is part of the field. The fourth and fifth rows also differ. A missing value in a short row and an explicitly empty cell may need different error messages.

## Catch it before saving the import

For this shop, require this exact header, three fields, a name and SKU, and a non-negative whole quantity. Run this second block after the first. A real store may have a different rule for returns or backorders.

```python
def check_catalog(source):
    reader = csv.DictReader(source, restkey="_extra", strict=True)
    if reader.fieldnames != ["sku", "name", "quantity"]:
        raise ValueError("Unexpected columns or header order")
    for row in reader:
        if "_extra" in row:
            problem = "extra field"
        elif None in row.values():
            problem = "missing field"
        elif not row["name"].strip() or not row["sku"].strip():
            problem = "missing product details"
        elif not (row["quantity"].isascii() and row["quantity"].isdigit()):
            problem = "expected a whole quantity"
        else:
            continue
        yield reader.line_num, problem

catalog = "sku,name,quantity\n" + "".join(line + "\n" for line, _, _ in cases)
issues = list(check_catalog(io.StringIO(catalog, newline="")))
assert issues == [(4, "extra field"), (5, "missing field"),
                  (6, "expected a whole quantity")]
print(issues)
```

Run the complete check before writing to a store. When reading a file, open it with `newline=""` and the supplier’s agreed encoding. Handle header errors and `csv.Error` separately. The line number points to the end of a record, which matters when a quoted name spans multiple lines. See [Python’s CSV documentation](https://docs.python.org/3/library/csv.html#csv.DictReader).

## Give the next developer a retest

Keep the quoted and unquoted rows together in a regression test. The quoted row should import with seven units. The unquoted row should be flagged before anything is saved. Record the build, the first step where the quantity changed and the result on the next build.

[Copy the free issue template](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=python_csv). For teams repeating this check, [Bug Capsule](https://devworkroom.com/examples/) can package supplied steps and filtered logs for review and export. The Python code checks the CSV. Running DevWorkroom tools requires a subscription. Review any report for private data before sharing.

*DevWorkroom wrote this exercise with AI assistance and ran both snippets locally with Python 3.13.5. No live store was tested.*
