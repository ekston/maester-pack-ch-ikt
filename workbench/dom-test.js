(async()=>{
function verify(ok,n){if(!ok)throw Error(n)}
function check(n){verify(document.documentElement.scrollWidth<=document.documentElement.clientWidth,n+' overflow '+document.documentElement.scrollWidth)}
check('initial');$('#demo').click();check('overview');
$('.workline').click();check('queue');$('aside button').click();check('editing');
$('#actionTab').click();check('follow-up');
$('[name=owner]').value='Demo owner';
$('#decisionTab').click();$('[name=outcome]').value='Risk accepted';
$('#actionTab').click();$('#editForm button[type=submit]').click();
verify(!$('#editError').hidden&&!$('#decisionFields').hidden&&document.activeElement.name==='decision','missing rationale');
$('[name=outcome]').value='Evidence requested';$('[name=scope]').value='Review scope';$('#actionTab').click();verify($('[name=owner]').value==='Demo owner','retain owner');
$('#editForm button[type=submit]').click();
verify($('.entry').textContent.includes('Demo owner'),'owner');
$('aside .actions button:last-child').click();verify(!$('#actionFields').hidden&&$('[name=scope]').value==='Review scope','direct follow-up');
$('#cancel').click();
$('aside button').click();$('[name=acknowledge]').click();$('#editForm button[type=submit]').click();verify(!$('.entry'),'ack');
$('[data-tab=overview]').click();[...document.querySelectorAll('.workline')].find(x=>x.textContent.includes('Changed verdicts')).click();
verify(document.querySelectorAll('.entry').length===2,'changed verdicts');
$('aside button').click();verify(!$('[name=outcome]'),'technical observation immutable');$('#actionTab').click();check('technical action');$('#cancel').click();
$('.jump').click();check('linked');if(innerWidth<=800)$('.more').click();
[...document.querySelectorAll('.filters button')].find(x=>x.textContent.includes('Back to queue')).click();verify(document.querySelectorAll('.entry').length===2,'back');
let blob;const create=URL.createObjectURL;URL.createObjectURL=b=>{blob=b;return create.call(URL,b)};const old=HTMLAnchorElement.prototype.click;let payload;
HTMLAnchorElement.prototype.click=function(){payload=this.href};
$('#save').click();const saved=await blob.text();
verify(JSON.parse(saved).records['CHFINMA.LOG.04'].owner==='Demo owner','owner save');
window.confirm=()=>true;
$('#reset').click();
const file=new File([saved],'assessment.json',{type:'application/json'});
await readFile({target:{files:[file]}},p=>{project=validateProject(p);tab='overview';render()});
verify(project.records['CHFINMA.LOG.04'].owner==='Demo owner','restore');
$('[data-tab=review]').click();check('all records');
if(innerWidth<=800)$('.more').click();
[...document.querySelectorAll('.filters button')].find(x=>x.textContent==='Export CSV').click();
verify((await blob.text()).includes('Demo owner'),'CSV');
$('[data-tab=history]').click();check('history');
const many={TenantId:'demo-pagination',TenantName:'Fictional',ExecutedAt:'2026-12-01T10:00:00Z',Tests:Array.from({length:205},(_,i)=>({Id:'TEST.'+String(i).padStart(3,'0'),Result:'Passed',Title:'Example '+i}))};
project=fresh();importReport(many);$('[data-tab=tests]').click();check('first page');
verify(document.querySelectorAll('.entry').length===100,'limit');
$('.pages button:last-child').click();verify(chosen==='TEST.100','second page');check('page two');
$('.pages button:last-child').click();verify(chosen==='TEST.200'&&document.querySelectorAll('.entry').length===5,'last page');
exportCsv('test');verify((await blob.text()).split('\r\n').length===206,'all rows in export');
const unsafeText='<i>example</i>';
project=fresh();importReport({...many,Tests:[{Id:'DEMO',Title:unsafeText,Result:'Investigate'},{Id:'DEMO2',Title:'=1+2',Result:'Passed'},{Id:'  ',Result:'Failed'}]});
$('[data-tab=tests]').click();
verify($('.entry').innerText.includes(unsafeText)&&!$('.entry i'),'literal title');
verify(latest().ambiguous.length===1,'blank IDs');
exportCsv('test');verify((await blob.text()).includes("'=1+2"),'spreadsheet formula escaped');
let refused=false;try{projectFile({text:'ü'},12)}catch(err){refused=true}verify(refused,'UTF-8 byte budget');

HTMLAnchorElement.prototype.click=old;URL.createObjectURL=create;
console.warn('PASS DOM '+innerWidth)
})().catch(e=>console.error(e.message||e))
