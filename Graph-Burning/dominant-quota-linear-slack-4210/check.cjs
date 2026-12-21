'use strict';
const A=b=>{if(!b)throw Error('assert')};
let ext=0,swap=0;
for(let c=2;c<=4;c++){
 const ell=256*c*c;
 for(let profile=1;profile<=6;profile++){
  const h=profile,n=512*c*(h+4*ell*c+4)+16*c*(profile%2),W=Math.floor(n/(16*c)),lo=Math.floor((n-W)/2)+1,p2=2*lo+W-1;
  const holes=Array.from({length:h},(_,i)=>lo+i*11),blocked=new Set(holes);let g=Math.floor(p2/2)-ell*(c-1);
  const G=Array.from({length:c-1},()=>Array.from({length:2*ell},()=>{while(blocked.has(g))g++;blocked.add(g);return g++}));
  const q=12*ell,s=3n*BigInt(ell)*BigInt(n);
  for(let mask=1;mask<1<<(c-1);mask++){
   const select=G.filter((_,i)=>mask>>i&1),u=2*ell*select.length,qS=q*select.length,v=qS-u;
   const N=BigInt(n),S=s*BigInt(select.length),U=BigInt(u)*N,low=k=>BigInt(k)*(BigInt(k)+1n)/2n,high=k=>BigInt(k)*(N+1n)-low(k);
   A(qS<lo&&n-qS+1>=lo+W);A(S>=low(qS)+U&&S<=high(qS)-U);
   const R=S-select.flat().reduce((z,x)=>z+BigInt(x),0n);A(R>=low(v)&&R<=high(v));ext++;
  }
  for(const guards of G){
   let err=BigInt((profile%2?1:-1)*2*c*n),rest=err,corr=0n;
   const M=Math.floor(W/4);
   for(let j=0;j<guards.length;j+=2){
    const delta=Number(rest>BigInt(M)?BigInt(M):rest<-BigInt(M)?-BigInt(M):rest);rest-=BigInt(delta);
    const target=guards[j]+guards[j+1]+delta;
    let x=Math.max(lo,target-(lo+W-1)),y=target-x;
    for(;x<y&&(blocked.has(x)||blocked.has(y));x++,y--){}
    A(x<y&&x>=lo&&y<lo+W);blocked.add(x);blocked.add(y);corr+=BigInt(x+y-guards[j]-guards[j+1]);swap++;
   }
   A(!rest&&corr===err);
  }
 }
}
console.log({ext,swap});
