"use strict";
const assert=require("node:assert/strict");
const F=Array.from({length:256},(_,i)=>i);
function mul(x,y){let z=0;for(;y;y>>=1){if(y&1)z^=x;x<<=1;if(x&256)x^=0x11b;}return z;}
function pow(x,n){let z=1;for(;n;n>>=1){if(n&1)z=mul(z,x);x=mul(x,x);}return z;}
const C=F.filter(x=>pow(x,17)===1);
assert.deepEqual(C,[1,8,29,47,53,54,57,64,74,99,102,171,179,194,211,232,239]);
const B=[1,8,29,47,53,54,64,194,211];
assert(B.every(x=>C.includes(x)));
const coord=[0];
for(let i=1;i<9;i++)coord.push(...coord.map(x=>x^B[i]^B[0]));
assert.equal(new Set(coord).size,256);
const ix=Array(256);
coord.forEach((x,i)=>ix[x]=i);

const exponents=new Map();
for(let j=0,x=1;j<17;j++,x=mul(x,8))exponents.set(x,j);
assert.equal(exponents.size,17);
assert(C.every(x=>exponents.has(x)));
const H=new Set();
for(let i=0,x=1;i<8;i++,x=2*x%17)H.add(x);
assert(H.has(16)&&H.size===8);
let first=0;
for(let i=0;i<9;i++)for(let j=0;j<i;j++)if(H.has((exponents.get(B[i])-exponents.get(B[j])+17)%17))first++;
assert.equal(first,18);
assert(28*18<8*68);

const directions=[];
for(let i=1;i<17;i++)for(let j=0;j<i;j++)directions.push(ix[C[i]^C[j]]);
assert.equal(new Set(directions).size,136);
const pair=[];
for(let i=0;i<8;i++)for(let j=0;j<i;j++)pair.push([i,j]);
const info=[1,2,4,8,16,32,64,128,...pair.map(([i,j])=>(1<<i)|(1<<j))];
assert(info.every(x=>directions.includes(x)));

function bit(L,H,i){return i<32?(L>>>i&1):(H>>>(i-32)&1);}
function rowcoef(L,H,a,i,j,k){return bit(L,H,i)^bit(L,H,j)^bit(L,H,8+k)^a;}
function evalForm(x,L,H,a){
 let s=a;
 for(let i=0;i<8;i++)if(x>>>i&1)s^=bit(L,H,i)^a;
 for(let k=0;k<28;k++){const [i,j]=pair[k];if((x>>>i&1)&&(x>>>j&1))s^=rowcoef(L,H,a,i,j,k);}
 return s;
}
const word=Array.from({length:36},()=>new Uint32Array(5));
const offset=new Uint32Array(5);
for(let j=0;j<36;j++){
 const L=j<32?1<<j:0,H=j>=32?1<<(j-32):0;
 for(let k=0;k<36;k++)assert.equal(evalForm(info[k],L,H,0),+(k===j));
 for(let k=0;k<136;k++)if(evalForm(directions[k],L,H,0))word[j][k>>>5]^=1<<(k&31);
}
assert(info.every(v=>evalForm(v,0,0,1)===0));
for(let k=0;k<136;k++)if(evalForm(directions[k],0,0,1))offset[k>>>5]^=1<<(k&31);
const pop=x=>{x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return ((((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24);};
function checkedRank(L,H,a,wt){
 assert.equal(directions.reduce((s,v)=>s+evalForm(v,L,H,a),0),wt,"direct polynomial weight");
 const rows=Array(8).fill(0);
 for(let k=0;k<28;k++){
  const[i,j]=pair[k];
  if(rowcoef(L,H,a,i,j,k)){rows[i]|=1<<j;rows[j]|=1<<i;}
 }
 // Independent rank check via kernel cardinality.
 let kernel=0;
 for(let x=0;x<256;x++)if(rows.every(row=>(pop(row&x)&1)===0))kernel++;
 const rank=8-Math.log2(kernel);
 assert.equal(rank,2,"admissible rank >=4 survived");
 return rank;
}
let visited=0,min0=137,min1=137;
const h0={},h1={};
function rec(next,n,z0,z1,z2,z3,z4,L,H){
 visited++;
 const w0=pop(z0)+pop(z1)+pop(z2)+pop(z3)+pop(z4);
 const w1=pop(z0^offset[0])+pop(z1^offset[1])+pop(z2^offset[2])+pop(z3^offset[3])+pop(z4^offset[4]);
 if(w0)min0=Math.min(min0,w0);if(w1)min1=Math.min(min1,w1);
 if(w0>0&&w0<=28){const k=w0+":"+checkedRank(L,H,0,w0);h0[k]=(h0[k]??0)+1;}
 if(w1>0&&w1<=28){const k=w1+":"+checkedRank(L,H,1,w1);h1[k]=(h1[k]??0)+1;}
 if(n===7)return;
 for(let j=next;j<36;j++){
  const w=word[j];
  rec(j+1,n+1,z0^w[0],z1^w[1],z2^w[2],z3^w[3],z4^w[4],j<32?L|(1<<j):L,j>=32?H|(1<<(j-32)):H);
 }
}
rec(0,0,0,0,0,0,0,0,0);
assert.equal(visited,10739176);assert.equal(min0,24);assert.equal(min1,28);
assert.deepEqual(h0,{"24:2":147,"25:2":38,"27:2":503,"28:2":454});
assert.deepEqual(h1,{"28:2":227});
console.log(JSON.stringify({visited,balancedBasis:B,firstPairOrbit:first,min0,min1,intercept0:h0,intercept1:h1}));
