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
let w = seed[0];
for (let m = 0; m < 2 ** basis.length; m++) {
  if (m) w = (w ^ basis[31 - Math.clz32(m & -m)]) >>> 0;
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


const B=7,n=candidates.length, first=Array(B+1).fill(n);
const counts=Array(B+2).fill(0),neutral=[],seenBySize=[];
for(let i=n-1;i>=0;i--)first[candidates[i][1].length]=i;
const used=new Uint8Array(seed.length), hits=new Uint8Array(n), touched=new Int32Array(n), stack=[];
let occupied=0;
function add(x){for(const t of x) if(!used[t]++)occupied++;}
function remove(x){for(const t of x) if(!--used[t])occupied--;}
function count(){
 const depth=stack.length;counts[depth]++;
 if(depth>occupied)throw Error("Improvement: "+JSON.stringify({words:stack.map(i=>candidates[i][0].toString(16))}));
 if(depth===B)neutral.push(stack.map(i=>candidates[i][0]));
}
function collect(list){
 for(let a=0;a<list.length;a++){
  const j=list[a],[v,b]=candidates[j];
  add(b);assert(occupied<=B);
  stack.push(j);count();
  const r=[],limit=B-occupied;
  for(let i=a+1;i<list.length;i++){
   const k=list[i],[w,c]=candidates[k];
   let d=0;for(const t of c)if(!used[t]&&++d>limit)break;
   if(d<=limit&&pc(v^w)>=12)r.push(k);
  }
  if(r.length)collect(r);
  stack.pop();remove(b);
 }
}
const groups=new Map();
for(let i=0;i<n;i++){
 const key=candidates[i][1].join(",");
 if(!groups.has(key))groups.set(key,[]);
 groups.get(key).push(i);
}
for(let i=0;i<n;i++){
 const [v,b]=candidates[i],rem=B-b.length,later=[];
 if(!rem){
  for(let m=1;m<1<<B;m++){
   const u=b.filter((_,k)=>m&(1<<k));
   for(const j of groups.get(u.join(","))||[])if(j>i&&pc(v^candidates[j][0])>=12)later.push(j);
  }
 }else{
  let a=n;for(let d=rem;d>=1;d--)a=Math.min(a,first[d]);
  for(let j=Math.max(i+1,a);j<n;j++)if(pc(v^candidates[j][0])>=12)later.push(j);
  let nt=0;
  for(const r of b)for(const j of pos[r]){
   if(j>=a)break;
   if(j>i&&!hits[j]++)touched[nt++]=j;
  }
  for(let z=0;z<nt;z++){
   const j=touched[z], [w,c]=candidates[j];
   if(c.length-hits[j]<=rem&&pc(v^w)>=12)later.push(j);
   hits[j]=0;
  }
 }
 add(b);stack.push(i);count();
 collect(later);
 stack.pop();remove(b);
 if(i+1===n||candidates[i+1][1].length!==b.length)seenBySize.push({i,counts:counts.slice()});
}
assert.deepEqual(blockers,[0,6,171,978,4065,10892,21196,30137]);
assert.deepEqual(counts,[0,67445,7823091,27552020,12016747,891855,16166,85,0]);
assert.equal(neutral.length,85);
console.log(JSON.stringify({blockers,counts,neutral:neutral.length,seenBySize}));
