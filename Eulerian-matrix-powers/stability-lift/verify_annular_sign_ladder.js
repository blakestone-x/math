// Exact fixed-point upper bound on the positive core terms.
// Usage: node verify_annular_interaction.js
"use strict";
const check=(b,m)=>{if(!b)throw Error(m)};
const abs=a=>a<0n?-a:a;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
function rat(n,d=1n){n=BigInt(n);d=BigInt(d);check(d>0n,"rational denominator");let g=gcd(n,d);return [n/g,d/g];}
const add=(a,b)=>rat(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const mul=(a,b)=>rat(a[0]*b[0],a[1]*b[1]);
const ceil=(a,b)=>(a+b-1n)/b;
const P=180n, S=1n<<P, M=1n<<16n;
function expUpper(z){
  const [num,den]=z;
  check(num<=0n,"positive upper exponent");
  const blocks=(-num)/(40n*den), rem=num+40n*den*blocks;
  // e^z <= (1-z/M)^(-M); every fixed-point rounding is outward.
  let u=ceil(S*M*den,M*den-rem);
  for(let i=0;i<16;i++)u=ceil(u*u,S);
  return ceil(u,1n<<(56n*blocks)); // ln(2)<7/10 gives e^(-40)<2^(-56).
}
function L(j){
  if(j<=0)return rat(-j*(j-1),2);
  let a=rat(0);
  for(let t=1;t<j;t++)a=add(a,rat(-400*t,21*(21+2*t)));
  return a;
}

const neg=a=>rat(-a[0],a[1]);
const max=(a,b)=>a[0]*b[1]>=b[0]*a[1]?a:b;
const cmp=(q,k,d)=>q*BigInt(d)<S*BigInt(k);
const gridQ=(q)=>String(ceil(q*1000000n,S));
function W(j){return j<0?rat(-j*(j+1),2):L(j);}
function outer(a){
  let d=rat(9,20), q=expUpper(neg(d))+expUpper(add(d,neg(a)));
  let z=expUpper(mul(rat(-2),d))+expUpper(mul(rat(2),add(d,neg(a))));
  for(let j=-24;j<=24;j++){
    if((j&1)&&Math.abs(j)>=3)q+=expUpper(add(mul(rat(-Math.abs(j)),d),mul(a,W(j))));
    for(let h=-24;h<=24;h++){
      if(!j||!h||Math.abs(j)===1&&Math.abs(h)===1)continue;
      const mixed=j*h<0, even=((j+h)&1)===0;
      if(mixed===even)continue;
      const u=Math.abs(j*h);
      let e=mul(rat(-Math.abs(j)-Math.abs(h)),d);
      e=add(e,mul(a,W(j)));e=add(e,mul(j>0&&h<0?mul(a,rat(39,40)):a,W(h)));
      if(mixed)e=add(e,rat(u,j>0?9:10));
      z+=BigInt(u)*expUpper(e);
    }
  }
  return [q,z];
}
let [Q,Z]=outer(rat(19,8)),[q,z]=outer(rat(17,5));
check(cmp(Q,7848,10000)&&cmp(Z,755,1000),"outer l>=17");
check(cmp(q,691,1000)&&cmp(z,535,1000),"outer 10<=l<=16");
console.log("outer factor loss, negative interaction (ceil millionths):", [Q,Z].map(gridQ).join(","), [q,z].map(gridQ).join(","));
function phaseSigns(a,delimiter){
  let worst=[0n,0n];
  for(let u=3;u<delimiter;u++){
    let e=rat(u,20), f=rat(u+1,20), P=0n,N=0n;
    for(let j=-24;j<=24;j++){
      const A=mul(a,L(j));
      if(j&1)P+=expUpper(add(A,max(mul(rat(-j),e),mul(rat(-j),f))));
      else N+=expUpper(add(A,max(mul(rat(j-1),e),mul(rat(j-1),f))));
    }
    if(P>worst[0])worst[0]=P;
    if(N>worst[1])worst[1]=N;
  }
  check(worst.every(x=>cmp(x,995,1000)),"phase sign");
  return worst.map(gridQ).join(",");
}
console.log("factor at phases [+.15,+.20]/[-.20,-.15] (ceil millionths):",phaseSigns(rat(11,4),4));
console.log("factor at phases [.15,.70], both directions (ceil millionths):",phaseSigns(rat(141,50),14));
let derivative=0n;
for(let j=-24;j<=24;j++)if(j!==0&&j!==1){
  derivative+=BigInt(Math.abs(j))*expUpper(add(rat(3*Math.abs(j-1),10),mul(rat(11,4),L(j))));
}
check(cmp(derivative,9,10),"single factor derivative");
console.log("relative derivative error on |phase|<=.30 (ceil millionths):",gridQ(derivative));
function middle(sgn){
  let z=0n;
  for(let j=-24;j<=24;j++)for(let h=-24;h<=24;h++){
    if(!j||!h)continue;
    const mixed=j*h<0, even=((j+h)&1)===0;
    if(mixed!==even)continue;
    const u=Math.abs(j*h);
    let e=max(rat(sgn*3*(j-h),20),rat(sgn*7*(j-h),10));
    e=add(e,mul(rat(289,100),L(j)));
    e=add(e,mul(j>0&&h<0?rat(5499,2000):rat(141,50),L(h)));
    if(mixed)e=add(e,rat(u,10));
    z+=ceil(11n*BigInt(u)*expUpper(e),10n);
  }
  check(cmp(z,965,1000),"opposite-phase middle");
  return gridQ(z);
}
console.log("middle negative interaction ratios, eta in +/−[.15,.70] (ceil millionths):",[middle(1),middle(-1)].join(","));

