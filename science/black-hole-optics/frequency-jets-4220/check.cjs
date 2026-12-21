'use strict';
// Exact formal replay of the inverse-square symbols and jet powers.
// Analytic remainder/averaging is established in the accompanying proof.
const check=x=>{if(!x)throw Error("assertion")};
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
function Q(a,b=1n){if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]}
const add=([a,b],[c,d])=>Q(a*d+b*c,b*d);
const mul=([a,b],[c,d])=>Q(a*c,b*d);
const z=Q(0n),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],nz=([a])=>a!==0n;
const N=18;
// Represent each term by t-power, k-power and parity of the power of i.
function ins(M,t,k,j,v){
 if(j%4>=2)v=mul(v,Q(-1n));
 const key=[t,k,j%2].join(",");
 M.set(key,add(M.get(key)??z,v));
}
const unpack=s=>s.split(",").map(Number);
function hankel(sign,g){
 const C=[Q(1n)];
 for(let j=0;j<N;j++)C.push(mul(C[j],mul(add(Q(BigInt(j*(j+1))),mul(g,Q(-1n))),Q(-BigInt(sign),BigInt(2*(j+1))))));
 return C;
}
function product(A,B){
 const M=new Map();
 for(let j=0;j<=N;j++)for(let l=0;l+j<=N;l++)ins(M,-j-l,-j-l,j+l,mul(A[j],B[l]));
 return M;
}
function dxPlusP(M,phase){
 const T=new Map();
 for(const [key,v] of M){
  const [t,k,i]=unpack(key);
  ins(T,t-1,k,i,mul(v,add(Q(BigInt(t)),Q(25n,6n))));
  if(phase)ins(T,t,k+1,i+1,mul(v,Q(BigInt(phase))));
 }
 return T;
}
function dk(M,phase){
 const T=new Map();
 for(const [key,v] of M){
  const [t,k,i]=unpack(key);
  if(k)ins(T,t,k-1,i,mul(v,Q(BigInt(k))));
  if(phase)ins(T,t+1,k,i+1,mul(v,Q(BigInt(phase))));
 }
 return T;
}
let profiles=0;
for(let ell=0;ell<=32;ell++){
 const a=add(Q(925n,144n),Q(BigInt(16*ell*(ell+1))));
 const u=hankel(1,a),v=hankel(-1,a);
 for(const [f,g,p] of [[u,u,2],[u,v,0],[v,v,-2]]){
  let T=dxPlusP(product(f,g),p);
  for(let r=0;r<=10;r++){
   for(const [key,q] of T)if(nz(q)){const [t]=unpack(key);check(t<0||p!==0);check(t<=r);}
   if(p){
    let value=BigInt(p)**BigInt(r+1);
    if((r+1)%4>=2)value=-value;
    check(eq(T.get([r,1,(r+1)%2].join(",")),Q(value)));
   }
   T=dk(T,p);profiles++;
  }
 }
}
console.log({profiles});
