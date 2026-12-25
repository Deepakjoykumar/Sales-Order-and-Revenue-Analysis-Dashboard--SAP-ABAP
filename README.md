# Sales Order and Revenue Analysis Dashboard

**Deepak Kumar L** · SAP SD practice project · ABAP CDS · OData V4

Which orders still need billing, and how much has been invoiced? This project tracks both questions using a small electronics distributor's sales data. It separates the order date from the invoice date and keeps partially billed orders visible.

## Run the dashboard

Open [webapp/index.html](webapp/index.html) in a browser after downloading and extracting the repository. The demo runs locally with synthetic data and no installation. Select **Not Billed** to see why SO1003 remains open after an invoice cancellation. The status filter affects the item table only.

| Order | Ordered | Valid billed units | Status | Net billed sales |
| --- | ---: | ---: | --- | ---: |
| SO1001 · Laptop | 10 | 6 | Partially billed | ₹3,00,000 |
| SO1002 · Smartphone | 5 | 5 | Fully billed | ₹1,00,000 |
| SO1003 · Keyboard | 20 | 0 | Not billed | ₹0 |

The three orders total ₹6,20,000. Valid invoices total **₹4,00,000**. Two orders have outstanding items. The four charts show monthly sales, customers, materials by billed units and sales organizations.

## How it works

- [ABAP sources](abap/) contain seven tables, a data generator, twelve CDS view entities and one service definition. The numbered files are source listings for manual entry in Eclipse ADT.
- Order items link to customers, materials and sales organizations through CDS associations. The billing view removes cancelled documents. Amounts convert to INR at the billing date before aggregation.
- Billing quantities are summed by order, item and unit before the left join to orders. This preserves unbilled items and avoids counting one item twice when invoices are split.
- [Browser demo](webapp/) uses plain HTML, CSS and JavaScript. It calculates the charts from local records or two OData detail sets. SAP Fiori elements list previews are available separately after service setup.
- [Tests](tests/) exercise the JavaScript model and a simulated page. Run both from the repository root with Node.js 18 or newer.

```sh
node tests/check.js
node tests/page.js
```

## SAP setup

1. In an isolated ABAP development system with CDS view entities and OData V4 UI support, create package `ZSD_REVENUE_DASHBOARD` under an allowed parent. Check for existing object names first.
2. Create each repository object using the filename without its numeric prefix or extension. Paste its source and activate in ascending order. Files 01–07 are Dictionary database tables, 08 is an ABAP class, 09–20 are CDS data definitions and 21 is a service definition.
3. Run class `ZCL_SD_DATA_GENERATOR` with F9 in the test client. It writes the listed sample keys with MODIFY and commits them. Repeated runs overwrite matching keys and leave unrelated rows in place.
4. Preview `ZI_SD_BILLING` with F8. Expect B1001 and B1002 only. Confirm January 2026 totals ₹3,00,000 and February ₹1,00,000 in `ZC_SD_MONTHLY_REVENUE`. Compare `ZC_SD_BILL_STATUS` with the table above.
5. Create service binding `ZUI_SD_REVENUE_O4` for `ZUI_SD_REVENUE` in ADT. Choose **OData V4 – UI**, activate and publish locally. Select an annotated entity such as BillingStatus and choose **Preview → Go**.
6. Try these resource paths relative to the service URL.

| Purpose | Resource |
| --- | --- |
| Customer totals | `CustomerSales?$orderby=TotalRevenue%20desc` |
| Monthly sales | `MonthlyRevenue?$orderby=RevenueMonth` |
| Material ranking | `TopMaterials?$orderby=TotalQuantity%20desc&$top=5` |
| Organization totals | `OrganizationPerformance` |
| Order items | `BillingStatus` |
| Converted invoice lines | `RevenueDetails` |

For an optional live browser test, serve the webapp from a development server with an authenticated same-origin SAP proxy. Set serviceRoot in webapp/app.js to the relative proxy path ending in a slash. Keep credentials and private system URLs outside the repository. The demo reads all pages of BillingStatus and RevenueDetails, so use a small test dataset.

## Scope and verification

These are reconstructed practice sources for manual activation. The repository contains no abapGit metadata or exported service binding. SAP activation, Fiori previews, live OData and exchange rates require verification in the target system. For a currency test, maintain rate type M for the invoice date and check the converted amount against your configured rate. Missing rates can stop the query.

The fixture uses INR, positive quantities and matching EA units. The model assumes one order item reference per billing item, consistent master data and comparable units. Billed sales exclude tax and cancelled invoices. Credit memos, returns and accounting revenue recognition are outside scope. CDS authorization checks use #NOT_REQUIRED for synthetic data. Implement and test appropriate access controls before introducing real business data.
