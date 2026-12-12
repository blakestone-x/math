"use strict";
const fs=require("node:fs"),crypto=require("node:crypto"),assert=require("node:assert/strict");
const argv=process.argv.slice(2);assert.equal(argv.length,6);
const raw=argv.map(p=>fs.readFileSync(p));
const apple=["fbf6ab00342a3b487a5e40c1ba074e58811ba1c7","d416096af498f29c561d6b9469e2c2440bd60d0c","9dddea20a69fe81c87ff00535a486e343d5c6e99","cb6062e16daa9858eaf1c34d04d8800764eab0fc","cfdd28ce8ca340c7b5ee8589f1784ccf2e5beba6"];
assert.equal(crypto.createHash("sha256").update(raw[0]).digest("hex"),"2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522");
for(let i=1;i<=5;i++)assert.equal(crypto.createHash("sha1").update("blob "+raw[i].length+"\0").update(raw[i]).digest("hex"),apple[i-1]);
function pc(x){let n=0;for(;x;x&=x-1)n++;return n;}
const cf=(a,b)=>pc(a^b)<12;
const codes=raw.map((b,k)=>{
 const a=b.toString("ascii").trim().split(/\s+/).map(x=>{assert.match(x,/^[a-f0-9]{8}$/i);return parseInt(x,16)>>>0;});
 assert.equal(a.length,k?646:643);assert.equal(new Set(a).size,a.length);
 for(let i=0;i<a.length;i++){assert.equal(pc(a[i]),15);for(let j=0;j<i;j++)assert(!cf(a[i],a[j]));}
 return a;
});
const C=codes[0],D=codes.slice(1).map(x=>new Set(x)),U=new Set(D.flatMap(x=>[...x])),core=[...D[0]].filter(x=>D.every(s=>s.has(x)));
const R=[...U].filter(x=>!core.includes(x)), n=R.length;
assert.equal(U.size,678);assert.equal(core.length,614);assert.equal(n,64);
assert(C.every(x=>!U.has(x)));assert(core.every(x=>R.every(y=>!cf(x,y))));
const adj=R.map((x,i)=>R.map((y,j)=>i!==j&&cf(x,y)?j:-1).filter(j=>j>=0));
const b=R.map((_,i)=>1n<<BigInt(i)), masks=adj.map(z=>z.reduce((v,j)=>v|b[j],0n));
const memo=new Map(),components=[];
function reach(mask,first){
 let seen=b[first], todo=seen;
 while(todo){let next=0n;for(let i=0;i<n;i++)if(todo&b[i])next|=masks[i];todo=next&mask&~seen;seen|=todo;}
 return seen;
}
const full=(1n<<BigInt(n))-1n;
for(let m=full;m;){
 let v=0;while(!(m&b[v]))v++;const c=reach(m,v);
 components.push(c.toString(2).replaceAll("0","").length);m^=c;
}
function count(mask){
 if(!mask)return [0,1n];
 if(memo.has(mask))return memo.get(mask);
 let v=0;while(!(mask&b[v]))v++;const conn=reach(mask,v);
 let z;
 if(conn!==mask){const a=count(conn),b0=count(mask^conn);z=[a[0]+b0[0],a[1]*b0[1]];}
 else{
  let best=-1;
  for(let i=0;i<n;i++)if(mask&b[i]){const d=(masks[i]&mask).toString(2).replaceAll("0","").length;if(d>best){best=d;v=i;}}
  const a=count(mask^b[v]),b0=count(mask&~(b[v]|masks[v]));
  z=a[0]>b0[0]+1?a:a[0]<b0[0]+1?[b0[0]+1,b0[1]]:[a[0],a[1]+b0[1]];
 }
 memo.set(mask,z);return z;
}
function matching(adj,rightN,ok,strict){
 const left=new Int32Array(adj.length).fill(-1),right=new Int32Array(rightN).fill(-1),seen=new Int32Array(rightN);
 let count=0,it=0,live=0;
 for(let a=0;a<adj.length;a++)if(ok[a]){
  live++;for(const b of adj[a])if(right[b]<0){right[b]=a;left[a]=b;count++;break;}
 }
 const aug=a=>{for(const b of adj[a])if(seen[b]!==it){seen[b]=it;const j=right[b];if(j<0||aug(j)){right[b]=a;left[a]=b;return true;}}return false;};
 for(let a=0;a<adj.length;a++)if(ok[a]&&left[a]<0){it++;if(aug(a))count++;}
 let isStrict=false;
 if(strict&&count===live){
  const L=new Uint8Array(adj.length),V=new Uint8Array(rightN),queue=[],back=Array.from({length:rightN},()=>[]);
  for(let a=0;a<adj.length;a++)if(ok[a])for(const b of adj[a])if(left[a]!==b)back[b].push(a);
  for(let b=0;b<rightN;b++)if(right[b]<0){queue.push(b);V[b]=1;}
  let visits=0;
  for(let k=0;k<queue.length;k++)for(const a of back[queue[k]])if(!L[a]){L[a]=1;visits++;const b=left[a];if(!V[b]){V[b]=1;queue.push(b);}}
  isStrict=visits===live;
 }
 return {count,live,isStrict,alpha:live+rightN-count};
}
const [mis,ways]=count(full);
const color=new Int8Array(n).fill(-1);
for(let i=0;i<n;i++)if(color[i]<0){
 color[i]=0;const q=[i];for(let k=0;k<q.length;k++)for(const j of adj[q[k]]){
  if(color[j]<0){color[j]=1-color[q[k]];q.push(j);}
  else assert.equal(color[j],1-color[q[k]]);
 }
}
const check=matching(adj,n,Uint8Array.from(color,x=>x===0),false);
assert.equal(n-check.count,mis);assert.equal(mis,32);assert.equal(ways,125568n);
const crosses=C.map(x=>core.map((y,j)=>cf(x,y)?j:-1).filter(j=>j>=0));
const allow=R.map(x=>Uint8Array.from(C,y=>cf(x,y)?0:1));
const empty=matching(crosses,core.length,Uint8Array.from(C,()=>1),false).alpha;
const single=Math.max(...allow.map(x=>matching(crosses,core.length,x,false).alpha+1));
let pairs=0,nonstrict=0,peakPair=0,triples=0;
const bad=R.map(()=>new Set());
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!adj[i].includes(j)){
 pairs++;const ok=Uint8Array.from(allow[i],(x,k)=>x&allow[j][k]),m=matching(crosses,core.length,ok,true);
 if(!m.isStrict){nonstrict++;bad[i].add(j);peakPair=Math.max(peakPair,m.alpha+2);}
}
for(let i=0;i<n;i++)for(const j of bad[i])for(const k of bad[j])if(bad[i].has(k)){
 triples++;const ok=Uint8Array.from(allow[i],(x,z)=>x&allow[j][z]&allow[k][z]);assert(matching(crosses,core.length,ok,true).isStrict);
}
assert.deepEqual([empty,single,pairs,nonstrict,peakPair,triples],[643,632,1956,100,621,210]);
console.log(JSON.stringify({union:U.size,core:core.length,residual:n,conflicts:adj.flat().length/2,components,mis,ways:ways.toString(),empty,single,pairs,nonstrict,peakPair,triples}));
if(process.env.EMIT_CORE)fs.writeFileSync(process.env.EMIT_CORE,core.map(x=>x.toString(16).padStart(8,"0")).join("\n")+"\n");
