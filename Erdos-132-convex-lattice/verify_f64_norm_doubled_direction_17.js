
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

// The chosen doubled norm residue and the line direction have been scaled to
// norm 1 and L=F4. The quotient representatives are just numerical labels.
const pi=x=>Math.min(...F4.map(y=>x^y));
const lines=F.filter(x=>pi(x)===x);
const omega=F4.find(x=>x!==0&&x!==1);
const M1=new Set(F8.map(pi)), Mw=new Set(F8.map(x=>pi(mul(omega,x))));
assert(M1.size===4 && Mw.size===4);
assert([...M1].filter(x=>Mw.has(x)).join(',')==='0');
const points=x=>F4.map(s=>x^s);
const noCross=(x,y)=>points(x).every(a=>points(y).every(b=>N(a^b)!==1));
const tokens=(x,w)=>points(x).filter(a=>a<(a^w));
function incompatible(x,y,w) {
  const z=x^y;
  // Both cross hues must be monochrome and the two directions must be
  // F8-independent. This is exactly the planar rectangle obstruction.
  return !F8.includes(mul(z,pow(w,62)))&&N(z)!==1&&N(z^w)!==1;
}
let count=0;
for(let i=0;i<lines.length;i++) for(let j=i+1;j<lines.length;j++)
for(let k=j+1;k<lines.length;k++) {
  const A=lines[i],B=lines[j],C=lines[k];
  if(!noCross(A,B)||!noCross(A,C)||!noCross(B,C)) continue;
  count++;
  const w=M1.has(pi(A^B))?omega:1;
  assert(!F8.map(x=>pi(mul(w,x))).includes(pi(A^B)));
  const As=tokens(A,w),Bs=tokens(B,w),Cs=tokens(C,w);
  assert(As.every(x=>Bs.every(y=>incompatible(x,y,w))));
  assert(Cs.every(z=>As.some(x=>incompatible(z,x,w))&&Bs.some(y=>incompatible(z,y,w))));
}
assert(count===96);
console.log('96 triples checked: every three cross-unit-free parallel full lines force a two-color incompatibility triangle');
