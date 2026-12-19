"use strict";
// Finite exact checks for the chart lemma only; not a test of Haar integration.
let seed=24107111;
const rand=(m)=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%m};
const B=BigInt, abs=(x)=>x<0n?-x:x, min=(a,b)=>a<b?a:b;
const req=(q,m)=>{if(!q)throw new Error(m)};
let charts=0,deleted=0;
for(let d=3;d<=9;d++) for(let rep=0;rep<1500;rep++){
 const b=B(60+rand(9800));const k=d+2;let W=new Set();
 while(W.size<d)W.add(1+rand(Number(b)-1));
 W=[0n,...[...W].sort((x,y)=>x-y).map(B),b];
 const v=Array.from({length:d},()=>B(rand(401)-200));
 const u=[-v.reduce((z,x,i)=>z+(b-W[i+1])*x,0n),...v.map(x=>b*x),-v.reduce((z,x,i)=>z+W[i+1]*x,0n)];
 if(u.some(x=>!x))continue;
 const H=u.filter(x=>x>0n).reduce((a,c)=>a+c,0n); let i=0,F=0n,J=[];
 for(let a=0;a<k;a++)if(u[a]>u[i])i=a;
 for(let a=0;a<k;a++)for(let c=0;c<k;c++)if(u[a]>0n&&u[c]<0n){
  const f=min(u[a],-u[c])*abs(W[a]-W[c]);if(f>F){F=f;J=[a,c]}
 }
 let pow=1n;while(2n*pow*F<=b*H)pow*=2n; // t=1/pow.
 const j=abs(W[J[0]]-W[i])>=abs(W[J[1]]-W[i])?J[0]:J[1];
 const g=W.map(x=>(x-W[i])*pow), den=g.map(x=>b+abs(x));
 const Z=u.map((x,r)=>x*den[r]); // scaled z is Z/b.
 req(5n*abs(g[j])>den[j],"robust pivot");req(4n*abs(Z[j])>H*b,"second pivot size");
 req(Z[i]*B(k)>=H*b,"first pivot size");
 req(Z.every(x=>abs(x)<=B(1+2*k)*H*b),"normalized magnitude");
 for(let r=0;r<k;r++){
  let found=false; const loss=B(30*k*k);
  for(let a=0;a<k;a++)for(let c=a+1;c<k;c++)if(a!==r&&c!==r)
   if(B(loss)*b*abs(g[c]-g[a])>=den[a]*den[c])found=true;
  req(found,"another robust minor after removal");deleted++;
 }
 charts++;
}
console.log({charts,deleted});
