"use strict";
function inv(a,m){let u=1n,v=0n,b=m;while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("nonunit");return (u%m+m)%m;}
function evalRow(P,M){
 let x=1n,h4=1n,h7=1n;
 for(let start=1;start<P;start+=8192){
  const end=Math.min(P,start+8192),units=[],qpart=[],pref=[1n];
  for(let k=start;k<end;k++){
   let u=k,d=P;while(u%3===0){u/=3;d/=3;}
   units.push(BigInt(u)); qpart.push(2n*BigInt(d)); pref.push(pref[pref.length-1]*BigInt(u)%M);
  }
  let w=inv(pref[pref.length-1],M);const denom=new Array(units.length);
  for(let i=units.length-1;i>=0;i--){denom[i]=w*pref[i]%M;w=w*units[i]%M;}
  for(let i=0;i<units.length;i++){
   x=x*((1n-qpart[i]*denom[i])%M+M)%M;
   const x2=x*x%M,x4=x2*x2%M,x7=x4*x2%M*x%M;
   if((start+i)%2){h4-=x4;h7-=x7;}else{h4+=x4;h7+=x7;}
  }
  h4=(h4%M+M)%M;h7=(h7%M+M)%M;
 }
 return [h4,h7];
}
function modpow(x,n,m){let y=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y;}
function minusOne(q){
 const U=3**(q-1), P=3*U, scale=3n**BigInt(3*q-1), M=27n*scale;
 function h(P){let x=1n,sum=1n;for(let k=1;k<P;k++){
  let u=k,d=P;while(u%3===0){u/=3;d/=3;}
  const num=(1n-2n*BigInt(d)*inv(BigInt(u),M)%M+M)%M;
  x=x*inv(num,M)%M;sum+=(k%2?-1n:1n)*x;
 }return (sum%M+M)%M;}
 const R=modpow(2n,2n*BigInt(P-U),M),
       v=(h(P)-inv(R,M)*h(U)%M+M)%M;
 if(v%scale||v/scale!==4n)throw Error("negative-argument baseline");
 console.log(JSON.stringify({q,fMinusOne:Number(v/scale),precision:27}));
}
function probe(q){
 const U=3**(q-1),P=3*U,scale=3n**BigInt(3*q-1),M=81n*scale;
 const A=evalRow(P,M),B=evalRow(U,M),R=modpow(2n,2n*BigInt(P-U),M);
 const out=A.map((x,i)=>{const c=(x-B[i]*modpow(R,i===0?4n:7n,M)%M+M)%M;if(c%scale)throw Error("not integral");return Number(c/scale);});
 console.log(JSON.stringify({q,P,modulus:M.toString(),f4:out[0],f7:out[1]}));
}

if(typeof process!=="undefined"&&process.argv.length>2){
 for(const arg of process.argv.slice(2)){const q=Number(arg);if(!Number.isInteger(q)||q<4||q>17)throw Error("choose q between 4 and 17");probe(q);}
}else {minusOne(3);for(const q of [3,4,13,14,15])probe(q);}
