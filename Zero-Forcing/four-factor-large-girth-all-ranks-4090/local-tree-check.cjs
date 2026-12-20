const Q=10n**80n, h=1000n, n=9;
const floor=(x,d)=>x>=0n?x/d:-((-x+d-1n)/d);
const div=(a,d)=>[floor(a[0],d),-floor(-a[1],d)];
const m=(a,b)=>{let p=a[0]*b[0],q=a[0]*b[1],r=a[1]*b[0],s=a[1]*b[1];let lo=p,hi=p;for(let z of [q,r,s]){if(z<lo)lo=z;if(z>hi)hi=z}return div([lo,hi],Q);};
const a=(x,y)=>[x[0]+y[0],x[1]+y[1]];
const v=(x,k)=>k>=0n?[x[0]*k,x[1]*k]:[x[1]*k,x[0]*k];
const Z=[0n,0n], unit=[Q,Q];
function f(t,y,N) {
 const add=(x,y)=>x.map((v,i)=>a(v,y[i])), scl=(x,k)=>x.map(z=>v(z,k)), sub=(x,y)=>add(x,scl(y,-1n));
 const mul=(x,y)=>x.map((_,k)=>{let z=Z;for(let j=0;j<=k;j++)z=a(z,m(x[j],y[k-j]));return z;});
 const [C,D,I,J,K,R]=y, S=add(C,D),D2=mul(D,D),C2=mul(C,C),C3=mul(C,C2);
 const B=add(add(I,mul(D,J)),add(mul(D2,K),scl(mul(t,mul(D,D2)),2n)));
 const E=add(sub(C,scl(D,2n)),scl(B,3n)), V=mul(B,B), P=add(C3,scl(mul(B,C2),3n));
 return [scl(add(P,scl(mul(V,C),3n)),-1n),P,mul(mul(S,S),E),scl(mul(S,sub(S,E)),2n),sub(E,scl(S,4n)),add(add(mul(C2,C2),scl(mul(B,C3),4n)),scl(mul(V,C2),6n))];
}
function coeff(T,Y,d) {
 let t=[T,unit], y=Y.map(z=>[z]);
 for(let i=0;i<d;i++) {
  const F=f(t.slice(0,i+1),y,i+1);
  for(let j=0;j<y.length;j++)y[j].push(div(F[j][i],BigInt(i+1)));
  if(i>=1)t.push(Z);
 }
 return y;
}
let y=[unit,Z,Z,Z,Z,Z];
for(let s=0n;s<h;s++) {
 let u=s*Q/h, t=[u,u], ti=[u,u+Q/h], r=Q/20n;
 let box=y.map(z=>[z[0]-r,z[1]+r]);
 let bounds=f([ti],box.map(z=>[z]),1).map(z=>z[0]);
 if(bounds.some(z=>z[0]<=-r*h||z[1]>=r*h))throw Error("no first-exit guard at "+s);
 let A=coeff(t,y,n-1), Rem=coeff(ti,box,n).map(z=>z[n]);
 y=y.map((_,j)=>{
  let acc=Rem[j];
  for(let k=n-1;k>=0;k--)acc=a(A[j][k],div(acc,h));
  return acc;
 });
}
const check=y[5];
if(!(check[0]>5476n*Q/10000n&&check[1]<5477n*Q/10000n))throw Error("R bounds failed: "+check);
let fac=1n; for(let i=2n;i<=43n;i++)fac*=i;
if (!(10000n*16n**42n<62n*fac)) throw Error("tail bound failed");
// Tree-square induced paths first reaching tree-depth at least 56.
const M=Array.from({length:58},()=>Array.from({length:58},()=>[0n,0n]));
M[1][1][0]=4n; M[2][1][1]=12n;
for(let d=1;d<56;d++) for(let l=1;l<=d;l++){
 const [u,w]=M[d][l];
 M[d+1][l+1][0]+=3n*w;
 M[d+2][l+1][1]+=9n*(u+w);
}
fac=1n;
for(let i=2n;i<=58n;i++)fac*=i;
let sum=0n, den=1n;
for(let l=1;l<=57;l++){
 den*=BigInt(l+1);
 sum+=(M[56][l][0]+M[56][l][1]+M[57][l][0]+M[57][l][1])*(fac/den);
}
if(!(10000n*sum<49n*fac))throw Error("Induced paths tail not below .0049");
// Causal induced path tails also require each skipped middle label before
// its source. V[d][a][b] is the summed rational path word weight times
// (d+1)!, first step length a+1, last b+1, excluding root step choices.
const V=Array.from({length:36},()=>[[0n,0n],[0n,0n]]);
V[1][0][0]=1n; V[2][1][1]=2n;
const tr=[[0n,9n],[3n,9n]], K=[4n,12n];
for(let d=1;d<36;d++) for(let a=0;a<2;a++) for(let b=0;b<2;b++)
 for(let p=0;p<2;p++) if(d+p+1<36)
   V[d+p+1][p][b]+=tr[p][a]*V[d][a][b]*(p?BigInt(d+2):1n);
for(const [R,T] of [[33,67n],[34,36n]]){
 let w=0n, denom=1n;
 for(let i=2;i<=R+2;i++) denom*=BigInt(i);
 for(let a=0;a<2;a++)
   w+=K[a]*(BigInt(R+2)*(V[R][a][0]+V[R][a][1])+V[R+1][a][1]);
 if(!(10000n*w<T*denom)) throw Error("Causal tail failed");
}
// Verify reliability-margin guard for replacing .7% of the local
// survivor credits by zero, using the same five rows as batch 4085.
const ONE=valfix(1), pin=x=>div([BigInt(x)*Q,BigInt(x)*Q],1000n);
function valfix(x){return [BigInt(x)*Q,BigInt(x)*Q];}
const minus=(x,y)=>a(x,v(y,-1n)), pow=(x,k)=>{let z=ONE;for(let j=0;j<k;j++)z=m(z,x);return z};
for(const [pp,mm] of [[440,370],[530,418],[570,436],[640,459],[690,466]]){
 const p=pin(pp), A=pow(p,3), q=minus(ONE,p);
 const B=v(m(m(pow(p,2),q),pow(minus(ONE,A),2)),3n);
 const F=a(pow(minus(ONE,A),3),pow(minus(minus(ONE,A),B),3));
 const mu=minus(minus(p,pow(p,5)),v(m(m(pow(p,4),q),F),2n));
 const gap=minus(m(pin(993),mu),pin(mm));
 if(gap[0]<=0n || v(m(gap,gap),4800n)[0]<=m(p,q)[1])throw Error("Robust mean guard");
}
if (!(993n*5440n>5400n*1000n))throw Error("Fort density guard");
console.log("PASS: 0.5476 < R(1) < 0.5477; causal tails < 0.0067 at depth 33 and 0.0036 at depth 34.");

