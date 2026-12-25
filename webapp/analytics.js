// The local fixture uses INR and EA. SAP performs currency conversion in live mode.
function sampleRows(db) {
  const orders = db.so_item.map(item => {
    const header = db.so_header.find(h => h.sales_order === item.sales_order);
    return {
      SalesOrder: item.sales_order, SalesOrderItem: item.item_no,
      CustomerID: header.customer_id,
      CustomerName: db.customer.find(c => c.customer_id === header.customer_id).customer_name,
      SalesOrganization: header.sales_org,
      SalesOrganizationName: db.salesorg.find(o => o.sales_org === header.sales_org).sales_org_name,
      MaterialID: item.material_id,
      MaterialName: db.material.find(m => m.material_id === item.material_id).material_name,
      OrderQuantity: item.quantity, Unit: item.unit, BilledQuantity: 0
    };
  });
  const invoices = [];
  for (const item of db.bill_item) {
    const h = db.bill_header.find(b => b.billing_doc === item.billing_doc);
    if (h.is_cancelled === 'X') continue;
    const order = orders.find(o => o.SalesOrder === item.sales_order && o.SalesOrderItem === item.sales_item);
    if (item.currency !== 'INR' || item.unit !== order.Unit) throw Error('Check demo currency and units');
    order.BilledQuantity += item.billed_qty;
    invoices.push({...order, RevenueINR:item.billed_amount, RevenueMonth:h.billing_date.slice(0,6),
      BilledQuantity:item.billed_qty});
  }
  for (const o of orders) {
    const b = o.BilledQuantity;
    o.BillingStatus = !b ? 'Not Billed' : b < o.OrderQuantity ? 'Partially Billed' :
      b === o.OrderQuantity ? 'Fully Billed' : 'Overbilled';
  }
  return {orders,invoices};
}

function summarize({orders,invoices}) {
  const distinct = (rows,key) => new Set(rows.map(r => r[key])).size;
  function group(key, field, label, factor=100) {
    const sums = new Map();
    for (const r of invoices) {
      const id = JSON.stringify(key.map(k => r[k]));
      const entry = sums.get(id) || [label(r),0];
      entry[1] += Math.round(Number(r[field])*factor);
      sums.set(id,entry);
    }
    return [...sums.values()].map(([name,v]) => [name,v/factor]).sort((a,b)=>b[1]-a[1]);
  }
  return {
    total: invoices.reduce((t,r)=>t+Math.round(Number(r.RevenueINR)*100),0)/100,
    count:distinct(orders,'SalesOrder'),
    pending:distinct(orders.filter(o=>Number(o.BilledQuantity)<Number(o.OrderQuantity)),'SalesOrder'),
    customers:group(['CustomerID'],'RevenueINR',r=>r.CustomerName),
    orgs:group(['SalesOrganization'],'RevenueINR',r=>r.SalesOrganizationName),
    months:group(['RevenueMonth'],'RevenueINR',r=>r.RevenueMonth).sort((a,b)=>a[0].localeCompare(b[0])),
    materials:group(['MaterialID','Unit'],'BilledQuantity',r=>r.MaterialName+' · '+r.Unit,1000).slice(0,5)
  };
}
