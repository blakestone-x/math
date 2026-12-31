"use strict";
function seq(c,n){return Array(n).fill(c)}
function bin(C,u){let a=Math.ceil(Math.sqrt(C)),b=a;if(u===a*b)return [...seq(0,a),...seq(1,b)];let t=Math.floor(u/b),r=u%b;return [...seq(0,t),...seq(1,b-r),0,...seq(1,r),...seq(0,a-t-1)]}
function unit(h,C,u){if(h===2)return bin(C,u);return [...unit(h-1,C,u),h-1,...unit(h-1,C,C-u)]}
function sel(h,s,u){let C=s**h-1;if(u<0||u>C)throw Error("range");if(h===2){let a=s,b=s,t=Math.floor(u/b),r=u%b;return [...seq(0,t),...seq(1,b-r),0,...seq(1,r),...seq(0,a-t-1)]}
let alpha=Math.floor(u/s),beta=u%s,D=s**(h-1)-1;return [...sel(h-1,s,alpha),...seq(h-1,s),...sel(h-1,s,D-alpha),...unit(h,s-1,beta)]}
function invCount(w,h){let a=Array(h).fill(0);for(let x of w)a[x]++;return a}
function evalZ(w,h){let n=h+1,A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1n:0n));for(let x of w)for(let i=0;i<=x;i++)A[i][x+1]+=A[i][x];return A}
let scases=0;
for(let h=2;h<=6;h++)for(let s=2;s<=3;s++){let C=s**h-1,base=sel(h,s,0),counts=invCount(base,h),Z=evalZ(base,h);
let bound=2**(h-2)*(s+(h-2)*Math.ceil(Math.sqrt(s-1)));if(Math.max(...counts)>bound)throw Error("inventory");
for(let u=0;u<=C;u++){let w=sel(h,s,u),c=invCount(w,h),A=evalZ(w,h);if(c.some((x,i)=>x!==counts[i]))throw Error("counts");for(let i=0;i<=h;i++)for(let j=0;j<=h;j++)if(A[i][j]-Z[i][j]!==((i===0&&j===h)?BigInt(u):0n))throw Error("selector");scases++}}
let state=0x9e3779b9;function rnd(n){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)%n}
function test(d,K,m){let n=d+1,mod=x=>((x%m)+m)%m,I=()=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>+(i===j))),mul=(A,B)=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>mod(A[i].reduce((z,x,k)=>z+x*B[k][j],0)))),inv=(A)=>{let Z=I();for(let i=n-2;i>=0;i--)for(let j=i+1;j<n;j++)Z[i][j]=mod(-A[i].slice(i+1,j+1).reduce((s,x,k)=>s+x*Z[i+k+1][j],0));return Z},eq=(A,B)=>A.every((r,i)=>r.every((x,j)=>x===B[i][j]));
function op(A,i,s){for(let j=0;j<=i;j++)A[j][i+1]=mod(A[j][i+1]+s*A[j][i])}
function ev(w){let A=I();for(let [i,s] of w)op(A,i,s);return A}
function block(h,i){let s=Math.ceil(m**(1/h));while(s**h<m)s++;let C=s**h-1,sg=Array.from({length:h},()=>rnd(2)?1:-1),flip=sg.reduce((a,b)=>a*b,1)<0;
return {h,i,w:u=>sel(h,s,flip?C-u:u).map(x=>[x+i,sg[x]])}}
function rootV(P,i,h){let Z=I();Z[i][i+h]=1;let A=mul(mul(P,Z),inv(P));return A.map((r,i)=>r.map((x,j)=>mod(x-(i===j))))}
function Y(V,u){return V.map((r,i)=>r.map((x,j)=>mod(u*x+(i===j))))}
let low=[],high=[],Hbase=I(),Lbase=I(),connect=[];
for(let h=3;h<K;h++)for(let i=0;i+h<n;i++){let b=block(h,i);b.V=rootV(Lbase,i,h);low.push(b);Lbase=mul(Lbase,ev(b.w(0)))}
for(let j=K;j<n;j++){let conn=[];for(let c=j-1;c>=K;c--)conn.push([c,rnd(2)?1:-1]);connect.push(conn);Hbase=mul(Hbase,ev(conn));
for(let i=0;i<=j-K;i++){let b=block(K,i);b.j=j;b.V=rootV(Hbase,i,K);let V=b.V;for(let a=0;a<n;a++)for(let b=0;b<n;b++)if((a>i||b>j)&&V[a][b])throw Error("pivot support");if(V[i][j]!==1&&V[i][j]!==m-1)throw Error("pivot unit");high.push(b);Hbase=mul(Hbase,ev(b.w(0)))}}
let T=I();for(let i=0;i<n;i++)for(let j=i+3;j<n;j++)T[i][j]=rnd(m);
let P=I();for(let b of low){let R=mul(inv(P),T);b.u=R[b.i][b.i+b.h];P=mul(P,Y(b.V,b.u))}
let A=mul(inv(Lbase),mul(mul(inv(P),T),Lbase));for(let i=0;i<high.length;i++){} // reverse triangular elimination
for(let k=high.length-1;k>=0;k--){let b=high[k],v=b.V[b.i][b.j];b.u=mod(v*A[b.i][b.j]);A=mul(A,Y(b.V,-b.u))}
if(!eq(A,I()))throw Error("elimination");
let LR=I();for(let b of low)LR=mul(LR,ev(b.w(b.u)));
let HR=I(),q=0;for(let j=K;j<n;j++){HR=mul(HR,ev(connect[j-K]));for(let i=0;i<=j-K;i++){let b=high[q++];HR=mul(HR,ev(b.w(b.u)))}}
let recovered=mul(mul(LR,HR),inv(mul(Lbase,Hbase)));if(!eq(recovered,T))throw Error("full reservoir");
return low.length+high.length;
}
let rcases=0,blocks=0;for(let d=3;d<=8;d++)for(let K=3;K<=Math.min(6,d);K++)for(let m of [2,3,4,5,6,9,11])for(let z=0;z<4;z++){blocks+=test(d,K,m);rcases++}
console.log(JSON.stringify({scases,rcases,blocks,status:"PASS"}));

