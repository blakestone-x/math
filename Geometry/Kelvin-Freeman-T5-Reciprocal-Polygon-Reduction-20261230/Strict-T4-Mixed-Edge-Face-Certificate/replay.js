const fs=require('fs'),path=require('path'),{execFileSync}=require('child_process'),crypto=require('crypto');
const m=JSON.parse(fs.readFileSync(path.join(__dirname,'manifest.json'),'utf8'));
const src=fs.readFileSync(path.join(__dirname,'checker.js'));if(crypto.createHash('sha256').update(src).digest('hex')!==m.version)throw Error('checker hash mismatch');
const run=(file,args=[])=>JSON.parse(execFileSync(process.execPath,[path.join(__dirname,file),...args],{encoding:'utf8',maxBuffer:10000000}));
if(JSON.stringify(run('bare.js'))!==JSON.stringify(m.bareExpected))throw Error('bare cap mismatch');
for(const [key,want] of Object.entries(m.branches)){const q=run('checker.js',key.split('-'));for(const k of Object.keys(want))if(q[k]!==want[k])throw Error('unexpected '+JSON.stringify({key,k,q,want}));if(q.nodes!==2*(q.cut+q.accept)-1||(q.highest!==null&&q.highest>q.cap))throw Error('incomplete tree');console.log(key,JSON.stringify(q));}
console.log('PASS all four bare caps and sixteen local chart checks');
