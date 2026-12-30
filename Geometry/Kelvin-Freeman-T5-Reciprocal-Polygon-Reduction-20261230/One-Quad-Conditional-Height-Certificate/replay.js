const fs=require('fs'),{execFileSync}=require('child_process'),path=require('path');
const m=JSON.parse(fs.readFileSync(path.join(__dirname,'manifest.json'),'utf8'));
const run=(file,args=[])=>JSON.parse(execFileSync(process.execPath,[path.join(__dirname,file),...args],{encoding:'utf8',maxBuffer:10000000}));
const bare=run('bare.js');if(JSON.stringify(bare)!==JSON.stringify(m.bareExpected))throw Error('bare mismatch');
for(const row of m.rows){const q=run(row.script,[String(row.i),String(row.rec)]);for(const key of ['nodes','cut','accept','highest'])if(q[key]!==row[key])throw Error('mismatch '+JSON.stringify({row,q,key}));if(q.nodes!==2*(q.cut+q.accept)-1||q.highest>q.cap)throw Error('failed bound');console.log(JSON.stringify({i:row.i,rec:row.rec,...q}));}
console.log('PASS: all eight bare caps and sixteen chart branches');
