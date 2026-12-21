'use strict';
const A=x=>{if(!x)throw Error('check')};const choose=(n,k)=>{if(k<0||k>n)return 0n;let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n+1-i)/BigInt(i);return v;};
const p=29n,P=50n, types=[];
for(let s=1;s<=5;s++){
 let b=Math.floor(29*s/50),up=29n*BigInt(s)-50n*BigInt(b);
 for(let j=1;j<=s;j++){
  const den=P*choose(s,j);
  const ex=(x,k)=>choose(x,k)*choose(s-x,j-k);
  let zero=(P-up)*ex(b,j)+up*ex(b+1,j),one=(P-up)*ex(b,j-1)+up*ex(b+1,j-1);
  A(zero*P**BigInt(j)<=p**BigInt(j)*den);types.push([j,zero,one,den]);
 }
}
let total=0;
function rec(j,j0,Z,O,D){if(!j){let d=P**BigInt(j0),rhs=p**BigInt(j0-1)*(p+BigInt(j0)*(P-p));A((Z+O)*d<=rhs*D);total++;return;}for(const [s,z,o,d]of types)if(s<=j)rec(j-s,j0,z*Z,z*O+o*Z,d*D);}
for(let j of [4,5])rec(j,j,1n,0n,1n);

for(let r of [117n,120n])A(120n**120n*(133n-r)**(133n-r)*250n**r>(120n-r)**(120n-r)*133n**133n*145n**r);
const den=12n*P**6n;
const a1=12n*p*P**5n-12n*p**5n*(5n*P-4n*p);
const a2=12n*p*P**5n-12n*(P-p)*p**4n*P-12n*(2n*p-P)*p**3n*(4n*P-3n*p)*P;
const a3=12n*p*P**5n-8n*(3n*p-P)*p**3n*P**2n;
const a4=12n*p*P**5n-9n*(4n*p-2n*P)*p**2n*P**3n;
const a5=12n*p*P**5n;
A(96n*a3+4n*a1>=48n*den);A(83n*a3+17n*a2>=48n*den);
A(80n*a4+20n*a1>=48n*den);A(44n*a5+56n*a1>=48n*den);
const dn=100n**7n, pv=58n;
const pw=e=>pv**BigInt(e), ten=e=>100n**BigInt(e);
const Mw=e=>pv*ten(6)-(100n-pv)*pw(e-1)*ten(7-e)-(2n*pv-100n)*pw(e-2)*(BigInt(e-1)*100n-BigInt(e-2)*pv)*ten(7-e);
const Uw=e=>pv*ten(6)-pw(e)*(BigInt(e)*100n-BigInt(e-1)*pv)*ten(6-e);
const [M5,M6,U5,U6]=[Mw(5),Mw(6),Uw(5),Uw(6)];
A(M5-U5>=M6-U6);
A(10000n*M5+4500n*(M6-M5)-129n*(M5-U5)>4800n*dn);
console.log({total,survival:[a1,a2,a3,a4,a5].map(x=>Number(x)/Number(den))});
