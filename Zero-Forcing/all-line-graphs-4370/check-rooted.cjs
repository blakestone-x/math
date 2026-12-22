// Exact exceptional suppressed-root degree-two line-graph guards.
"use strict";
const assert=require('node:assert/strict');
function binom(n,k){if(n<0||k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
function coef(a,u,k){if(a<0||u<0||k<0)return 0n;let x=0n;for(let j=0;j<=k;j++)x+=binom(a,j)*binom(u,k-j)*(1n<<BigInt(j));return x}
function B2(f){let r=(f-1)>>1, b=i=>2*2**((i-1)>>1), S=0;for(let i=1;i<=r;i++)S+=b(i);return f%2?Math.ceil((2*S+b(r+1))/2):S+b(r+1)}
function leafB(f,c){let r=(f-1)>>1,S=1;for(let i=2;i<=r;i++)S+=c*2**((i-2)>>1);return S}
function profile(a,u,k) {
  let q0=Math.max(0,3-u),q1=Math.min(3,a);assert(q0<=q1);
  let C=(d,q)=>coef(a-q,u-d+q,k-d),V0=C(3,q0),V1=C(3,q1);
  let D=BigInt(Math.max(1,q1-q0)),P=V1-V0,A=D*V0-BigInt(q0)*P;
  let base=(d,q)=>BigInt(d)*A+BigInt(3*q)*P,T=coef(a,u,k);
  return {C,D,base,T};
}
function extra(a,u,k,C,D,base) {
  let E=0n;
  for(let d=4;d<=k+1;d++)for(let q=0;q<=Math.min(d-1,a);q++){
    let s=d-q;if(s>u)continue;
    let cd=C(d,q),cm1=C(d-1,q-1),cm0=C(d-1,q);
    let U1=BigInt(q)*cm1+BigInt(s-1)*cm0-BigInt(d-2)*cd;
    let U2=BigInt(q)*cm1+BigInt(s)*cm0-BigInt(d-1)*cd;
    assert(U1>=0n&&U2>=0n);
    let E1=2n*(3n*D*U1-base(d,q)),E2=3n*D*U2-base(d,q);
    if(E1>E)E=E1;if(s>=2&&E2>E)E=E2;
  }
  return E;
}
assert.equal(B2(19),108);assert.equal(B2(20),124);assert.equal(B2(21),156);
assert(B2(19)+1>6*18&&B2(20)+1>6*19);
assert(B2(20)>6*19+1&&B2(21)>6*20+1);
assert(2*2**4>12);
let pendant=0,path=0,impossible=0,minMargin=null;
function pass(margin,ctx){assert(margin>=0n,JSON.stringify(ctx));if(minMargin===null||margin<minMargin)minMargin=margin}
// Exceptional pendant root with exactly one source leaf. If there are other leaves,
// the ordinary minimum-degree-three checker already covers the adapted proof.
for(let k=3;k<=18;k++)for(let n=Math.max(2*k,B2(k+1)+1);n<=6*k;n++)for(let a=0;a<=n>>1;a++){
  const u=n-2*a;if(u<1||3*k-n+a<1)continue;
  const {D,base,T}=profile(a,u,k);
  pass(3n*D*T-base(2*a+2*u-1,2*a)-3n*D*binom(n-k,k),{k,n,a,pendant:true});
  pendant++;
}
// Exceptional path root joining two degree-two vertices. Root omitted white;
// two incident neighboring edges become singleton blocks.
for(let k=3;k<=18;k++)for(let n=Math.max(2*k+2,B2(k+1));n<=6*k+1;n++)for(let a=2;a<=((n+1)>>1);a++){
  const ap=a-2,u=n-1-2*ap;assert(u>=2);
  const {C,D,base,T}=profile(ap,u,k);
  const maxL=Math.min(u-2,3*k-n+a);if(maxL<0)continue;
  const E=maxL?extra(ap,u,k,C,D,base):0n;
  const target=6n*D*binom(n-k,k);
  for(let l=0;l<=maxL;l++){
    if(l>0&&(n<B2(k+1)+1||n<(l-1)*leafB(k+1,3)+leafB(k+1,2)))continue;
    // Root-edge two-sided depth-four tree with girth >=10 and no leaves,
    // levels >=2,4,4,8 plus root edge and half boundary >=23 source edges.
    if(l===0&&k>=9&&n<23){impossible++;continue}
    pass(6n*D*T-2n*base(2*ap+2*u-l-2,2*ap)-BigInt(l)*E-target,{k,n,a,l,path:true});
    path++;
  }
}
assert.equal(pendant,2540);
console.log("PASS",{pendant,path,impossible,minScaledMargin:minMargin.toString()});