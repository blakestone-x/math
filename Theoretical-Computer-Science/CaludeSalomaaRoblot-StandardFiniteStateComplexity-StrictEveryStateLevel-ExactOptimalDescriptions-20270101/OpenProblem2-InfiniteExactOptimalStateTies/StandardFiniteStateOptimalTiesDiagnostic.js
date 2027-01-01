"use strict";
function assert(x,m){if(!x)throw Error(m)}
const primes=[11n,5n,11n,11n,5n,7n,5n,13n,11n,5n], residues=[10n,2n,8n,10n,2n,5n,2n,5n,6n,2n];
function H(s){let v=4n*BigInt(s);for(let j=2;j<=s;j++)v+=2n*BigInt(j.toString(2).length);return v}
function Lof(t){let u=12n+5005n*t;return [u,88n*u*u+10n*u-1n]}
let checks=0,first;
for(let t=0n;t<256n;t++){
 let [u,L]=Lof(t),M=2n*L*L,b=L+4n+22n*u,q=4n*L+11n-2n*b;
 for(let d=1n;d<=10n;d++){
  let p=primes[Number(d-1n)],a=(8n*L*d+d*d-8n)%p;
  assert(a===residues[Number(d-1n)]&&5005n%p===0n,"CRT residue");
  for(let j=0n;j<p;j++)assert(j*j%p!==a,"quadratic nonresidue");checks++;
 }
 assert(88n*L+113n===(5n+88n*u)**2n,"d11 square");
 assert(b*q===M+1n&&q>0n,"factor");
 assert(L>=12791n&&M-23n*L>=L*L&&L>23n*30n&&L>23n*15n*30n,"rounding bounds");
 let one=H(1)+2n*(L+b)+2n*L+q,two=H(2)+2n*(2n*L+1n)+4n*L+1n;
 assert(one===two&&one===8n*L+15n,"tie");
 assert(L*2n*L===M&&L*2n*L+1n===M+1n,"compressed output");
 if(t===0n)first={L:String(L),zeroRun:String(M),oneRun:String(M+1n),oneLabel:String(b),oneRepeat:String(q),wordLength:String(2n*M+1n),cost:String(one)};
}
console.log(JSON.stringify({status:"PASS",crtNonresidueChecks:checks,familyInstances:256,first},null,2));