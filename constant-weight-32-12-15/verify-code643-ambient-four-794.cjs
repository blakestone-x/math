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

const arr=Uint32Array.from(seed);
let rand=0x93cdab37|0;
for(let i=arr.length-1;i>0;--i){
 rand^=rand<<13;rand^=rand>>>17;rand^=rand<<5;
 const j=(rand>>>0)%(i+1);
 const tmp=arr[i];arr[i]=arr[j];arr[j]=tmp;
}
function test(x){
 let a=0;
 for(let i=0;i<643;i++)if(pc(x^arr[i])<12&&++a>=5)return false;
 return true;
}
const total=Array.from({length:2},()=>[0,0,0,0,0]),orig=new Set(seed);
const cand=[];
let checked=0;
const hi0=Number(process.env.MIN??0),hi1=Number(process.env.MAX??256),univ=1<<24;
for(let bank=hi0;bank<hi1;bank++){
 const k=15-pc(bank),upper=bank<<24;
 for(let lo=(1<<k)-1;lo<univ;){
  const w=(upper|lo)>>>0;
  const t=lo&-lo,z=lo+t;
  lo=z|((z^lo)>>>(33-Math.clz32(t)));
  checked++;
  if(!test(w)||orig.has(w))continue;
  let h=(w^seed[0])>>>0;
  while(h){
   const p=pivot[31-Math.clz32(h)];
   if(!p)break;
   h=(h^p)>>>0;
  }
  const b=[];
  for(let i=0;i<643;i++)if(pc(w^seed[i])<12)b.push(i);
  assert(b.length<=4);
  total[h?0:1][b.length]++;
  cand.push([w,b,!h]);
 }
 if(bank%16===15||bank===hi1-1)console.log(JSON.stringify({bank,checked,total}));
}
if(hi0===0&&hi1===256){
 assert.equal(checked,565722720);
 const cnt=Array.from({length:2},()=>[0,0,0,0,0,0]);
 function visit(start,put,union,outer){
  for(let j=start;j<cand.length;j++){
   const [w,b,h]=cand[j];
   if(put.some(x=>pc(x^w)<12))continue;
   const u=new Set(union);for(const x of b)u.add(x);
   if(u.size>4)continue;
   const d=put.length+1, out=outer||!h;cnt[out?1:0][d]++;
   if(d>u.size)throw Error("gain "+JSON.stringify({words:[...put,w],blockers:[...u]}));
   if(d<5)visit(j+1,[...put,w],u,out);
  }
 }
 visit(0,[],[],false);
 assert.deepEqual(total,[[0,1,29,140,615],[0,6,171,978,4065]]);
 assert.deepEqual(cnt,[[0,5220,22714,3327,31,0],[0,785,7909,2642,65,0]]);
 console.log(JSON.stringify({checked,total,cnt}));
}

