'use strict';
// Read only one SHA-pinned arithmetic preflight program, extend its post-verification
// rendering to a machine-readable catalog, and run that arithmetic only.
const [mode,file]=process.argv.slice(2);
const fs=require('node:fs'),crypto=require('node:crypto'),assert=require('node:assert/strict');
assert(process.argv.length===4&&(mode==='fixed'||mode==='ordinary'));
assert(fs.statSync(file).size<=40000);
let source=fs.readFileSync(file,'utf8');
const PIN={fixed:'d520badfe30150697f96bf9988529e59fdf9c5fb95d0ee8ca56041566fc23867',ordinary:'87a7ff25bb25823aa279b2e3953c827153ab4230ec82df75bac26dbb270fb97e'};
assert.equal(crypto.createHash('sha256').update(source).digest('hex'),PIN[mode]);
function only(old,replacement){
 assert.equal(source.split(old).length,2);
 source=source.replace(old,replacement);
}
if(mode==='fixed'){
 only('}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));',
  '}else process.stdout.write(local.map(r=>JSON.stringify(r)+"\\n").join(""));');
 process.argv=[process.argv[0],file,'53'];
}else{
 only('const results=[],selectedRows=[],selectedColumns=[];', 'const results=[],selectedRows=[],selectedColumns=[],catalog=[];');
 only('  columnHash.update(owner);','  columnHash.update(owner);catalog.push(q0+","+owner);');
 only('}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));',
  '}else process.stdout.write(catalog.join(""));');
 process.argv=[process.argv[0],file,'all'];
}
// Exact source bytes are authenticated above, and all their arithmetic pins remain in force.
eval(source);
