'use strict';
const prime=n=>n>=2&&!Array.from({length:Math.max(0,Math.floor(Math.sqrt(n))-1)},(_,i)=>i+2).some(i=>!(n%i));
function rpow(n,l){let r=0;while(n%l===0){n/=l;r++}return n===1?r:0}
function valuation(n,l){let r=0;while(n%l===0){n/=l;r++}return r}
let cases=0,signs=0,alt=0;
for(let a=3;a<=27;a+=2){const N=a-1,b=N/2,h=[1n];for(let k=1;k<=N;k++)h.push(h.at(-1)*BigInt(N-k+1)/BigInt(k));
 for(let m=2;m<=12;m++){const V=h.map(x=>x**BigInt(m));let G=V.reduce((z,x,k)=>z+(k%2?-x:x),0n);if((b%2?-G:G)<=0n)throw Error('Fourier alternating sign');alt++;
 let inc=prime(a)||!!rpow(N,2);for(let l=3;l<a;l+=2)if(prime(l)){let r=rpow(a-2,l);if(r&&r+valuation(m,l)<m)inc=true}
 if(!inc)continue;cases++;for(let z=0;z<2**b;z++){let L=V[b];for(let j=0;j<b;j++)L+=BigInt((z>>j&1)?-2:2)*V[j];if(!L)throw Error([a,m,z]);signs++}
 }}console.log('eligible multiplier/exponent pairs:',cases);console.log('normalized symmetric signed sums all nonzero:',signs);console.log('global alternating sign checks:',alt);
