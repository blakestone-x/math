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
assert.equal(seed[391], 0x91f6d109);
seed[391]=0x93f65109;
for (let i = 0; i < seed.length; i++) {
  assert.equal(pc(seed[i]), 15);
  for (let j = 0; j < i; j++) assert(pc(seed[i] ^ seed[j]) >= 12);
}
const pivot = new Uint32Array(32), basis = []; const budget=Number(process.env.BUDGET||6);assert([4,5,6].includes(budget));
for (const w of seed) {
  let y = (w ^ seed[0]) >>> 0;
  while (y) {
    const p = 31 - Math.clz32(y);
    if (pivot[p]) y = (y ^ pivot[p]) >>> 0;
    else { pivot[p] = y; basis.push(y); break; }
  }
}
assert.equal(basis.length, 21);
const old = new Set(seed), candidates = [], blockers = Array(budget+1).fill(0);
let layer = 0;
const words = [seed[0]]; for(const x of basis){const n=words.length;for(let j=0;j<n;j++)words.push((x^words[j])>>>0);}
for (const w of words) {
  if (pc(w) !== 15) continue;
  layer++;
  if (old.has(w)) continue;
  const b = [];
  for (let i = 0; i < seed.length; i++) {
    if (pc(w ^ seed[i]) < 12) b.push(i);
    if (b.length > budget) break;
  }
  if (b.length <= budget) {
    candidates.push([w, b]);
    blockers[b.length]++;
  }
}
console.log(JSON.stringify({rank:basis.length,layer}));

candidates.sort((a, b) => a[1].length - b[1].length || b[0] - a[0]);
const pos = Array.from({length: seed.length}, () => []);
for (let i = 0; i < candidates.length; i++) {
  for (const b of candidates[i][1]) pos[b].push(i);
}


const n = candidates.length, N=seed.length;
const mark = new Int32Array(n), pairhits=new Uint8Array(n), touched=[];
const occupied=new Uint8Array(N);
const counts=Array(budget+2).fill(0);
let unionCount=0;
function remove(b){for(let x of b)if(!--occupied[x])unionCount--;}
function add(b){for(let x of b)if(!occupied[x]++)unionCount++;}
function feasible(b){
 let rem=budget-unionCount;
 for(const x of b)if(!occupied[x]&&--rem<0)return false;
 return true;
}
function branch(ids,depth){
 for(let j=0;j<ids.length;j++){
  const i=ids[j], [word,b]=candidates[i];
  if(!feasible(b))continue;
  add(b); counts[depth]++;
  if(depth>unionCount)throw Error('Gain found at depth '+depth);
  const next=[];
  for(let k=j+1;k<ids.length;k++){
   const [w,c]=candidates[ids[k]];
   if(feasible(c)&&pc(w^word)>=12)next.push(ids[k]);
  }
  if(next.length)branch(next,depth+1);
  remove(b);
 }
}
const groups=new Map(), omitted=new Map();
function ins(map,k,j){if(!map.has(k))map.set(k,[]);map.get(k).push(j);}
for(let j=0;j<n;j++){
 const b=candidates[j][1];
 if(b.length===budget)ins(groups,b.join(","),j);
 if(b.length>=budget-1)for(let a=0;a<b.length;a++)ins(omitted,b.filter((_,i)=>i!==a).join(","),j);
}
for(let i=0;i<n;i++){
 const [word,b]=candidates[i], limit=budget-b.length;
 if(limit===0){
  add(b); counts[1]++;
  branch(groups.get(b.join(",")).filter(j=>j>i&&pc(word^candidates[j][0])>=12),2);
  remove(b);
  continue;
 }
 if(limit===1){
  const ids=[];
  const keys=[b.join(","),...b.map((_,t)=>b.filter((_,k)=>k!==t).join(","))];
  for(const key of keys) for(const j of omitted.get(key)||[])if(j>i&&mark[j]!==i+1){
   mark[j]=i+1;
   if(pc(word^candidates[j][0])>=12)ids.push(j);
  }
  add(b);counts[1]++;branch(ids,2);remove(b);
  continue;
 }
 const ids=[];
 let j=i+1;
 while(j<n&&candidates[j][1].length<=limit){
  if(pc(word^candidates[j][0])>=12)ids.push(j);
  j++;
 }
 const prefix=j;
 touched.length=0;
 for(const a of b){
  const posting=pos[a];
  let lo=0,hi=posting.length;
  while(lo<hi){const m=(lo+hi)>>>1;if(posting[m]<prefix)lo=m+1;else hi=m;}
  for(let k=lo;k<posting.length;k++){
   const j=posting[k];
   if(mark[j]!==i+1){mark[j]=i+1; pairhits[j]=0; touched.push(j);}
   pairhits[j]++;
  }
 }
 for(const j of touched){
  const [w,c]=candidates[j];
  if(c.length-pairhits[j]<=limit&&pc(word^w)>=12)ids.push(j);
 }
 add(b);counts[1]++;
 assert(b.length>0);
 branch(ids,2);
 remove(b);
}

const expectedBlockers=[0,6,156,905,3798,10407,20547];
const expected={4:[0,4865,19760,3093,25,0],5:[0,15272,192653,113503,5853,31,0],6:[0,35819,1314527,1987232,355740,8857,46,0]};
assert.deepEqual(blockers,expectedBlockers.slice(0,budget+1));assert.deepEqual(counts,expected[budget]);
console.log(JSON.stringify({blockers,counts}));

