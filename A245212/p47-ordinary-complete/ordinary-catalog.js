'use strict';
const fs=require('node:fs'),crypto=require('node:crypto'),assert=require('node:assert/strict');
assert(process.argv.length===3);
const p=process.argv[2];
let source=fs.readFileSync(p,'utf8');
assert.equal(crypto.createHash('sha256').update(source).digest('hex'),'bdd854c0e421efe93c585ba1b14d62f0cc7172c0e1c6f1e3ca520acf2ec26867');
function once(a,b){assert.equal(source.split(a).length,2);source=source.replace(a,b);}
once("if(isQ&&mode==='columns')selectedColumns.push(owner);","selectedColumns.push(String(q0)+','+owner);");
once("else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));",
     "else { ck(select==='ordinary'&&out.ordinaryPairs===22&&out.positiveNearPairs===0&&out.slots===443781,'exact ordinary selector'); process.stdout.write(selectedColumns.join('')); }");
process.argv=[process.argv[0],p,'ordinary'];eval(source);
