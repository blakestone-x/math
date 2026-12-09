"use strict";
const ck=(x,m)=>{if(!x)throw Error(m);};
const mod=(a,m)=>(a%m+m)%m;
function inv(a,m){
 let b=m,v=1n,w=0n;a=mod(a,m);
 while(b){const q=a/b;[a,b]=[b,a-q*b];[v,w]=[w,v-q*w];}
 ck(a===1n,"nonunit");return mod(v,m);
}
function evalDrivers(s,b){
 const N=3**s,S=3n**BigInt(3*s-1),M=27n*S,V=27n*M;
 function divUnit(a,j,big){
  let f=1n;while(j%3===0){j/=3;f*=3n;}
  ck(a%f===0n,"inexact division");return mod(a/f*inv(BigInt(j),big),big);
 }
 let L=0n;
 for(let j=1;j<3*s+12;j++)L=mod(L+divUnit(-((3n**BigInt(j))%V),j,M),M);
 let d=mod(-BigInt(b[0])*(BigInt(N)-BigInt(N/3))*L,M),w=0n;
 let A=0n,B=0n;
 for(let k=0;k<N;k++){
  if(k){
   let t=k,p=N;while(t%3===0){t/=3;p/=3;}
   const x=BigInt(p)*inv(BigInt(t),V)%V;
   let y=x,v=0n;
   for(let j=1;j<=b.length;j++){v=mod(v+BigInt(b[j-1])*divUnit(mod(-y,V),j,M),M);y=y*x%V;}
   if(k%3===0)w=mod(w+v,M);else d=mod(d+v,M);
  }
  const e=BigInt(k%2?-1:1),h=mod(w+d,M);
  A=mod(A+e*(h*h-w*w),M);B=mod(B+e*(h*h*h-w*w*w),M);
 }
 const F=9n*S;
 ck(A%S===0n&&B%(3n*S)===0n,"normalized jet divisibility");
 return [Number(mod(A/S*inv(2n,9n),9n)),Number(mod(B/(3n*S)*inv(2n,9n),9n))];
}
let checked=0;
for(let s=3;s<=6;s++)for(let i=0;i<37;i++){
 const b=Array.from({length:27},(_,j)=>i===0?1:i===1?2**(j+1):((i+7*j+11)**3+17*i*j+43*j*j)%169-84);
 if(i===2)b.splice(0,3,2,8,42);
 const [x,y,z]=b;
 const [K,T]=evalDrivers(s,b),k=((5*x*x+x*z+3*y*y)%9+9)%9,t=((3*x*x*x+3*x*x*z)%9+9)%9;
 ck(K===k&&T===t,"driver moments at "+[s,i,K,T,k,t]);checked++;
}
console.log(JSON.stringify({checked,s:[3,4,5,6],boundedDriverWeights:27,precision:9}));
