'use strict';
// Exact union of prefix-below-pivot patterns for appending a maximum.
const P=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const argv=process.argv.slice(2);
const prepend=argv.includes('--prepend'), alt=argv.includes('--alt');
if(prepend)P.reverse();
const old=6617973188;
let sources=P.map((x,i)=>P.slice(0,i).filter(y=>y<x).reduce((s,y)=>s+2**(y-1),0));
sources=[...new Set(sources)].filter((m,i,a)=>!a.some(t=>t!==m && ((m&t)>>>0)===m)).sort((a,b)=>b-a);
const sourceBitwords=sources.map(m=>P.filter(y=>y<33 && m&(1<<(y-1))).map(y=>1<<(y-1)));
if(alt)for(const w of sourceBitwords)w.reverse();
const MAX=Math.max(...sourceBitwords.map(v=>v.length));
function pop(x){x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24;}
function binom(n,k){let z=1;for(let j=0;j<k;j++)z=z*(n-j)/(j+1);return k>n?0:z;}
function layer(k){
  const cap0=sourceBitwords.reduce((s,w)=>s+binom(w.length,k),0);
  let cap=2;while(cap<cap0*1.55)cap*=2;
  const lo=new Uint32Array(cap),mi=new Uint32Array(cap),hi=new Uint32Array(cap),cm=cap-1;
  let count=0,visits=0,prior=[],bits;
  function add(l,m,h){
    let hl=Math.imul(l^0x9e3779b9,0x85ebca6b)^Math.imul(m^0x9e3779b9,0xc2b2ae35)^Math.imul(h^0x9e3779b9,0x27d4eb2f);
    hl=Math.imul(hl^(hl>>>16),0x7feb352d);hl=Math.imul(hl^(hl>>>15),0x846ca68b);hl^=hl>>>16;
    let j=hl&cm;++l;
    while(lo[j]!==0){
      if(lo[j]===l && mi[j]===m && hi[j]===h)return;
      j=(j+1)&cm;
    }
    lo[j]=l;mi[j]=m;hi[j]=h;count++;
  }
  const B=2**30, MASK=B-1;
  function dfs(i,d,mask,l,m,h){
    if(d===k){
      for(let j=0;j<prior.length;j++)if((mask&prior[j])===mask)return;
      visits++;add(l,m,h);return;
    }
    const f=d+1, end=bits.length-k+d;
    for(;i<=end;i++){
      let b=bits[i],r=pop(mask&(b-1));
      if(alt)r=pop(mask)-r;
      let L=l*f+r, M=m*f+Math.floor(L/B), H=h*f+Math.floor(M/B);
      dfs(i+1,f,mask|b,L&MASK,M&MASK,H);
    }
  }
  for(let i=0;i<sources.length;i++){bits=sourceBitwords[i];dfs(0,0,0,0,0,0);prior.push(sources[i]);}
  return [count,visits];
}
let overlap=0,visits=0;
const expectA=[1,1,2,6,24,120,720,5039,39661,290814,1400748,3905910,7033095,9253701,9576861,8097398,5699827,3368228,1673537,696373,240400,67772,15225,2624,326,26,1];
const expectP=[1,1,2,6,24,120,720,5039,39689,292155,1406903,3902277,6988627,9171920,9491722,8035581,5666091,3354035,1668950,695266,240212,67752,15224,2624,326,26,1];
for(let k=0;k<=MAX;k++){const [a,b]=layer(k);if(a!==(prepend?expectP:expectA)[k])throw Error('Profile mismatch at '+k);overlap+=a;visits+=b;console.log(k,a,b);}
console.log('masks',visits,'overlap',overlap,prepend?'prepend score':'append score',2*old+1-overlap);
if(visits!==80216064)throw Error('Mismatch with independently certified labeled-subset union');
