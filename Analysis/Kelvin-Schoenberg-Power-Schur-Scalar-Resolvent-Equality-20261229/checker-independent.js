'use strict';
const Z=(a=0,b=0)=>[BigInt(a),BigInt(b)], add=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[0],-a[1]], sub=(a,b)=>add(a,neg(b)), mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]], cj=a=>[a[0],-a[1]], sc=(a,b)=>[a[0]*b,a[1]*b], eq=(a,b)=>a[0]===b[0]&&a[1]===b[1], zero=a=>eq(a,Z()), abs2=a=>a[0]*a[0]+a[1]*a[1];
const sum=xs=>xs.reduce(add,Z()), pow=(a,n)=>{let x=Z(1);while(n--)x=mul(x,a);return x};
function mat(n,f){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>f(i,j)));}
function mm(A,B){return mat(A.length,(i,j)=>sum(A[i].map((x,k)=>mul(x,B[k][j]))));}
function adj(A){return mat(A.length,(i,j)=>cj(A[j][i]));}
const tr=A=>sum(A.map((r,i)=>r[i]));
const normal=A=>{let X=mm(A,adj(A)),Y=mm(adj(A),A);return X.every((r,i)=>r.every((a,j)=>eq(a,Y[i][j])));};
let seed=47218;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let fixtures=0,normchecks=0,reschecks=0,detchecks=0,positive=0,nonnull=0;
function run(roots){
 const n=roots.length,N=BigInt(n),scale=N*N,zz=roots.map(a=>sc(a,scale)),T=8;
 const J=mat(n,(i,j)=>Z(i===j?n-1:-1));const B=mm(mm(J,mat(n,(i,j)=>i===j?roots[i]:Z())),J);
 let rootsD=[],counts=[];for(const z of zz){let k=rootsD.findIndex(w=>eq(w,z));if(k<0){rootsD.push(z);counts.push(1);}else counts[k]++;}
 const d=rootsD.length;
 let col=true;if(d>=3){const u=sub(rootsD[1],rootsD[0]);col=rootsD.every(z=>mul(cj(u),sub(z,rootsD[0]))[1]===0n);}
 // residual characteristic polynomial monic, ascending coefficients
 const H=Array.from({length:d},()=>Z());
 for(let i=0;i<d;i++){let p=[Z(1)];for(let j=0;j<d;j++)if(i!==j){let v=Array.from({length:p.length+1},()=>Z());for(let k=0;k<p.length;k++){v[k]=sub(v[k],mul(p[k],rootsD[j]));v[k+1]=add(v[k+1],p[k]);}p=v;}for(let k=0;k<p.length;k++)H[k]=add(H[k],sc(p[k],BigInt(counts[i])));}
 for(let i=0;i<H.length;i++){if(H[i][0]%N||H[i][1]%N)throw Error('nonintegral monic scale');H[i]=[H[i][0]/N,H[i][1]/N];}
 let rem=d>=2?Array.from({length:d-1},(_,i)=>Z(i===0?1:0)):[];
 let P=mat(n,(i,j)=>Z(i===j?1:0));const rp=zz.map(z=>Array.from({length:T+1},(_,m)=>pow(z,m)));
 const Q=Array.from({length:T+1},()=>Z());Q[0]=Z(1);
 for(let m=1;m<=T;m++){let t=Z();for(let k=1;k<=m;k++){const v=sum(rp.map(a=>a[k]));if(v[0]%N||v[1]%N)throw Error('division');t=add(t,mul([v[0]/N,v[1]/N],Q[m-k]));}Q[m]=neg(t);}
 for(let m=1;m<=T;m++){
  P=mm(P,B);
  if(d>=2){let high=rem[d-2];let v=[Z(),...rem.slice(0,-1)];rem=v.map((a,i)=>sub(a,mul(high,H[i])));}
  const scalar=rem.every((a,i)=>i===0||zero(a));
  const got=normal(P),pred=col||scalar;if(got!==pred)throw Error('normal discrepancy');normchecks++;if(!col&&got){positive++;if(rem[0]&&!zero(rem[0]))nonnull++;}
  for(let i=0;i<n;i++)for(let j=0;j<n;j++){
   let t=Z();for(let a=0;a<=m;a++)for(let b=0;b<=m-a;b++)t=add(t,mul(mul(rp[i][a],rp[j][b]),Q[m-a-b]));
   const val=sub(i===j?sc(rp[i][m],N):Z(),t);if(!eq(val,sc(P[i][j],N)))throw Error('resolvent mismatch');reschecks++;
  }
 }
 // characteristic determinant of I-x B*B via Newton and scalar rank-two expression.
 const C=mm(adj(B),B),traces=[Z()],det=[Z(1)];P=mat(n,(i,j)=>Z(i===j?1:0));
 for(let m=1;m<=T;m++){P=mm(P,C);traces.push(tr(P));let v=Z();for(let k=1;k<=m;k++)v=sub(v,mul(traces[k],det[m-k]));let M=BigInt(m);if(v[0]%M||v[1]%M)throw Error('Newton');det.push([v[0]/M,v[1]/M]);}
 const C1=Array(T+1).fill(0n),C2=Array.from({length:T+1},()=>Z()),C3=Array.from({length:T+1},()=>Z());let prod=[1n,...Array(T).fill(0n)];
 for(const z of zz){const a=abs2(z);let v=1n;for(let m=0;m<=T;m++){C1[m]+=v;C2[m]=add(C2[m],sc(z,v));C3[m]=add(C3[m],sc(cj(z),v));v*=a;}for(let m=T;m>=1;m--)prod[m]-=a*prod[m-1];}
 let U=Array.from({length:T+1},()=>Z());for(let m=0;m<=T;m++){for(let j=0;j<=m;j++)U[m][0]+=C1[j]*C1[m-j];if(m>0)for(let j=0;j<m;j++)U[m]=sub(U[m],mul(C2[j],C3[m-1-j]));}
 for(let m=0;m<=T;m++){let v=Z();for(let j=0;j<=m;j++)v=add(v,sc(U[m-j],prod[j]));if(!eq(v,sc(det[m],N*N)))throw Error('singular determinant');detchecks++;}
 fixtures++;
}
for(let i=0;i<300;i++){let n=2+rnd(7);run(Array.from({length:n},()=>Z(rnd(11)-5,rnd(11)-5)));}
for(const root of [[[1,0],[0,1],[-1,-1]],[[1,0],[0,1],[-1,0],[0,-1]],[[2,0],[1,1],[0,0],[1,-1]],[[1,0],[1,0],[0,1],[-1,-1]],[[1,0],[1,0],[1,0]],[[1,0],[2,0],[3,0]]])run(root.map(a=>Z(...a)));
console.log(JSON.stringify({fixtures,normchecks,reschecks,detchecks,noncollinearNormalPowers:positive,nonzeroScalarPowers:nonnull}));
