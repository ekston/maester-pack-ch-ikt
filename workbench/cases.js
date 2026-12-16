const assert=require('node:assert/strict');
$('#demo').click();
assert.equal(tab,'overview');
assert.equal(project.runs.length,2);
assert.equal(activeItems().length,33);
assert.equal(allTests().length,5);
assert.deepEqual(changes().map(x=>x.type).sort(),['absent','added','changed','changed']);
const queues=$('#content').firstChild.firstChild.children.filter(e=>e.onclick);
assert.equal(queues.length,9);
for(const q of queues){
 const n=Number(q.firstChild.textContent);
 q.click();const actual=filtered(tab==='review'?'review':'test').length;console.log(followFilter,n,actual);assert.equal(n,actual)
}
let copy=JSON.parse(JSON.stringify(project));project=validateProject(copy);
assert.equal(changes().length,4);
assert.equal(followReasons(activeItems().find(i=>i.id==='CHFINMA.LOG.04'))[0],'Technical evidence changed');
const raw={TenantId:project.tenantId,ExecutedAt:'2026-12-16T10:00:00Z',Tests:[{Id:'MP.CHFINMA.1004',Result:'Passed'},{Id:'MP.CHFINMA.1004',Result:'Failed'},{Result:'Skipped'}]};
assert.throws(()=>importReport({...raw,TenantId:'other'}));
importReport(raw);assert.equal(latest().ambiguous.length,3);assert(!changes().some(d=>d.id==='MP.CHFINMA.1004'));
importReport(raw);assert.equal(project.runs.length,3);
assert.throws(()=>importReport({...raw,Tests:[{Id:'different',Result:'Passed'}]}));
project=validateProject(copy);project.runs.pop();assert.deepEqual(changes(),[]);render();
project=fresh();render();assert.equal(filtered('review').length,0);
project=validateProject(copy);jumpTo('review','CHFINMA.LOG.04');openEditor(activeItems().find(x=>x.id===chosen),'review');
global.FormData=class{constructor(){return Object.entries({owner:'Demo',task:'Open',outcome:'In review'})}};
$('#editForm').onsubmit({preventDefault(){}});assert.equal(project.records['CHFINMA.LOG.04'].owner,'Demo');assert.equal(followReasons(activeItems().find(i=>i.id==='CHFINMA.LOG.04')).length,1);openEditor(activeItems().find(x=>x.id==='CHFINMA.LOG.04'),'review');global.FormData=class{constructor(){return Object.entries({owner:'Demo',task:'Open',outcome:'In review',acknowledge:'on'})}};$('#editForm').onsubmit({preventDefault(){}});assert.equal(followReasons(activeItems().find(i=>i.id==='CHFINMA.LOG.04')).length,0);
tab='history';render();console.log('OK')
// Review titles: catalogue is the single source for UI and CSV.
for(const i of CATALOGUE.items.filter(x=>x.pack==='CH-BUND'))assert.notEqual(i.title,i.source,i.id);
{project=fresh();project.profiles=['CH-BUND'];let out='';const real=download;download=(n,c)=>{out=c};exportCsv('review');download=real;
 assert(out.includes('"CHBUND.REV.02","Classification and labelling"'),'CSV title');}
// Stored runs are a fixed point of re-parsing, whatever the field types in the report.
{const rep={TenantId:'t-fix',ExecutedAt:'2026-12-01T10:00:00Z',SchemaVersion:2.1,CatalogVersion:3,CurrentVersion:'2.4.0',TenantName:7,Tests:[{Id:'MP.CHFINMA.1004',Title:42,Name:'Named',Result:'Passed'}]};
 project=fresh();project.profiles=['CH-FINMA'];importReport(rep);const before=JSON.stringify(latest());
 assert.equal(latest().schema,'2.x');assert.equal(latest().version,'2.4.0');assert.equal(latest().tests[0].title,'Named');
 const item=activeItems().find(i=>i.id==='CHFINMA.LOG.04');project.records[item.id]={updatedAt:'x',evidenceSignature:evidenceSignature(item,'review')};
 project=validateProject(JSON.parse(projectFile(project)));assert.equal(JSON.stringify(latest()),before);assert.deepEqual(followReasons(item),[]);
 importReport(rep);assert.equal(project.runs.length,1);}
// Report timestamps need an explicit offset; local-time strings are rejected.
{const base={TenantId:'t-tz',Tests:[{Id:'a',Result:'Passed'}]};
 for(const bad of ['2026-12-01T10:00:00','2026-12-01 10:00:00Z','12/01/2026 10:00','2026-12-01'])assert.throws(()=>parseReport({...base,ExecutedAt:bad}),/offset/,bad);
 for(const [ok,at] of [['2026-12-01T10:00:00Z','2026-12-01T10:00:00.000Z'],['2026-12-01T11:00:00.1234567+01:00','2026-12-01T10:00:00.123Z'],['2026-12-01T10:00Z','2026-12-01T10:00:00.000Z']])assert.equal(parseReport({...base,ExecutedAt:ok}).at,at,ok);}
console.log('review fixes OK');
for(const v of ['2x','3x']){
 const f=JSON.parse(require('fs').readFileSync(__dirname+'/fixtures/projected-result-'+v+'.json'));
 project=fresh();importReport(f);
 assert.equal(latest().tests.length+latest().ambiguous.length,f.Tests.length);
 assert.equal(validateProject(JSON.parse(JSON.stringify(project))).runs[0].at,latest().at);
 console.log(v,'fixture OK');
}
