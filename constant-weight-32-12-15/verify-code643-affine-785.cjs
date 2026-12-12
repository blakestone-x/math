#!/usr/bin/env node
"use strict";
const pop=x=>{x-=((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0xf0f0f0f)*0x1010101)>>>24;};
function better(data,B) {
 const v=data.filter(([,a])=>a.length<=B).sort((x,y)=>x[1].length-y[1].length||x[0]-y[0]);
 const counts=Array(B+2).fill(0);let winning=0;
 function step(v,depth,used) {
   for(let j=0;j<v.length;j++) {
     const [x,a]=v[j], size=used+a.length;
     counts[depth+1]++;
     if(depth+1>size)winning++;
     if(depth+1===B+1)continue;
     const rem=B-size, next=[];
     for(let k=j+1;k<v.length;k++) {
        const [y,b]=v[k];if(pop(x^y)<12)continue;
        const c=a.length?b.filter(z=>!a.includes(z)):b;
        if(c.length<=rem)next.push([y,c]);
     }
     if(next.length)step(next,depth+1,size);
   }
 }
 step(v,0,0);return {counts,winning};
}

function pairGraph(v,B){
 const N=v.length,G=Array.from({length:N},()=>[]);
 function union(x,y){
   const z=[];let a=0,b=0;
   while(a<x.length||b<y.length){
     if(z.length===B)return null;
     if(b===y.length||(a<x.length&&x[a]<y[b]))z.push(x[a++]);
     else if(a===x.length||y[b]<x[a])z.push(y[b++]);
     else{z.push(x[a++]);b++;}
   }
   return z;
 }
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(pop(v[i][0]^v[j][0])>=12&&union(v[i][1],v[j][1]))G[i].push(j);
 const cnt=Array(B+2).fill(0);let win=0;
 function step(vs,used,n){
   for(let i=0;i<vs.length;i++){
     const j=vs[i], w=union(used,v[j][1]);if(!w)continue;
     cnt[n+1]++; if(n+1>w.length)win++;
     if(n+1===B+1)continue;
     let next=[],a=i+1,b=0;
     while(a<vs.length&&b<G[j].length){
      if(vs[a]===G[j][b]){next.push(vs[a++]);b++;}
      else if(vs[a]<G[j][b])a++;
      else b++;
     }
     if(next.length)step(next,w,n+1);
   }
 }
 step(Array.from({length:N},(_,i)=>i),[],0);
 return {cnt,win};
}

const fs=require("node:fs"), crypto=require("node:crypto");
const buf=fs.readFileSync(process.argv[2]||"code643.txt");
const ok=(v,s)=>{if(!v)throw Error(s);};
ok(crypto.createHash("sha256").update(buf).digest("hex")==="2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522","pinned checksum");
const words=buf.toString("ascii").trim().split(/\s+/).map(x=>parseInt(x,16)>>>0);
ok(words.length===643&&new Set(words).size===643&&words.every(x=>pop(x)===15),"seed");
for(let i=0;i<643;i++)for(let j=0;j<i;j++)ok(pop(words[i]^words[j])>=12,"distance");
const basis=[];
for(let x of words){
 x=(x^words[0])>>>0;
 for(let k=31;k>=0;k--)if((x>>>k)&1){
   if(basis[k]!==undefined)x=(x^basis[k])>>>0;else{basis[k]=x;break;}
 }
}
const b=basis.filter(x=>x!==undefined),B=4;
ok(b.length===20,"rank");
let pool=[words[0]];
for(const o of b){const n=pool.length;for(let j=0;j<n;j++)pool.push((pool[j]^o)>>>0);}
const present=new Set(words), counts=Array(B+1).fill(0), data=[];
let wt=0;
for(const v of pool){
 if(pop(v)!==15)continue;wt++;
 if(present.has(v))continue;
 const a=[];
 for(let j=0;j<words.length;j++)if(pop(v^words[j])<12){a.push(j);if(a.length>B)break;}
 if(a.length<=B){counts[a.length]++;data.push([v,a]);}
}
const s=better(data,B), p=pairGraph(data,B);
ok(wt===285139&&String(counts)==="0,6,171,978,4065","coset census");
ok(String(s.counts)==="0,5220,22714,3327,31,0"&&s.winning===0,"residual DFS");
ok(String(p.cnt)===String(s.counts)&&p.win===0,"pair graph");
console.log("rank="+b.length+" weight-15="+wt+" blocker census="+counts.join(","));
console.log("compatible subsets (size 1..5): "+s.counts.slice(1).join(","));
console.log("no improving exchange under either search");
