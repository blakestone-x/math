'use strict';
function assert(ok, message='assertion failed') { if (!ok) throw new Error(message); }
// The quotient F_2[Z]/(Z^6+Z+1), with binary polynomial coefficients.
function mul(x,y) {
  let r=0;
  while(y) {
    if(y&1) r^=x;
    y>>=1; x<<=1;
    if(x&64) x^=67;
  }
  return r;
}
function pow(x,n) {
  let r=1;
  while(n) {
    if(n&1) r=mul(r,x);
    n>>=1; x=mul(x,x);
  }
  return r;
}
const F=Array.from({length:64},(_,i)=>i);
for(const x of F.slice(1)) assert(mul(x,pow(x,62))===1,'field inverse');
const F4=F.filter(x=>pow(x,4)===x), F8=F.filter(x=>pow(x,8)===x);
assert(F4.length===4 && F8.length===8);
const N=x=>pow(x,9);
const z=F.find(x=>N(x)===1 && pow(x,3)!==1);
assert(z!==undefined && pow(z,3)!==1 && F4.includes(pow(z,3)));
function coordinate_table(v) {
  const b=[v,mul(v,z),mul(v,pow(z,2))], table=Array(64).fill(null);
  for(const i of F4) for(const j of F4) for(const k of F4) {
    const x=mul(i,b[0])^mul(j,b[1])^mul(k,b[2]);
    assert(table[x]===null,'basis');
    table[x]=[i,j,k];
  }
  return table;
}
for(const r of F8.slice(1)) {
  const v=F.find(x=>N(x)===r);
  assert(v!==undefined);
  const t=coordinate_table(v), fibre=F.filter(x=>N(x)===r);
  assert(fibre.length===9);
  for(const x of F) for(const y of F) {
    const h=t[x].reduce((d,xi,i)=>d+Number(xi!==t[y][i]),0);
    assert((N(x^y)===r)===(h===1),'Hamming graph');
  }
  const independent=F.filter(x=>t[x][2]===(t[x][0]^t[x][1]));
  assert(independent.length===16);
  assert(independent.every((x,i)=>independent.slice(i+1).every(y=>N(x^y)!==r)));
}
for(const x of F.slice(1)) for(const y of F.slice(1)) {
  const p=mul(x,pow(y,8))^mul(pow(x,8),y);
  const v=mul(y,pow(x,62));
  assert((N(x^y)^N(x)^N(y))===p,'polarization');
  assert((p===0)===F8.includes(v),'relative norm polar rank');
}
console.log('F64 field and subfields verified; all seven norm graphs are H(3,4), with independent sets of size 16');
