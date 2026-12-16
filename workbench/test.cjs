// Minimal DOM stub for logic tests only. Run against the trusted local build.
const source=require('fs').readFileSync(__dirname+'/index.html','utf8').split('<script>')[1].split('</script>')[0];
const tests=require('fs').readFileSync(__dirname+'/cases.js','utf8');
class E{
 constructor(){this.style={};this.children=[];this.classList={toggle(){}}}
 append(...a){this.children.push(...a);this.firstChild=this.children[0]}
 replaceChildren(...a){this.children=[];this.append(...a)}
 setAttribute(k,v){this[k]=String(v)}
 querySelector(){return this.children.find(x=>x['aria-pressed']==='true')}
 click(){this.onclick()}
 showModal(){} close(){}
}
let els={},window={addEventListener(){}},document={querySelector:k=>els[k]??=new E,querySelectorAll:()=>[],createElement:()=>new E,createTextNode:x=>x};E.prototype.querySelectorAll=()=>[];E.prototype.focus=E.prototype.show=()=>{};document.getElementById=()=>new E;document.body=new E;document.addEventListener=()=>{};let innerWidth=1200;


eval(source+'\n'+tests);
