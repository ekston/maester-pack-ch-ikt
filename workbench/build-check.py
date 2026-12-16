from pathlib import Path
d=Path(__file__).resolve().parent
src=(d/'index.html').read_text()
probe=(d/'dom-test.js').read_text()
probe=probe.replace("function verify(ok,n){if(!ok)throw Error(n)}","function verify(ok,n){if(!ok)throw Error(n);passed++}")
probe=probe.replace("console.warn('PASS DOM '+innerWidth)","console.warn('PASS DOM '+innerWidth);finish(true,'')").replace(".catch(e=>console.error(e.message||e))",".catch(e=>finish(false,e.message||String(e)))")
probe="""let passed=0;const origConfirm=window.confirm,origClick=HTMLAnchorElement.prototype.click,origCreate=URL.createObjectURL;
function finish(ok,reason){
window.confirm=origConfirm;HTMLAnchorElement.prototype.click=origClick;URL.createObjectURL=origCreate;dirty=false;formChanged=false;
const main=node('main');main.style.maxWidth='800px';const panel=node('div',undefined,'panel');main.append(panel);
document.body.replaceChildren(main);
panel.append(node('div','Swiss Maester / Workbench Preview 07.1','code'),node('h2',ok?'Automatic checks passed':'Check failed'),node('p',passed+' checks passed at '+innerWidth+' px. '+reason),node('p',navigator.userAgent,'quiet'));
if(!ok){console.error(reason);return}
panel.append(node('h3','Check downloads in this browser'),node('p','Save both fictional files. Select them together or one at a time below to verify their contents. Only select files created here.'));
const json=JSON.stringify({format:'swiss-maester-assurance-project',version:1,catalogueVersion:CATALOGUE.version,tenantId:'demo-only',tenantName:'Fictional',profiles:[],runs:[],custom:[],records:{},testRecords:{}});
const sheet='ID,Title'+String.fromCharCode(13,10)+'DEMO.01,'+csv('Synthetic record');
const bar=node('div',undefined,'actions');panel.append(bar);
for(const [label,name,content,mime] of [['Save JSON','maester-check.json',json,'application/json'],['Save CSV','maester-check.csv',sheet,'text/csv;charset=utf-8']]){
const b=node('button',label,'primary');b.onclick=()=>download(name,content,mime);bar.append(b)}
const pick=node('input');pick.type='file';pick.accept='.json,.csv';pick.multiple=true;const l=node('label','Verify saved files','filebtn');l.append(pick);bar.append(l);
const state=node('p','Waiting for both files.');panel.append(state);const done=new Set();
pick.onchange=async()=>{for(const f of pick.files){if(f.size>4096){state.textContent='Unexpected file. Choose the two small check files.';return}const text=await f.text();if(text===json){validateProject(JSON.parse(text));done.add('JSON')}else if(text===sheet)done.add('CSV');else{state.textContent='Contents differ. Choose the original unmodified check files.';return}}
state.textContent=done.size===2?'Both downloads verified.':Array.from(done).join(' and ')+' verified. Choose the other file.';pick.value=''};
}
;"""+probe
out=src.replace('</script>','\n'+probe+'\n</script>').replace('<title>Maester Assurance Workbench</title>','<title>Workbench browser check</title>').replace('<body>','<body><noscript>JavaScript is disabled. Checks have not run.</noscript>')
(d/'Browser-Check.html').write_text(out)
