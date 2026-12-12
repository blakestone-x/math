"use strict";
const mod=(a,m)=>(a%m+m)%m;
function inv(a,m){let b=m,u=1n,v=0n;a=mod(a,m);while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("nonunit");return mod(u,m);}
function power(x,e,m){let z=1n;while(e){if(e%2)z=z*x%m;x=x*x%m;e=Math.floor(e/2);}return z;}
function probe(q,a,i,exps){
 const M=3n**BigInt(3*q+3),S=3n**BigInt(3*q-1),P=3**q;
 function row(P){
  let C=1n,vals=exps.map(()=>0n);
  for(let j=0;j<(i+1)*P;j++){
   if(j%P){let t=j,A=a*P;while(t%3===0){t/=3;A/=3;}C=mod(C*(1n-BigInt(A)*inv(BigInt(t),M)),M);}
   if(j>=i*P)for(let h=0;h<exps.length;h++) vals[h]+=BigInt((j-i*P)%2?-1:1)*power(C,exps[h],M);
  }
  return vals.map(x=>mod(x,M));
 }
 const A=row(P),B=row(P/3),R=power(2n,a*(P-P/3),M);
 return A.map((x,h)=>{const y=mod(x-B[h]*power(R,exps[h],M),M);if(y%S)throw Error("scale");return Number(y/S);});
}
for(const [a,i,F,G,want] of [
 [11,0,72,72,"irreducible valuation-2/3 cubic"],
 [29,0,54,54,"unramified irreducible cubic"],
 [11,1,27,54,"unramified quadratic pair"],
 [29,1,0,0,"base-field split"],
 [20,1,54,27,"inseparable residual cubic"],
 [34,8,27,54,"inseparable residual cubic"]
]){
 const t=a%9===2?1:2, q=4,[f,g]=probe(q,a,i,[t,t+3]);
 if(f!==F||g!==G||f%9||g%9)throw Error("two probes");
 let shape;
 if(f%27)shape="irreducible valuation-2/3 cubic";
 else{
  if((g-f)%27)throw Error("cubics");
  const A=f/27%3,B=((t+(g-f)/27)%3+3)%3;
  shape=B===0?"inseparable residual cubic":B!==t?"unramified quadratic pair":A===0?"base-field split":"unramified irreducible cubic";
 }
 if(shape!==want)throw Error("shape");console.log(JSON.stringify({q,a,i,t,f,g,shape}));
}
