
"use strict";
const fs = require("node:fs");
const assert = require("node:assert/strict");
const files=process.argv.slice(2);
const popc = x => {let k=0; while(x){x&=x-1;k++;} return k;};
function choose(xs,k,j=0,r=[],f){
 if(k===0){f(r);return}
 for(let i=j;i<=xs.length-k;i++){r.push(xs[i]);choose(xs,k-1,i+1,r,f);r.pop();}
}
function matching(es,n){
 const adj=new Int32Array(n);
 for(const [u,v]of es){assert(u!==v && !(adj[u]>>v&1));adj[u]|=1<<v;adj[v]|=1<<u;}
 const L=es.map(([u,v])=>({u,v,pos:(1<<u)|(1<<v),sur:(adj[u]|adj[v])&~((1<<u)|(1<<v)),common:adj[u]&adj[v],
  deg:popc(adj[u])+popc(adj[v])})).sort((a,b)=>a.deg-b.deg);
 function add(s,p){
   if((s.used&p.pos)||(s.used&p.common))return null;
   let big=p.pos,conn=s.used&p.sur,cs=[];
   for(const b of s.cs){let j=b&conn;if(j&&(j&(j-1)))return null;if(j)big|=b;else cs.push(b);}
   cs.push(big);return{used:s.used|p.pos,cs};
 }
 const ord=Array.from({length:L.length},(_,i)=>i);
 let rnd=0x73512490;
 function random(){rnd^=rnd<<13;rnd^=rnd>>>17;rnd^=rnd<<5;return rnd>>>0;}
 for(let t=0;t<10;t++){
   let s={used:0,cs:[]},k=0;
   for(const j of ord){const r=add(s,L[j]);if(r){s=r;if(++k===6)return 1;}}
   for(let i=ord.length-1;i>0;i--){const j=random()%(i+1);[ord[j],ord[i]]=[ord[i],ord[j]];}
 }
 function dfs(s,i,k){
   if(k===6)return true;
   if(L.length-i<6-k)return false;
   for(let j=i;j<L.length;j++){let r=add(s,L[j]);if(r&&dfs(r,j+1,k+1))return true;}
   return false;
 }
 return dfs({used:0,cs:[]},0,0)?2:0;
}
for(const file of files){
 const rec=fs.readFileSync(file,"utf8").split(/\r?\n/);
 const failures=rec.filter(l=>l.startsWith("FAIL"));
 const pledges=rec.filter(l=>l.startsWith("done")).reduce((s,l)=>s+Number(l.split(" ")[5]),0);
 assert.equal(failures.length,pledges,"missing exception lines");
 const names=new Set(), stats={smallerExceptions:failures.length,rawParents:0,parents:0,greedy:0,exact:0,unresolved:0};
 for(const row of failures){
   const mt=row.match(/^FAIL rank=13 O=(\d+) seed (.*?) lengths (.*?) mask=0$/);
   assert(mt,row);
   const N=Number(mt[1]), q=(12-N)/2;
   assert([0,1,2].includes(q));
   const es=mt[2].split(" ").map(t=>t.split("-").map(Number)), w=mt[3].split(" ").map(Number);
   assert.equal(es.length,w.length);
   let U=[],n=N;
   for(let j=0;j<es.length;j++){let [u,v]=es[j];for(let i=0;i<w[j];i++){U.push([u,n]);u=n++;}U.push([u,v]);}
   assert.equal(n+q+2,20);
   assert.equal(matching(U,n),0,"the recorded smaller exception must fail independently");
   choose(Array.from({length:n-N},(_,i)=>N+i),q,0,[],mark=>{
      let H=U.map(e=>e.slice());
      for(let i=0;i<mark.length;i++){
         const v=mark[i], target=n+i;
         const inc=H.filter(e=>e.includes(v));
         assert.equal(inc.length,2);
         const e=inc[0];e[e.indexOf(v)]=target;
      }
      const k=n+q;
      for(let i=0;i<mark.length;i++){
         H.push([mark[i],n+i,i]);H.push([mark[i],n+i,i]);
      }
      for(let i=0;i<H.length;i++)for(let j=i+1;j<H.length;j++){
         const bit=(1<<(H[i][2]??2))|(1<<(H[j][2]??2));
         if((bit&((1<<q)-1))!==((1<<q)-1))continue;
         const E=H.flatMap(([u,v],l)=>l===i?[[u,k],[k,v]]:l===j?[[u,k+1],[k+1,v]]:[[u,v]]);
         E.push([k,k+1]);stats.rawParents++;
         const name=E.map(([u,v])=>Math.min(u,v)*32+Math.max(u,v)).sort((a,b)=>a-b).join(",");
         if(names.has(name))continue;names.add(name);stats.parents++;
         const a=matching(E,20);
         if(a===1)stats.greedy++;else if(a===2)stats.exact++;else{stats.unresolved++;if(stats.unresolved<=10)console.log("FAIL parent",E.map(e=>e.join("-")).join(" "),row)}
      }
   });
 }
 console.log(file,JSON.stringify(stats));
 if(stats.unresolved)process.exitCode=1;
}
