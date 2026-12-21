'use strict';
const A=x=>{if(!x)throw Error('assert')};
const p=58n,P=100n,den=3n*P**6n;
const T=3n*p*P**5n-2n*(3n*p-P)*p**3n*P**2n;
const M=3n*p*P**5n-3n*(P-p)*p**4n*P-3n*(2n*p-P)*p**3n*(4n*P-3n*p)*P;
const U=3n*p*P**5n-3n*p**5n*(5n*P-4n*p);
A(T*96n+U*4n>=48n*den);A(T*83n+M*17n>=48n*den);
for(let r of [117n,120n])A(120n**120n*(133n-r)**(133n-r)*250n**r>(120n-r)**(120n-r)*133n**133n*145n**r);
const types=[[1,[87n,63n]],[2,[24n,126n]],[2,[37n,100n,13n]],[3,[0n,111n,39n]]];
let profiles=0;
function rec(j,rem= j,Prob=[1n,0n],div=1n){
 if(!rem){const base=150n**BigInt(j),pp=87n**BigInt(j),pw=BigInt(j)*63n*87n**BigInt(j-1);
  A(Prob[0]*base<=pp*div);
  A((Prob[0]+Prob[1])*base<=(pp+pw)*div);profiles++;return;}
 for(const [s,[x,y]]of types)if(s<=rem)rec(j,rem-s,[x*Prob[0],x*Prob[1]+y*Prob[0]],div*150n);
}
rec(4);rec(5);
console.log({profiles,triangle:[String(T),String(den)],matched:[String(M),String(den)],unmatched:[String(U),String(den)]});
