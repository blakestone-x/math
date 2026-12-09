"use strict";
function mod(x,m){return (x%m+m)%m;}
function pow(x,e,m){let y=1n;while(e){if(e&1n)y=y*x%m;x=x*x%m;e>>=1n;}return y;}
function row(n){let t=[1n];for(let j=1;j<=n;j++)t.push(t[j-1]*BigInt(n+1-j)/BigInt(j));return t;}
const counts={3:0,7:0};
for(const prime of [3,7])for(let a=1;a<=70;a++)for(let q=1;q<=4;q++){
 if(a*prime**q>1800)continue;
 let A=a,h=0;while(A%prime===0){A/=prime;h++;}
 const p=BigInt(prime),N=a*prime**q,n=N/prime,v=3*(q+h)-(prime===3?1:0);
 const H=p**BigInt(v),Q=H*p,rr=row(N-1),ss=row(n-1);
 for(const r0 of [1,3,5,7,9,11,13,15,17]){
  const r=BigInt(r0),sum=a=>a.reduce((t,x)=>(t+pow(x%Q,r,Q))%Q,0n);
  const diff=mod(sum(rr)-pow(2n,BigInt(N-n)*r,Q)*sum(ss),Q);
  if(diff%H!==0n)throw Error("bad lower bound "+[prime,a,q,r0]);
  if(prime===3){
    if(diff/H!==mod(pow(2n,BigInt(A-1),p)*r*(1n-r),p))throw Error("bad digit "+[a,q,r0]);
  }else{
    let z=A-1, digit3=false;while(z){if(z%7===3)digit3=true;z=Math.floor(z/7);}
    const exact=![0,1,6].includes(r0%7)&&(r0%6!==3||!digit3);
    if((diff!==0n)!==exact)throw Error("bad exact seven "+[a,q,r0,A]);
  }
  counts[prime]++;
 }
}
console.log(JSON.stringify(counts));
