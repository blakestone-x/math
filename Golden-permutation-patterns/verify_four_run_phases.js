"use strict";
function gcd(a,b){
 a=a<0n?-a:a;b=b<0n?-b:b;
 while(b)[a,b]=[b,a%b];return a;
}
const E=(x=0n,y=0n,z=0n,d=1n)=>{
 if(!d)throw Error("zero denominator");
 const g=gcd(gcd(gcd(x,y),z),d)*(d<0n?-1n:1n);return [x/g,y/g,z/g,d/g];
};
const zero=E(),one=E(1n),t=E(0n,1n),is0=a=>!a[0]&&!a[1]&&!a[2],eq=(a,b)=>a.every((x,i)=>x===b[i]);
const A=(a,b)=>E(a[0]*b[3]+b[0]*a[3],a[1]*b[3]+b[1]*a[3],a[2]*b[3]+b[2]*a[3],a[3]*b[3]);
const neg=a=>[-a[0],-a[1],-a[2],a[3]];
const S=(a,b)=>A(a,neg(b));
function M(a,b){
 let c=[0n,0n,0n,0n,0n];
 for(let i=0;i<3;i++)for(let j=0;j<3;j++)c[i+j]+=a[i]*b[j];
 for(let i=4;i>=3;i--)for(let j=1;j<=3;j++)c[i-j]+=c[i];
 return E(c[0],c[1],c[2],a[3]*b[3]);
}
function I(a){
 // Cramer's rule on multiplication by the numerator of a.
 const x=a[0],y=a[1],z=a[2],w=a[3],c0=[x,y,z],
   c1=[z,x+z,y+z],c2=[y+z,y+2n*z,x+y+2n*z],b=[1n,0n,0n];
 function det(p,q,r){
  return p[0]*(q[1]*r[2]-q[2]*r[1])-q[0]*(p[1]*r[2]-p[2]*r[1])+r[0]*(p[1]*q[2]-p[2]*q[1]);
 }
 return E(w*det(b,c1,c2),w*det(c0,b,c2),w*det(c0,c1,b),det(c0,c1,c2));
}
const F=(a,b)=>M(a,I(b)),tp=[one,t];
for(let j=2;j<=27;j++)tp.push(M(tp.at(-1),t));
for(let j=-1;j>=-27;j--)tp[j]=I(tp[-j]);
const rp=k=>tp[-3*k];
const orders=[[0,1,2],[0,2,1]];
const U=orders.map(r=>r.map(i=>tp[-i]));
const D=orders.map(r=>r.map(a=>r.map(b=>+(b<=a))));
const P=D.map((d,o)=>d.map((row,i)=>row.map((e,j)=>M(rp(e),F(U[o][j],U[o][i])))));
function solve(mat){
 let n=mat.length;
 for(let i=0;i<n;i++){
  let k=i;while(k<n&&is0(mat[k][i]))k++;
  if(k===n)throw Error("singular survivor system");
  [mat[i],mat[k]]=[mat[k],mat[i]];let u=I(mat[i][i]);
  for(let k=i;k<=n;k++)mat[i][k]=M(mat[i][k],u);
  for(let j=0;j<n;j++)if(j!==i&&!is0(mat[j][i])){
   let u=mat[j][i];for(let k=i;k<=n;k++)mat[j][k]=S(mat[j][k],M(u,mat[i][k]));
  }
 }
 return mat.map(a=>a[n]);
}
const cache=new Map();
function surv(trans,steps,thr,h,start,S0,typ){
 const key=typ+":"+thr.flat().join()+":"+start+":"+S0;
 if(cache.has(key))return cache.get(key);
 const low=Math.min(...thr.flat()),high=Math.max(...thr.flat());
 if(S0<low){cache.set(key,zero);return zero;}
 const N=3*(high-low+1),G=Array.from({length:N},()=>Array(N+1).fill(zero));
 const at=(i,s)=>3*(s-low)+i;
 let down=-1;for(const r of steps)if(r.includes(-1))down=r.indexOf(-1);
 function incoming(i,s){
  if(s<low)return [zero,-1,zero];
  if(s<=high)return [zero,at(i,s),one];
  const v=M(rp(s-high),F(h[i],h[down]));
  return [S(one,v),at(down,high),v];
 }
 for(let s=low;s<=high;s++)for(let i=0;i<3;i++){
  const x=at(i,s);G[x][x]=one;
  for(let j=0;j<3;j++)if(s>=thr[i][j]){
   const [b,k,v]=incoming(j,s+steps[i][j]);G[x][N]=A(G[x][N],M(trans[i][j],b));
   if(k>=0)G[x][k]=S(G[x][k],M(trans[i][j],v));
  }
 }
 const a=solve(G),[b,k,v]=incoming(start,S0),out=A(b,k>=0?M(v,a[k]):zero);
 cache.set(key,out);return out;
}
function ranks(p){let a=[];p.forEach((x,i)=>a[x]=i+1);return a;}
function merges(ph){
 const r=ranks(ph),out=[];
 function encode(cols){
  let p=cols.map(c=>r[c]),first=p.indexOf(Math.min(...p));
  let sorted=[0,1,2].sort((a,b)=>p[a]-p[b]),z=(sorted[1]-sorted[0]+3)%3===1?0:1;
  return {p,o:z,theta:orders[z].map(v=>+(v<orders[z][first]))};
 }
 for(let i=1;i<4;i++){
  const left=encode([1,2,3,4].filter(v=>v!==i+1)),right=encode([1,2,3,4].filter(v=>v!==i));
  if(left.o!==right.o)out.push([left,right,i]);
 }
 return out;
}
function constants(ph,d){
 const r=ranks(ph),ms=merges(ph);let bad=zero;
 for(let i=1;i<4;i++)bad=A(bad,tp[d+1+Number(r[i]<r[i+1])-Number(r[i]<=d)]);
 let gain=zero;
 for(let a=0;a<2;a++){
  const group=ms.filter(m=>m[0].o===a);if(!group.length)continue;
  const b=1-a,steps=D[a].map((row,i)=>row.map((v,j)=>v-D[b][i][j])),
   reverse=steps.map((row,i)=>row.map((_,j)=>-steps[j][i])),
   Prev=P[a].map((row,i)=>row.map((v,j)=>P[a][j][i])),
   h=U[a].map((v,i)=>F(v,U[b][i]));
  for(let X=0;X<3;X++)for(let Y=0;Y<3;Y++){
   const kappas=Array.from({length:3},(_,x)=>Array.from({length:3},(_,y)=>Math.min(...group.map(([u,v])=>
    u.theta[X]-u.theta[x]+v.theta[y]-v.theta[Y]+ +(v.p[y]<=u.p[x])+ +(v.p[Y]>d)))));
   const K=kappas.map((row,i)=>row.map((k,j)=>k-D[b][i][j]));
   for(let x=0;x<3;x++)for(let y=0;y<3;y++){
    const k=K[x][y],L=K.map((row,i)=>row.map((_,j)=>k-K[j][i]+1-reverse[i][j])),
     R=K.map(row=>row.map(w=>k-w));
    const left=surv(Prev,reverse,L,h,x,0,"L"+a),right=surv(P[b],steps,R,h,y,steps[x][y],"R"+a);
    gain=A(gain,M(rp(kappas[x][y]),M(F(U[a][X],U[a][x]),M(F(U[b][y],U[b][Y]),M(left,right)))));
   }
  }
 }
 return {d,phase:ph.join(""),bad,gain,z:S(bad,gain)};
}
const ps=[];function perm(a,r){if(r.length)for(const x of r)perm(a.concat(x),r.filter(v=>v!==x));else ps.push(a)}perm([],[1,2,3,4]);
const lo=183928675521416n,hi=lo+1n,den=100000000000000n;
function poly(x){return x**3n-x*x*den-x*den**2n-den**3n;}
if(poly(lo)>=0n||poly(hi)<=0n)throw Error("bad isolating interval");
function sign(a){
 if(is0(a))return 0;
 const [p,q,r]=a;
 const low=p*den**2n+q*(q<0?hi:lo)*den+r*(r<0?hi:lo)**2n;
 const high=p*den**2n+q*(q<0?lo:hi)*den+r*(r<0?lo:hi)**2n;
 if(low>0n)return 1;if(high<0n)return -1;
 throw Error("interval too coarse "+a);
}

const wanted=[
 {phases:["4321"],coeff:E(0n,3n,0n),gap:E(-1n,-3n,2n)},
 {phases:["2413","3241"],coeff:E(2n,-2n,3n),gap:E(-1n,1n)},
 {phases:["3241"],coeff:E(2n,4n,1n),gap:E(1n,1n)},
 {phases:["1324","3241"],coeff:E(1n,3n,5n),gap:E(2n,1n,-1n)}
];
for(let d=0;d<4;d++){
 const row=ps.map(p=>constants(p,d)).sort((a,b)=>sign(S(a.z,b.z)));
 const {phases,coeff,gap}=wanted[d],winners=row.filter(q=>eq(q.z,row[0].z)).map(q=>q.phase);
 if(String(winners)!==String(phases)||!eq(row[0].z,coeff)||
    !eq(S(row[phases.length].z,coeff),gap)||sign(gap)!==1)throw Error("phase minimum "+d);
 console.log({d,winners,leadingLoss:coeff.map(String),gap:gap.map(String),
              others:row.slice(phases.length).map(q=>[q.phase,q.z.map(String)])});
}
console.log("different survival systems cached",cache.size);
