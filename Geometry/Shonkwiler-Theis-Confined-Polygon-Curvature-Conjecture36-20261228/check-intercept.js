function cert(){
const S=10n**100n,N=150,H=64;
const mul=(a,b)=>a*b/S, div=(a,b)=>a*S/b, abs=x=>x<0n?-x:x;
function rat(s){let neg=s.startsWith("-");if(neg)s=s.slice(1);let [a,b=""]=s.split(".");let x=BigInt(a||"0")*S+BigInt((b+"0".repeat(100)).slice(0,100));return neg?-x:x}
const q=rat("1.57079632679489661923132169163975144209858469968755");
function leg(x,n){let a=[S];if(n===0)return a;a.push(x);for(let i=2;i<=n;i++)a.push((BigInt(2*i-1)*mul(x,a[i-1])-BigInt(i-1)*a[i-2])/BigInt(i));return a}
function trig(x,odd){let x2=mul(x,x),term=odd?x:S,ans=term;for(let j=1;j<=10;j++){let k=2*j+(odd?1:0);term=-mul(term,x2)/BigInt(k*(k-1));ans+=term}return ans}
function approxRoots(){let a=[];for(let i=0;i<N;i++){let z=Math.cos(Math.PI*(i+.75)/(N+.5));for(let j=0;j<30;j++){let p1=1,p2=0;for(let k=1;k<=N;k++){let p3=p2;p2=p1;p1=((2*k-1)*z*p2-(k-1)*p3)/k}let pp=N*(z*p1-p2)/(z*z-1),dz=p1/pp;z-=dz;if(Math.abs(dz)<1e-16)break}a.push(rat(z.toFixed(17)))}return a.sort((a,b)=>a<b?-1:1)}
const err=rat("0.00000000000001"),tiny=rat("0.0000000000000000000000001");
let zs=approxRoots(),g=[],prev=-2n*S;
for(let z of zs){if(z-err<=prev+err||abs(z)+err>=S)throw Error("overlap/outside");prev=z;
let lo=leg(z-err,N)[N],hi=leg(z+err,N)[N];if(abs(lo)<tiny||abs(hi)<tiny||lo*hi>=0n)throw Error("unproved bracket");
let p=leg(z,N-1)[N-1],nu=S-mul(z,z);
if(abs(p)<rat("0.008")||nu<rat("0.00025"))throw Error("weight margin");
let w=div(nu,BigInt(N*N)*mul(p,p));g.push([(S+z)/2n,w]);}
let sw=g.reduce((s,p)=>s+p[1],0n);if(abs(sw-S)>=rat("0.0000001"))throw Error("mass check");
const sums=Array(H).fill(0n);let eInt=0n;
for(let [s,ws] of g){let F=Array(H).fill(0n),U=Array(H).fill(0n),s2=mul(s,s),p0=leg(s/2n,2*H-1);
for(let [z,wz] of g){let sz=mul(s,z),A=z+mul(s,S-mul(z,z))/2n;
let P=leg(A,2*H-1),f=mul(wz,trig(mul(q,sz),false)),u=mul(wz,mul(2n*sz-S,trig(mul(q,sz),true)));
for(let h=0;h<H;h++){F[h]+=mul(f,P[2*h+1]);U[h]+=mul(u,P[2*h+1]);}}
for(let h=0;h<H;h++)sums[h]+=mul(ws,10n*mul(s2,mul(F[h],F[h]))-2n*mul(q,mul(s2,mul(U[h],F[h])))-2n*mul(s,mul(p0[2*h+1],F[h])));
let bz=S,term=S,series=S,x=mul(s,s)/4n;
for(let h=1;h<=30;h++){bz=bz*BigInt(2*h-1)/BigInt(2*h);term=mul(term,x);series+=mul(bz,term);}
eInt+=mul(ws,mul(trig(mul(q,s),false),series));}
let bb=S,total=0n;
for(let h=0;h<H;h++){let next=bb*BigInt(2*h+1)/BigInt(2*h+2),c=mul(q,mul(bb,bb)-mul(next,next));total+=mul(c,sums[h]);bb=next;}
let b=-2n*q+2n*eInt+mul(mul(q,q),total);
let tail=mul(50n*q,mul(bb,bb))/BigInt(2*H+1);
const out=x=>Number(x)/Number(S);
if(!(b>rat("0.4587")&&b<rat("0.4589")))throw Error("unexpected central");
if(tail>=rat("0.0031"))throw Error("tail bound");
return {N,H,weightSum:out(sw),partialIntercept:out(b),tailBound:out(tail),bH2:out(mul(bb,bb)),rows:zs.length};}

console.log(cert());
