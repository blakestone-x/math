'use strict';
let samples=0, ranges=0, values=0;
let rng=7349;const rand=n=>{rng=(Math.imul(1664525,rng)+1013904223)>>>0;return rng%n};
for(let h=2;h<=10;h++) for(let mode=0;mode<5;mode++){
  const n=128*h+rand(20), B=new Set();
  if(mode===0){for(let i=1;i<=h;i++) B.add(2*i-1);}
  else if(mode===1){for(let i=1;i<=h;i++) B.add((n>>1)+i);}
  else if(mode===2){for(let i=1;i<=h;i++) B.add(n-2*i+1);}
  else if(mode===3){for(let i=1;i<=h;i++) B.add(32*h+i);}
  else while(B.size<h) B.add(1+rand(n));
  const A=Array.from({length:n},(_,i)=>i+1).filter(i=>!B.has(i)),m=A.length;
  const qs=[2,3,31*h,32*h-1,32*h,32*h+1,Math.floor(m/2)], max=qs.at(-1);
  const dp=Array(max+1).fill(0n);dp[0]=1n;
  A.forEach((x,j)=>{const bx=BigInt(x);for(let k=Math.min(j+1,max);k>0;k--) dp[k]|=dp[k-1]<<bx;});
  const pref=[0]; for(const x of A) pref.push(pref.at(-1)+x);
  for(const q of new Set(qs)){
    const lo=pref[q]+66*h,hi=pref[m]-pref[m-q]-66*h;
    if(hi<lo) continue;
    const span=hi-lo+1,mask=(1n<<BigInt(span))-1n;
    if(((dp[q]>>BigInt(lo))&mask)!==mask) throw Error([h,n,mode,q,lo,hi]);
    ranges++;values+=span;
  }
  samples++;
}
console.log({samples,ranges,values});