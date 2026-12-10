'use strict';
const fs=require('node:fs'),assert=require('node:assert/strict'),{test}=require('./affine-eight.cjs');
const rows=fs.readFileSync(process.argv[2],'utf8').trim().split(/\r?\n/).filter(Boolean);
let histogram={},duplicate=new Set();
for(const line of rows){const [type,k,mark]=line.trim().split(/\s+/),bb=Buffer.from(mark,'base64');assert.equal(bb.length,34);let j=0,R=Array.from({length:17},()=>Array(17).fill(0));for(let a=0;a<17;a++)for(let b=a+1;b<17;b++){R[a][b]=R[b][a]=5+((bb[j>>2]>>(2*(j&3)))&3);j++;}
 const q=test(R);assert(q.closed);const key=type+'/'+k+'/'+(q.reflection?'reflection':'interval');histogram[key]=(histogram[key]||0)+1;duplicate.add(mark);}
console.log(JSON.stringify({records:rows.length,distinctFullMarkings:duplicate.size,exclusions:histogram}));
