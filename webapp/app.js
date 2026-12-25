// Set to a same-origin UI service path ending in / when using a configured SAP proxy.
const serviceRoot = '';
const el = selector => document.querySelector(selector);
const money = n => '₹'+n.toLocaleString('en-IN',{maximumFractionDigits:2});
function add(parent,tag,text='',cls='') {
  const child = document.createElement(tag);
  child.textContent = text;
  child.className = cls;
  parent.append(child);
  return child;
}
async function readSet(name) {
  let url = new URL(serviceRoot+name,location.href);
  const rows = [];
  while (url) {
    if (url.origin !== location.origin) throw Error('Use a same-origin OData proxy');
    const response = await fetch(url,{headers:{Accept:'application/json'}});
    if (!response.ok) throw Error(name+' returned '+response.status);
    const data = await response.json();
    rows.push(...data.value);
    url = data['@odata.nextLink'] ? new URL(data['@odata.nextLink'],url) : null;
  }
  return rows;
}
function draw(title,entries,format) {
  const chart = add(el('#charts'),'article');
  add(chart,'h2',title);
  const max = Math.max(1,...entries.map(x=>x[1]));
  if (!entries.length) add(chart,'p','No valid invoices');
  for(const [label,value] of entries) {
    const line = add(chart,'div','','row');
    add(line,'span',label);
    add(line,'b',format(value));
    add(add(chart,'div','','track'),'div').style.width = 100*value/max+'%';
  }
}
async function start() {
  let data;
  if (serviceRoot) {
    el('#mode').textContent = 'SAP ODATA';
    const [orders,invoices] = await Promise.all([readSet('BillingStatus'),readSet('RevenueDetails')]);
    data = {orders,invoices};
  } else data = sampleRows(demo);
  const s = summarize(data);
  for(const [label,value] of [['Billed revenue',money(s.total)],['Sales orders',s.count],
      ['Pending orders',s.pending],['Billed customers',s.customers.length]]) {
    add(add(el('#cards'),'article',label),'strong',value);
  }
  draw('Monthly revenue',s.months.map(([m,v])=>[new Date(+m.slice(0,4),+m.slice(4)-1,1)
    .toLocaleString('en-GB',{month:'short',year:'numeric'}),v]),money);
  draw('Revenue by customer',s.customers,money);
  draw('Top 5 materials by units billed',s.materials,String);
  draw('Sales organization revenue',s.orgs,money);
  function display() {
    const body = el('tbody');
    body.replaceChildren();
    for(const o of data.orders) {
      if(el('#status').value && el('#status').value!==o.BillingStatus) continue;
      const tr = add(body,'tr');
      for(const field of [o.SalesOrder+' / '+o.SalesOrderItem,o.CustomerName,o.MaterialName,
        o.OrderQuantity+' '+o.Unit,o.BilledQuantity+' '+o.Unit,o.BillingStatus])
        add(tr,'td',field,field==='Fully Billed'?'done':'');
    }
    if(!body.children.length) add(add(body,'tr'),'td','No matching items').colSpan=6;
  }
  el('#status').onchange = display;
  display();
}
start().catch(error=>{el('#note').textContent='Unable to load data. '+error.message;});
