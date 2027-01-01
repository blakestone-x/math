"use strict";
function run(report){
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a||1n}
function f(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero divisor");if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]}
const add=(a,b)=>f(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>f(a[0]*b[0],a[1]*b[1]),div=(a,b)=>f(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],z=f(0);
const sum=x=>x.reduce(add,z);
function C(n,k){if(k<0||k>n)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a}
function pw(a,k){return BigInt(a)**BigInt(k)}
function det(A){let n=A.length;if(!n)return f(1);A=A.map(x=>x.slice());let out=f(1);for(let i=0;i<n;i++){let j=i;while(j<n&&A[j][i][0]===0n)j++;if(j===n)return z;if(j!==i){[A[j],A[i]]=[A[i],A[j]];out=neg(out)}let p=A[i][i];out=mul(out,p);for(let j=i+1;j<n;j++){let q=div(A[j][i],p);for(let l=i+1;l<n;l++)A[j][l]=sub(A[j][l],mul(q,A[i][l]))}}return out}
const mm=(A,B)=>A.map(x=>B[0].map((_,j)=>sum(x.map((a,l)=>mul(a,B[l][j])))));
const eye=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>f(i===j?1:0)));
function HH(v){let d=v.reduce((a,b)=>a+b*b,0);return v.map((x,i)=>v.map((y,j)=>sub(f(i===j?1:0),f(2*x*y,d))))}
function idx(I,n){return Array.from({length:n},(_,i)=>i).filter(i=>I&(1<<i))}
const minor=(A,I)=>{let v=idx(I,A.length);return det(v.map(i=>v.map(j=>A[i][j])))};
let checks={projection:0,down:0,harmonic:0,sign:0,numerator:0,norm:0,equality:0},cases=0;
function test(B,msg,kind){checks[kind]++;if(!B)throw Error(msg)}
for(let n=2;n<=8;n++){
 let lev=Array.from({length:n+1},()=>[]);for(let I=0;I<1<<n;I++)lev[idx(I,n).length].push(I);
 const lift=(h,j,I)=>sum(lev[j].filter(J=>(J&I)===J).map(J=>h[J]));
 const A0=eye(n),v=Array.from({length:n},(_,i)=>(i+1)%3+1),u=Array.from({length:n},(_,i)=>(i*i+2)%5-2);
 let Qs=[A0,HH(v),mm(HH(v),HH(u))];
 // exact uniform rank-one projection from normalized all-ones vector
 for(let r=1;r<n;r++){
 let Ps=Qs.map(Q=>Q.map((x,i)=>Q.map(y=>sum(x.slice(0,r).map((a,j)=>mul(a,y[j]))))));
 if(r===1||r===n-1)Ps.push(A0.map((x,i)=>x.map((_,j)=>r===1?f(1,n):sub(f(i===j?1:0),f(1,n)))));
 for(let P of Ps){
 let P2=mm(P,P);for(let i=0;i<n;i++)for(let j=0;j<n;j++)test(eq(P[i][j],P2[i][j]),"projection","projection");
 let ds=lev.map(L=>Object.fromEntries(L.map(I=>[I,minor(P,I)])));
 for(let s=1;s<=r;s++)for(let I of lev[s-1])test(eq(sum(lev[s].filter(J=>(J&I)===I).map(J=>ds[s][J])),mul(f(r-s+1),ds[s-1][I])),"down","down");
 let hs=[];for(let j=0;j<=Math.min(r,n-r);j++){
 hs[j]=Object.fromEntries(lev[j].map(I=>[I,sub(ds[j][I],sum(Array.from({length:j},(_,l)=>mul(f(C(r-l,j-l),C(n-2*l,j-l)),lift(hs[l],l,I)))))]));
 if(j)for(let I of lev[j-1])test(sum(lev[j].filter(J=>(J&I)===I).map(J=>hs[j][J]))[0]===0n,"harmonic","harmonic")
 }
 for(let s=0;s<=r;s++)for(let I of lev[s]){
 let z1=sum(Array.from({length:Math.min(s,n-s,r,n-r)+1},(_,j)=>mul(f(C(r-j,s-j),C(n-2*j,s-j)),lift(hs[j],j,I))));
 test(eq(z1,ds[s][I]),"decomposition","harmonic")}
 for(let k=1;k<n;k++)for(let [a,b] of [[1,1],[2,7],[9,2]]){
 cases++;const d=Math.min(k,n-k,r,n-r),K=P.map((x,i)=>x.map((p,j)=>add(f(i===j?a:0),mul(f(b),p))));
 let w=lev[k].map(I=>minor(K,I)),w1=lev[k+1].map(I=>minor(K,I)),y=div(mul(f(k+1),sum(w1)),sum(w));
 const W=Array.from({length:Math.min(k,r)+1},(_,s)=>f(pw(a,k-s)*pw(b,s)*C(k,s)*C(r,s),C(n,s)));
 const mean=div(sum(W.map((x,s)=>mul(f(s),x))),sum(W));
 let A=[z];
 for(let j=1;j<=d;j++){
 A[j]=mul(f(a+b),sum(Array.from({length:Math.min(k,r)-j+1},(_,t)=>{let s=j+t;return mul(sub(mean,f(s)),f(pw(a,k-s)*pw(b,s)*C(k-j,t)*C(r-j,t),C(n-2*j,t)))})));
 test(A[j][0]<0n,"sign","sign")
 }
 let F=[];
 for(let z0=0;z0<lev[k].length;z0++){
 let I=lev[k][z0],Fi=sub(sum(lev[k+1].filter(J=>(J&I)===I).map(J=>w1[lev[k+1].indexOf(J)])),mul(y,w[z0]));
 let pred=sum(Array.from({length:d},(_,t)=>mul(A[t+1],lift(hs[t+1],t+1,I))));
 test(eq(Fi,pred),"numerator","numerator");F.push(Fi)
 }
 const nrm1=sum(F.map(x=>mul(x,x))),nrm2=sum(Array.from({length:d},(_,t)=>{let j=t+1;return mul(mul(mul(A[j],A[j]),f(C(n-2*j,k-j))),sum(lev[j].map(I=>mul(hs[j][I],hs[j][I]))))}));
 test(eq(nrm1,nrm2),"norm","norm");
 let equal=F.every(x=>x[0]===0n),constant=true;
 for(let j=1;j<=d;j++)for(let I of lev[j])if(!eq(ds[j][I],f(C(r,j),C(n,j))))constant=false;
 test(equal===constant&&!(d>=3&&equal),"equality","equality");
 }}}
}
report({status:"PASS",cases,checks,total:Object.values(checks).reduce((x,y)=>x+y,0)})
}
run(x=>process.stdout.write(JSON.stringify(x,null,2)+"\n"));
