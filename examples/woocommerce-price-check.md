# Three WooCommerce products, two wrong prices and a perfect total

You’re reviewing a price update before a client opens a sale. Three products went in, three came out and the total is exactly 60. Would you sign off?

Try this example on paper first. All product codes, prices and results below are fictional. The example shows a review technique. It does not describe a known WooCommerce defect.

| SKU | Regular price before | Approved price | Export after the update |
| --- | ---: | ---: | ---: |
| DW-MUG | 12.00 | 15.00 | 25.00 |
| DW-BAG | 28.00 | 25.00 | 15.00 |
| DW-CAP | 20.00 | 20.00 | 20.00 |
| **Total** | **60.00** | **60.00** | **60.00** |

The mug is 10 too expensive. The bag is 10 too cheap. The cap stayed at 20, exactly as requested. Even a sorted list of the final prices would look right. **Compare each price with the approved price for that SKU.**

## Repeat the check on a staging store

Use a disposable WordPress test site with no live customers, payments, fulfilment or email connections. Keep a restorable snapshot. Use simple products without scheduled sales or pricing extensions for the first pass.

1. Create the three test products with the **before** prices above. Check that each SKU appears exactly once. Export a copy of the product list from **Products → All Products → Export**.
2. Save the following two rows and their header as a UTF-8 CSV. The cap is deliberately absent. It tells you whether the update changed a product you left out.

   ```csv
   SKU,Regular price
   DW-BAG,25.00
   DW-MUG,15.00
   ```

3. From **Products → All Products → Import**, select the file, choose **Update existing products** and review the column mapping. Map SKU to SKU and Regular price to Regular price. Stop if a code is missing or the mapping differs.
4. Run the import on that test site. Export again, including SKU and regular price. Find each code in the export, even if the rows are in a different order. Flag a missing or duplicate code before comparing prices.
5. Expect **DW-MUG 15**, **DW-BAG 25** and **DW-CAP 20**. The swapped prices in the puzzle illustrate a failure to catch. The CSV above assigns the correct values.

If the result differs, inspect the approved list, the exact import file and the exported rows side by side. Where does the first mismatch appear? A mistake already in the input file calls for a different fix from an incorrect value saved after import.

[WooCommerce’s product CSV documentation](https://woocommerce.com/document/product-csv-importer-exporter/) explains how updates match product records and how to export selected columns.

## Send the smallest useful report

Copy this into your tracker and replace the brackets. Keep client catalogues, store URLs and order details private.

```text
WordPress and WooCommerce versions [ ]
Importer and version [ ]
Staging run, build and date [ ]
Mapping used [ ]
First SKU with a mismatch [ ]
Approved price [ ]   Price in input [ ]   Exported price [ ]
Untouched control SKU and price before / after [ ]
Result after a clean retest [ ]
```

For a single check, the table and [blank bug report](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=woo_price_check) are free. If you repeat this across releases, [see how DevWorkroom prepares a report](https://devworkroom.com/examples/). Bug Capsule packages the steps and filtered logs you supply. You still compare the prices and review the report before sharing. Running the tools requires a subscription.

*Written by DevWorkroom with AI assistance. This is a manual exercise. We checked the sample arithmetic and have not run this import on a WordPress installation.*
