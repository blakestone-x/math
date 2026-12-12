#!/usr/bin/env node
"use strict";
const fs=require("node:fs"), crypto=require("node:crypto");
const ok=(x,s)=>{if(!x)throw Error(s);};
const pop=x=>{x-=((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0xf0f0f0f)*0x1010101)>>>24;};
function read(path,n,sha,alg){
 const b=fs.readFileSync(path), hash=crypto.createHash(alg);
 if(alg==="sha1")hash.update("blob "+b.length+"\0");
 ok(hash.update(b).digest("hex")===sha,"input hash: "+path);
 const rows=b.toString("ascii").trim().split(/\s+/);
 ok(rows.every(s=>/^[0-9a-f]{8}$/i.test(s)),"hex");
 const x=rows.map(s=>parseInt(s,16)>>>0);
 ok(x.length===n&&new Set(x).size===n&&x.every(y=>pop(y)===15),"weight or uniqueness");
 for(let i=0;i<n;i++)for(let j=0;j<i;j++)ok(pop(x[i]^x[j])>=12,"input distance");
 return x;
}
const f=process.argv.slice(2);ok(f.length===6,"need code643.txt followed by seed1..5");
const A=read(f[0],643,"2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522","sha256");
const shas=["fbf6ab00342a3b487a5e40c1ba074e58811ba1c7","d416096af498f29c561d6b9469e2c2440bd60d0c","9dddea20a69fe81c87ff00535a486e343d5c6e99","cb6062e16daa9858eaf1c34d04d8800764eab0fc","cfdd28ce8ca340c7b5ee8589f1784ccf2e5beba6"];
const expected=[16302,16316,16322,16320,16318];
for(let k=0;k<5;k++){
 const B=read(f[k+1],646,shas[k],"sha1"), s=new Set(B);
 ok(A.every(x=>!s.has(x)),"seeds overlap");
 const L=Array.from({length:A.length},()=>[]), R=Array.from({length:B.length},()=>[]);
 for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)if(pop(A[i]^B[j])<12){L[i].push(j);R[j].push(i);}
 ok(L.reduce((x,y)=>x+y.length,0)===expected[k],"edge count");
 const matchL=new Int32Array(A.length).fill(-1),matchR=new Int32Array(B.length).fill(-1);
 for(let u=0;u<A.length;u++){
  const seen=new Uint8Array(B.length);
  function aug(i){
   for(const j of L[i])if(!seen[j]){
    seen[j]=1;
    if(matchR[j]===-1||aug(matchR[j])){matchR[j]=i;matchL[i]=j;return true;}
   }
   return false;
  }
  ok(aug(u),"not saturated");
 }
 const Q=Array.from(matchR,(_,i)=>i).filter(i=>matchR[i]<0), reachedR=new Set(Q),reachedL=new Set();
 ok(Q.length===3,"unmatched right");
 for(let q=0;q<Q.length;q++){
  const j=Q[q];
  for(const i of R[j])if(matchR[j]!==i){
   reachedL.add(i);const m=matchL[i];
   if(!reachedR.has(m)){reachedR.add(m);Q.push(m);}
  }
 }
 ok(reachedL.size===A.length&&reachedR.size===B.length,"alternating reach");
 console.log("seed "+(k+1)+": "+expected[k]+" cross conflicts; 643 matched, 643 left vertices reached from 3 unmatched right vertices");
}
