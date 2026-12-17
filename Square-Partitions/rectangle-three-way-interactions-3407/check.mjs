// Reproduction for three-label interactions. Run: node check.mjs
// Outward-rounded nonnegative intervals, stored in units of 10^-20.
const S=10n**20n;
function check(ok){ if(!ok) throw Error("guard failed"); }
const ceil=(n,d)=>(n+d-1n)/d;
const R=(a,b=1)=>[BigInt(a)*S/BigInt(b),ceil(BigInt(a)*S,BigInt(b))];
const m=x=>R(x,1000), mu=x=>R(x,1000000);
const add=(x,y)=>[x[0]+y[0],x[1]+y[1]];
const sub=(x,y)=>{check(x[0]>=y[1]);return [x[0]-y[1],x[1]-y[0]]};
const mul=(x,y)=>[x[0]*y[0]/S,ceil(x[1]*y[1],S)];
const div=(x,y)=>{check(y[0]>0n);return [x[0]*S/y[1],ceil(x[1]*S,y[0])]};
const sq=x=>mul(x,x);
const scale=(k,x)=>mul(R(k),x);
const gt=(x,y)=>check(x[0]>y[1]);
const within=(x,a,b)=>{gt(x,a);gt(b,x)};
function root(x){
  function isqrt(n){
    let a=0n,b=n+1n;
    while(b-a>1n){
      const t=(a+b)/2n;
      if(t*t<=n) a=t; else b=t;
    }
    check(a*a<=n&&(a+1n)*(a+1n)>n);
    return a;
  }
  return [isqrt(x[0]*S),isqrt(x[1]*S)+1n];
}
// sin, cos, arctan on [0,1): odd final index gives a lower partial sum;
// the preceding even index gives an upper partial sum.
function series(x,kind){
  gt(R(1),x);
  let term=kind==="cos"?R(1):x, sum=term;
  for(let j=1;j<=15;j++){
    const k=2*j;
    const ratio = kind==="atan" ? R(k-1,k+1) :
      kind==="sin" ? R(1,k*(k+1)) : R(1,(k-1)*k);
    term=mul(term,mul(sq(x),ratio));
    if(j===15) return [sub(sum,term)[0],sum[1]];
    sum=j%2?sub(sum,term):add(sum,term);
  }
}
const pi=sub(scale(16,series(R(1,5),"atan")),scale(4,series(R(1,239),"atan")));
const K=root(sub(div(scale(4,pi),R(3)),root(R(3))));
const C=sub(add(div(pi,R(3)),div(root(R(3)),R(2))),R(1));
const H=root(scale(2,pi));
within(K,mu(1567398),mu(1567400));
within(H,mu(2506628),mu(2506629));
gt(div(H,scale(2,K)),m(799));
const t=R(31064,100000), s=sub(R(1),scale(2,t)), v0=m(109);
function arc(x) {
  const sin=series(x,"sin"),cos=series(x,"cos");
  const F=div(sub(x,mul(sin,cos)),sq(sin));
  return {F,G:div(x,sin),J:div(mul(F,sin),R(2)),tan:div(sin,add(R(1),cos))};
}
const a=arc(m(587)),b=arc(m(460));
const A=mul(sq(t),a.F), B=div(mul(sq(s),b.F),R(2));
const w=sub(scale(3,v0),add(scale(2,A),B));
const u=sub(add(mul(w,t),A),v0);
const h=div(scale(3,u),scale(2,w));
const D=add(scale(2,w),div(scale(12,sq(u)),mul(w,sq(w))));
const E=add(scale(4,mul(t,a.G)),scale(2,mul(s,b.G)));
const X=add(scale(4,mul(t,a.J)),scale(2,mul(s,b.J)));
within(w,mu(225193),mu(225194));within(u,mu(541),mu(542));
within(h,mu(3604),mu(3605));
within(D,mu(450695),mu(450696));within(E,mu(2101721),mu(2101722));
within(X,mu(194226),mu(194227));
for(const offset of [mul(t,a.tan),div(mul(s,b.tan),R(2))]){
  gt(m(300),mul(R(7,5),add(div(w,R(2)),offset)));
}
function profile(v){
  const z=div(v,v0);
  const gain=div(mul(sub(sq(z),R(1)),X),R(2));
  const U=sub(add(add(E,mul(z,D)),gain),R(1));
  const P=mul(K,root(v)), Y=add(scale(2,v),C), eta=div(mul(H,root(v)),R(2));
  return {U,P,Y,eta};
}
const lo=profile(v0),hi=profile(m(151));
gt(mu(1552417),lo.U);gt(scale(3,lo.P),mu(1552437));
gt(mu(1815340),hi.U);gt(scale(3,hi.P),mu(1827200));
gt(scale(5,hi.Y),scale(2,add(add(hi.U,scale(2,hi.P)),m(4))));
gt(lo.P,m(510));gt(lo.Y,scale(2,hi.eta));
for(const v of [m(128),m(142)]){
  const {P,eta,U}=profile(v);
  gt(add(scale(23,P),eta),scale(8,U));
}
gt(m(1189),sq(div(add(R(2),scale(3,mul(sub(scale(2,K),H),root(m(151))))),H)));
gt(mul(m(799),add(root(m(900)),root(m(100)))),R(1));
const e=R(3,8), x0=sq(div(scale(2,e),add(R(1),sq(e))));
gt(x0,m(432));
for(const [base,k] of [[root(pi),3],[H,4]]){
  gt(div(base,scale(k,K)),e);
  gt(div(add(base,root(mul(v0,m(432)))),scale(k,K)),m(420));
}
gt(add(R(1),m(420)),root(R(2)));
console.log("PASS: exact stack, interval comparison, concentration and cutoffs.");
