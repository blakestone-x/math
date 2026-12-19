'use strict';
// Exact integer/arithmetic guards for the five-mark angular-margin proof.
const gcd=(a,b)=>b===0?Math.abs(a):gcd(b,a%b);
const ok=(c,m)=>{if(!c)throw Error(m)};
let carries=0,bridges=0,charts=0,divisorBins=0;
for(let n=3;n<=24;n++)for(let g=1;g<=n;g++)if(n%g===0){
 const l=n/g;
 for(let C1=-n;C1<=n;C1++)for(let C2=C1+1;C2<=n;C2++)if(C1&&C2)
 for(let u=1;u<=9;u++)for(let v=1;v<=9;v++)if(gcd(u,v)===1){
  const M=C1*u-C2*v;if(M%l)continue;
  if(M){ok(Math.abs(C1*u)+Math.abs(C2*v)>=l,'carry lower bound');ok((g*M)%n===0,'full congruence');carries++}
  else {ok(u!==v,'base is used');const z=[u,-v,v-u];ok(z.reduce((a,b)=>a+b)===0,'degree zero');
   if(z[2]>0){const consumed=-z[1], exp=consumed+1;ok(exp-consumed>0&&z[2]>0,'bridge plus')}
   else {const consumed=z[0],exp=consumed+1;ok(exp-consumed>0&&z[2]<0,'bridge minus')}
   bridges++}
 }
}
for(let b=5;b<=34;b++)for(let x=1;x<b;x++)for(let y=x+1;y<b;y++)for(let z=y+1;z<b;z++){
 const p=[0,x,y,z,b];for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++){
 const n=p[j]-p[i];const C=p.filter((_,k)=>k!==i&&k!==j).map(s=>s-p[i]);
 if(i===0&&j===4)ok(n===b,'both endpoints');
 else if(i===0||j===4)ok(C.some(v=>(v-b)%n===0||(v+b)%n===0),'fixed endpoint residue');
 else ok(C[2]-C[0]===b,'two surviving endpoint difference');
 charts++;
 }
}
for(let b=2;b<150;b++)for(let T=1;T<b;T++){let s=0,d=0;for(let i=1;i<=T;i++)s+=gcd(b,i);for(let i=1;i<=b;i++)if(b%i===0)d++;ok(s<=T*d,'short gap divisor census');divisorBins++}
console.log({carries,bridges,charts,divisorBins});
