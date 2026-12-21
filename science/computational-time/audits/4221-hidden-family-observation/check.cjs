'use strict';
const A=b=>{if(!b)throw Error('assert')};
let profiles=0;
for(let M=2;M<=10;M++){
 const B=2*M,S=1000*(B-1),Q=1000;
 for(let J=B+2;J<=B+9;J++)for(let P=1;P<=10;P++){
  // Units denominator S*M keep masses and a=(J-B)P/M exact.
  const den=BigInt(S*M),bounded=[BigInt((S-Q)*M),0n,BigInt(Q*M),0n];
  const a=BigInt((J-B)*P),p=BigInt(P*M),heavy=[bounded[0],a,bounded[2]-a-p,p];
  if(heavy.some(x=>x<0n))continue;
  const counts=[1,M,B,J].map(BigInt);
  const mean=Y=>Y.reduce((z,y,i)=>z+y*counts[i],0n);
  A(mean(bounded)===mean(heavy));
  for(let t=1;t<=4;t++){
   function overlap(X,Y){
    let o=0n;
    function rec(u,v,i){if(i===t){o+=u<v?u:v;return;}for(let j=0;j<X.length;j++)rec(u*X[j],v*Y[j],i+1);}
    rec(1n,1n,0);return o;
   }
   A(overlap(bounded,heavy)===(den-a-p)**BigInt(t));
   A(overlap([bounded[0],0n,bounded[2]],[heavy[0],a,heavy[2]+heavy[3]])===(den-a)**BigInt(t));
   profiles++;
  }
 }
}
console.log({profiles});
