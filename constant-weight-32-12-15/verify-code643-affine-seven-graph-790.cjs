"use strict";
const assert=require("node:assert/strict");
const fs=require("node:fs"),crypto=require("node:crypto");
const input=fs.readFileSync(process.argv[2]||"code643.txt");
assert.equal(crypto.createHash("sha256").update(input).digest("hex"),"2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522");
const seed=input.toString("ascii").trim().split(/\s+/).map(s => {
  assert.match(s, /^[0-9a-f]{8}$/i);
  return parseInt(s, 16) >>> 0;
});
function pc(x) {
  x -= (x >>> 1) & 0x55555555;
  x = (x & 0x33333333) + ((x >>> 2) & 0x33333333);
  return Math.imul((x + (x >>> 4)) & 0x0f0f0f0f, 0x01010101) >>> 24;
}
assert.equal(seed.length, 643);
for (let i = 0; i < seed.length; i++) {
  assert.equal(pc(seed[i]), 15);
  for (let j = 0; j < i; j++) assert(pc(seed[i] ^ seed[j]) >= 12);
}
const pivot = new Uint32Array(32), basis = [];
for (const w of seed) {
  let y = (w ^ seed[0]) >>> 0;
  while (y) {
    const p = 31 - Math.clz32(y);
    if (pivot[p]) y = (y ^ pivot[p]) >>> 0;
    else { pivot[p] = y; basis.push(y); break; }
  }
}
assert.equal(basis.length, 20);
const old = new Set(seed), candidates = [], blockers = Array(8).fill(0);
let layer = 0;
const words = [seed[0]]; for(const x of basis){const n=words.length;for(let j=0;j<n;j++)words.push((x^words[j])>>>0);}
for (const w of words) {
  if (pc(w) !== 15) continue;
  layer++;
  if (old.has(w)) continue;
  const b = [];
  for (let i = 0; i < seed.length; i++) {
    if (pc(w ^ seed[i]) < 12) b.push(i);
    if (b.length > 7) break;
  }
  if (b.length <= 7) {
    candidates.push([w, b]);
    blockers[b.length]++;
  }
}
assert.equal(layer, 285139);
assert.deepEqual(blockers.slice(0,6), [0, 6, 171, 978, 4065, 10892]);
candidates.sort((a, b) => b[1].length - a[1].length || a[0] - b[0]);
const pos = Array.from({length: seed.length}, () => []);
for (let i = 0; i < candidates.length; i++) {
  for (const b of candidates[i][1]) pos[b].push(i);
}



const B=7,n=candidates.length,first=Array(B+1).fill(n),adj=Array.from({length:n},()=>[]);
for(let i=n-1;i>=0;i--)first[candidates[i][1].length]=i;
const touched=new Int32Array(n),hits=new Uint8Array(n),groups=new Map();
for(let i=0;i<n;i++){const k=candidates[i][1].join(",");if(!groups.has(k))groups.set(k,[]);groups.get(k).push(i);}
let edges=0;
function addEdge(i,j){adj[i].push(j);adj[j].push(i);edges++;}
for(let i=0;i<n;i++){
 const [v,b]=candidates[i],rem=B-b.length;
 if(!rem){
  for(let m=1;m<1<<B;m++){
   const key=b.filter((_,j)=>m&(1<<j)).join(",");
   for(const j of groups.get(key)||[])if(j>i&&pc(v^candidates[j][0])>=12)addEdge(i,j);
  }
 }else{
  let a=n;for(let d=rem;d>=1;d--)a=Math.min(a,first[d]);
  for(let j=Math.max(i+1,a);j<n;j++)if(pc(v^candidates[j][0])>=12)addEdge(i,j);
  let nt=0;
  for(const r of b)for(const j of pos[r]){
   if(j>=a)break;
   if(j>i&&!hits[j]++)touched[nt++]=j;
  }
  for(let z=0;z<nt;z++){
   const j=touched[z],[w,c]=candidates[j];
   if(c.length-hits[j]<=rem&&pc(v^w)>=12)addEdge(i,j);
   hits[j]=0;
  }
 }
}
assert.equal(edges,7823091);
for(const list of adj)list.sort((a,b)=>a-b);
console.log(JSON.stringify({edges,blockers}));
const used=new Uint8Array(seed.length),positions=Array.from({length:B+1},()=>new Int32Array(n));
let unionSize=0;
const counts=Array(B+2).fill(0);
function add(b){for(const x of b)if(!used[x]++)unionSize++;}
function remove(b){for(const x of b)if(!--used[x])unionSize--;}
function fits(b){let r=B-unionSize;for(const x of b)if(!used[x]&&--r<0)return false;return true;}
function run(list,d){
 const marks=positions[d];
 const len=list.length;
 for(let k=0;k<len;k++)marks[list[k]]=k+1;
 for(let k=0;k<len;k++){
  const ix=list[k],b=candidates[ix][1];
  add(b);assert(unionSize<=B);assert(d<=unionSize);
  counts[d]++;
  const next=[],minPos=k+1,nb=adj[ix];
  if(nb.length<len-k-1){
   for(const j of nb)if(marks[j]>minPos&&fits(candidates[j][1]))next.push(j);
  }else{
   const v=candidates[ix][0];
   for(let k1=k+1;k1<len;k1++){
    const q=list[k1],[w,c]=candidates[q];
    if(fits(c)&&pc(v^w)>=12)next.push(q);
   }
  }
  if(next.length)run(next,d+1);
  remove(b);
 }
 for(let k=0;k<len;k++)marks[list[k]]=0;
}
for(let i=0;i<n;i++){
 const b=candidates[i][1];add(b);
 assert(b.length);
 counts[1]++;
 const nb=adj[i],list=[];
 for(const j of nb){if(j>i)list.push(j);}
 if(list.length)run(list,2);
 remove(b);
}
assert.deepEqual(counts,[0,67445,7823091,27552020,12016747,891855,16166,85,0]);
console.log(JSON.stringify({blockers,counts}));

