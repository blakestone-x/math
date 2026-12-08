"use strict";
function stats(w){
 let a=0,b=0,ones=0,twos=w.filter(x=>x===2).length,M=twos+1,L=twos;
 for(const x of w){
  if(x===1){a=1+a+b;ones++;M+=twos+1;L=Math.max(L,ones+twos);}
  else{b=1+a+b;twos--;}
 }
 return {D:1+a+b,M,L,score:1+a+b-M+L};
}
function alt(n,start){return Array.from({length:n},(_,i)=>(start+i-1)%2+1);}
const expect=[0,1,2,4,8,14,26,44,77,128];
for(let n=1;n<=9;n++){
 let best=-Infinity,cnt=0;
 for(let s=0;s<1<<n;s++){
  const w=Array.from({length:n},(_,i)=>1+(s>>i&1)),x=stats(w).score;
  if(x>best){best=x;cnt=1;}else if(x===best)cnt++;
 }
 const a=stats(alt(n,1)).score,b=stats(alt(n,2)).score;
 if(best!==expect[n]||Math.max(a,b)!==best)throw Error("finite maxima "+n);
 if(n>=4&&cnt!==(n%2?2:1))throw Error("finite winning word count "+n);
 console.log({n,best,winningBinaryWords:cnt});
}
