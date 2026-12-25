// Minimal DOM smoke test. No browser or external packages required.
const fs = require('node:fs');
const assert = require('node:assert/strict');
class Element {
  children = [];
  style = {};
  append(child) { this.children.push(child); }
  replaceChildren() { this.children = []; }
}
const nodes = Object.fromEntries(['#note','#status','#cards','#charts','tbody'].map(k=>[k,new Element()]));
const document = {querySelector:k=>nodes[k],createElement:()=>new Element()};
const src = ['data','analytics','app'].map(n=>fs.readFileSync('webapp/'+n+'.js','utf8')).join('\n');
Function('document',src)(document);
assert.equal(nodes['#cards'].children[0].children[0].textContent,'₹4,00,000');
assert.equal(nodes['#charts'].children.length,4);
assert.equal(nodes.tbody.children.length,3);
nodes['#status'].value='Not Billed';
nodes['#status'].onchange();
assert.equal(nodes.tbody.children.length,1);
assert.match(nodes.tbody.children[0].children[0].textContent,/SO1003/);
console.log('Passed demo rendering and status filter checks in simulated DOM.');
