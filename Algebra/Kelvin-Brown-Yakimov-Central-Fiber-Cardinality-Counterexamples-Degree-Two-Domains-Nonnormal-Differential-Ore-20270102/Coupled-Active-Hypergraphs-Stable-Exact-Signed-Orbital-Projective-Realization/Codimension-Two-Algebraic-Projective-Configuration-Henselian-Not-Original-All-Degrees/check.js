// Exact coefficient diagnostics; not a substitute for the paper's field proof.
"use strict";
const check=(b,msg)=>{if(!b)throw Error(msg)};
function field(p,d=1) {
 const N=p**d, mod=x=>(x%p+p)%p;
 function add(a,b) {let r=0,m=1;for(let i=0;i<d;i++,m*=p){r+=mod(a%p+b%p)*m;a=Math.floor(a/p);b=Math.floor(b/p)}return r}
 function neg(a){let r=0,m=1;for(let i=0;i<d;i++,m*=p){r+=mod(-(a%p))*m;a=Math.floor(a/p)}return r}
 function mul(a,b){if(d===1)return mod(a*b);const a0=a%p,a1=Math.floor(a/p),b0=b%p,b1=Math.floor(b/p);/* GF4: T²=T+1; GF9: T²=-1 */const c0=mod(a0*b0+(p===2?1:-1)*a1*b1),c1=mod(a0*b1+a1*b0+(p===2?a1*b1:0));return c0+p*c1}
 const eqMat=(A,B)=>{const i=A.findIndex(x=>x!==0);if(i<0||B[i]===0)return false;return A.every((x,j)=>mul(x,B[i])===mul(B[j],A[i]))};
 const inv=a=>{for(let b=1;b<N;b++)if(mul(a,b)===1)return b;throw Error("zero inverse")};
 const cross=[[1,0,0,1],[neg(1),1,0,1],[0,1,1,0],[0,1,neg(1),1],[1,0,1,neg(1)],[1,neg(1),1,0]];
 let aff=0,strict=0;
 for(let a=0;a<N;a++){
  const tr=[1,a,0,1],meet=cross.some(M=>eqMat(tr,M)),expected=a===0||(p===2&&a===1);
  check(meet===expected,"translation cross-ratio orbit");aff++;
 }
 for(let q=5;q<=Math.min(9,N+1);q++){
  // q-1 constants including ∞,0,1, and choose a finite c outside them.
  const H=[N,...Array.from({length:q-2},(_,i)=>i)];
  const c=q-2;
  check(c<N&&!H.includes(c),"distinct constant frame");
  const candidates=[];
  for(let a=1;a<N;a++)if(H.some(u=>u!==N&&!H.includes(add(u,a))))candidates.push(a);
  check(candidates.length>0,"strict stabilizer separation");strict+=candidates.length;
 }
 let as=0;const max=256,T=Array(max+1).fill(0);
 for(let e=1;e<=max;e*=p)T[e]=neg(1);
 const P=Array(max+1).fill(0);for(let e=0;e*p<=max;e++)P[e*p]=T[e]; // coefficients in prime field
 for(let i=0;i<=max;i++){check(add(P[i],neg(T[i]))===(i===1?1:0),"AS formal coefficient");as++}
 return {p,d,N,aff,strict,as};
}
let tot={aff:0,strict:0,as:0};
for(let [p,d] of [[2,2],[3,2],[5,1],[7,1],[11,1],[13,1]]){const r=field(p,d);for(let k of Object.keys(tot))tot[k]+=r[k];console.log(JSON.stringify(r))}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a}
function rat(a,b=1n){let g=gcd(a,b);if(b<0n)g=-g;return[a/g,b/g]}
const add=(a,b)=>rat(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),mul=(a,b)=>rat(a[0]*b[0],a[1]*b[1]);
const n=40,coeff=[rat(1n)];
for(let j=1;j<=n;j++)coeff.push(mul(coeff[j-1],rat(3n-2n*BigInt(j),2n*BigInt(j))));
for(let i=0;i<=n;i++){let x=rat(0n);for(let j=0;j<=i;j++)x=add(x,mul(coeff[j],coeff[i-j]));check(x[0]===(i<=1?1n:0n)&&x[1]===1n,"quadratic formal coefficient")}
const six=[[1,0,0,1],[-1,1,0,1],[0,1,1,0],[0,1,-1,1],[1,0,1,-1],[1,-1,1,0]];
for(let b=-20;b<=20;b++){const A=[-1,b,0,1];let m=six.some(B=>A.every((v,j)=>v*B[3]===B[j]));check(m===(b===1),"rational affine orbit")}
console.log("PASS",JSON.stringify(tot),"quadratic coefficients",n+1,"rational reflections",41);
