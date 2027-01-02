/*
 Exact finite diagnostic for the degree-two single-minimal-copy
 residue-excess jet. Arithmetic is F_2(c,A0), with E=F(z), z^2=A0.
 Polynomial coordinates (not floating-point values): a monomial c^i A0^j
 encoded as 256*i+j; all additions XOR sets. Fraction-free row operations
 preserve linear span over F. Common-monomial normalization divides only
 by nonzero elements of F. No external dependencies.
 Run: node check_jet.js
*/
"use strict";
const assert = (ok,msg) => {if (!ok) throw new Error(msg)};
const mon=(i,j)=>256*i+j, one=new Set([0]),
      C=new Set([mon(1,0)]), A0=new Set([mon(0,1)]);
let maxExponent=0;
function add(x,y){
  const z=new Set(x);
  for(const t of y){if(z.has(t))z.delete(t);else z.add(t)}
  return z;
}
function mul(x,y){
  const z=new Set();
  for(const s of x)for(const t of y){
    assert((s&255)+(t&255)<256,"monomial exponent packing overflow");
    const u=s+t; maxExponent=Math.max(maxExponent,u);
    if(z.has(u))z.delete(u);else z.add(u);
  }
  return z;
}
const mons=[];
for(let d=0;d<=2;d++)for(let i=0;i<=d;i++)
  for(let j=0;j<=d-i;j++)mons.push([i,j,d-i-j]);
const idx=(i,j,k)=>mons.findIndex(x=>x[0]===i&&x[1]===j&&x[2]===k);
const D=10*2*4, zeroV=()=>Array.from({length:D},()=>new Set());
const index=(m,z,i,j)=>(m*2+z)*4+2*i+j;
function unit(m,z,i,j,p=one){
  const v=zeroV();v[index(m,z,i,j)]=p;return v;
}
const va=(a,b)=>a.map((x,i)=>add(x,b[i]));
const scale=(a,c)=>a.map(x=>mul(x,c));
function vm(a,b){
  const c=zeroV();
  for(let i=0;i<D;i++)if(a[i].size){
    const mi=Math.floor(i/8),zi=Math.floor(i/4)%2,
          ri=Math.floor(i/2)%2,ci=i%2;
    for(let j=0;j<D;j++)if(b[j].size&&Math.floor(j/2)%2===ci){
      const mj=Math.floor(j/8),zj=Math.floor(j/4)%2,cj=j%2;
      const m=mons[mi].map((a,k)=>a+mons[mj][k]);
      if(m.reduce((a,b)=>a+b)>2)continue;
      const mz=idx(...m),zz=(zi+zj)%2;
      let p=mul(a[i],b[j]);if(zi+zj===2)p=mul(p,A0);
      const k=index(mz,zz,ri,cj);c[k]=add(c[k],p);
    }
  }
  return c;
}
function norm(v){
  const non=v.filter(x=>x.size);if(!non.length)return v;
  let minI=999,minJ=999;
  for(const x of non)for(const t of x){
    minI=Math.min(minI,t>>8);minJ=Math.min(minJ,t&255);
  }
  const s=mon(minI,minJ);
  return s?v.map(x=>new Set([...x].map(t=>t-s))):v;
}
const I=va(unit(0,0,0,0),unit(0,0,1,1)),
      zi=va(unit(0,1,0,0),unit(0,1,1,1));
const t=idx(1,0,0),u=idx(0,1,0),s=idx(0,0,1),
      ts=idx(1,0,1),us=idx(0,1,1);
const x=va(va(unit(0,0,0,1,C),unit(0,0,1,0)),
           va(unit(u,0,0,1),unit(t,0,1,1)));
const y=unit(s,0,0,0), a=va(zi,unit(ts,0,0,0));
// c times separator, no denominators:
function separator(v){
  let out=mul(C,v[index(0,1,0,0)]);
  out=add(out,v[index(s,0,0,1)]);
  out=add(out,mul(C,v[index(us,0,0,1)]));
  out=add(out,mul(mul(C,C),v[index(us,0,1,0)]));
  out=add(out,mul(C,v[index(ts,0,0,0)]));
  out=add(out,mul(C,v[index(ts,0,1,1)]));
  return out;
}
let rows=[],queue=[];
function reduce(v){
  for(let j=0;j<D;j++)if(v[j].size&&rows[j]){
    const r=rows[j];
    v=norm(va(scale(v,r[j]),scale(r,v[j])));
  }
  return v;
}
function push(v,keep=true){
  v=reduce(v);
  const i=v.findIndex(x=>x.size);
  if(i<0)return false;
  v=norm(v);rows[i]=v;if(keep)queue.push(v);
  return true;
}
push(I);let processed=0,closureProducts=0;
while(queue.length){
  const v=queue.shift();processed++;
  for(const g of [x,y,a]){closureProducts++;push(vm(v,g))}
}
const rank=rows.filter(Boolean).length;
assert(rank===40,"jet algebra rank");
for(const v of rows.filter(Boolean))assert(!separator(v).size,
  "human separator failed on algebra span");
assert(separator(zi).size===1&&separator(zi).has(mon(1,0)),
  "separator on zI incorrect");
for(let m=1;m<10;m++)for(let z=0;z<2;z++){
  const v=va(unit(m,z,0,0),unit(m,z,1,1));
  assert(!separator(v).size,"separator on scalar perturbation");
  push(v,false);
}
assert(!separator(I).size,"separator on scalar constant");
const rank2=rows.filter(Boolean).length;
assert(rank2===50,"augmented rank");
assert(push(zi,false),"zI unexpectedly in augmented span");
const rank3=rows.filter(Boolean).length;
assert(rank3===51,"strict rank jump");
const result={status:"PASS",ambientDimension:D,jetAlgebraRank:rank,
  augmentedRank:rank2,withZRank:rank3,processedBasisVectors:processed,
  closureProducts,scalarPerturbationChecks:18,maxPackedExponent:maxExponent,
  separator:"F-linear separator verified on generated span"};
console.log(JSON.stringify(result,null,2));

