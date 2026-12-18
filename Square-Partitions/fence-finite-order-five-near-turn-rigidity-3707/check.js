'use strict';
// Exact enclosure of the fifth coefficient of the marked determinant at L=1.
// Fixed-point integers enclose every real quantity with denominator 10^65.
// Node.js, no dependencies. See the proof for why this coefficient is decisive.
const Q=10n**65n;
function fl(x,y){if(y<0n)return fl(-x,-y);let r=x/y;if(x<0n&&x%y)r--;return r}
const ce=(x,y)=>-fl(-x,y), qi=(a,b=1n)=>[fl(BigInt(a)*Q,BigInt(b)),ce(BigInt(a)*Q,BigInt(b))];
const ia=(a,b)=>[a[0]+b[0],a[1]+b[1]], ineg=a=>[-a[1],-a[0]], is=(a,b)=>ia(a,ineg(b));
const im=(a,b)=>{let w=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]].sort((x,y)=>x<y?-1:x>y?1:0);return[fl(w[0],Q),ce(w[3],Q)]};
function id(a,b){if(b[0]<=0n&&b[1]>=0n)throw Error('zero divisor');const w=[];for(const x of a)for(const y of b)w.push([fl(x*Q,y),ce(x*Q,y)]);return[w.reduce((r,c)=>r<c[0]?r:c[0],w[0][0]),w.reduce((r,c)=>r>c[1]?r:c[1],w[0][1])];}
const eps=[-1n,1n], iz=qi(0), izr=qi(1);
function atanInv(k){
 let s=iz;for(let j=0;j<75;j++)s=ia(s,qi(j%2?-1:1,BigInt(2*j+1)*BigInt(k)**BigInt(2*j+1)));
 if(BigInt(151)*BigInt(k)**151n<=Q)throw Error('atan remainder bound');
 // The first omitted term bounds the alternating remainder.
 return ia(s,eps);
}
const pi=is(im(qi(16),atanInv(5)),im(qi(4),atanInv(239)));
function trig(x,sine){
 let term=sine?x:izr, a=iz, xx=im(x,x);
 for(let j=0;j<110;j++){
   a=ia(a,term);
   let e=2*j+(sine?1:0);term=id(ineg(im(term, xx)),qi((e+1)*(e+2)));
 }
 let f=1n;for(let k=2n;k<=220n;k++)f*=k;
 if(x[0]<0n||x[1]>=7n*Q||7n**220n*Q>=f)throw Error('trig remainder bound');
 // For 0<=x<7 every unsigned term after the first omitted one decreases,
 // and the sine remainder is smaller than the cosine remainder bound 7^220/220!.
 return ia(a,eps);
}
const N=6,z0=[iz,iz], cx=(r,i=0)=>[qi(r),qi(i)], ad=(a,b)=>[ia(a[0],b[0]),ia(a[1],b[1])], neg=a=>[ineg(a[0]),ineg(a[1])], sub=(a,b)=>ad(a,neg(b)), u=(a,b)=>[is(im(a[0],b[0]),im(a[1],b[1])),ia(im(a[0],b[1]),im(a[1],b[0]))], div=(a,b)=>{let d=ia(im(b[0],b[0]),im(b[1],b[1]));return u(a,[id(b[0],d),id(ineg(b[1]),d)])},sc=(a,r)=>u(a,cx(r));
const rat=(a,b)=>[qi(a,b),iz], real=a=>[a,iz];
const p0=()=>Array(N+1).fill(z0), constant=a=>[a,...Array(N).fill(z0)], basis=(k,a)=>p0().map((x,i)=>i===k?a:x);
const pa=(p,q)=>p.map((x,i)=>ad(x,q[i])), ps=(p,q)=>p.map((x,i)=>sub(x,q[i])), pm=(p,q)=>p.map((x,i)=>p.slice(0,i+1).reduce((s,v,j)=>ad(s,u(v,q[i-j])),z0)), pc=(p,a)=>p.map(v=>u(v,a)), pd=(p,q)=>{let r=p0();for(let i=0;i<=N;i++)r[i]=div(p.slice(0,i+1).reduce((s,v,j)=>j?sub(s,u(q[j],r[i-j])):s,p[i]),q[0]);return r},comp=(p,q)=>p.reduceRight((s,x)=>pa(pm(s,q),constant(x)),p0());
const OW=Array.from({length:5},(_,i)=>{if(!i)return cx(1);let t=im(qi(2*i,5),pi);return[trig(t,false),trig(t,true)]});
const W=i=>OW[((i%5)+5)%5];
function exp0(p){let ans=constant(cx(1)),pow=ans;for(let k=1;k<=N;k++){pow=pc(pm(pow,p),rat(1,k));ans=pa(ans,pow);}return ans;}
function fac(k){let a=1;for(let j=2;j<=k;j++)a*=j;return a}
function coeffFunc(p){
 let t=im(qi(p,5),pi), S=trig(t,true), T=trig(t,false), LL=im(qi(5-2*p,5),pi);
 let sin=p0().map((x,k)=>real(id([S,T,ineg(S),ineg(T)][k%4],qi(fac(k)))));
 let cos=p0().map((x,k)=>real(id([T,ineg(S),ineg(T),S][k%4],qi(fac(k)))));
 let A=pd(cos,pm(sin,pa(constant(real(LL)),basis(1,cx(-2)))));
 let D=pc(pm(pd(sin,cos),p0().map((x,k)=>k<N?sc(A[k+1],k+1):z0)),rat(-1,2));
 return {A,D,C:ps(A,D)};
}
function compute(p){
 const l=p===1?2:1, f=coeffFunc(p),params=[z0,cx(1),z0,z0,z0,z0,z0];
 const X=i=>params.map((v,k)=>u(v,W(l*k*i)));
 function closure(s){
   let sum=p0(),prefix=p0();
   for(let i=0;i<5;i++){
      const Xi=X(i),edge=ps(pc(exp0(pc(Xi,cx(0,2*s))),W(p*s)),constant(cx(1)));
      sum=pa(sum,pc(pm(pm(comp(f.A,Xi),exp0(pc(prefix,cx(0,2*s)))),edge),W(p*i*s)));
      prefix=pa(prefix,Xi);
   }
   return sum;
 }
 for(const k of [2,3]){
   const s=[1,-1].find(s=>((p*s+l*k)%5+5)%5===0);
   const h0=closure(s)[k];params[k]=cx(1);const h1=closure(s)[k];
   params[k]=neg(div(h0,sub(h1,h0)));
 }
 const D=[],C=[];for(let i=0;i<5;i++){D.push(comp(f.D,X(i)));C.push(comp(f.C,X(i)));}
 const arr=Array.from({length:5},(_,i)=>Array.from({length:5},(_,j)=>i===j?ps(C[i],C[(i+4)%5]):j===(i+1)%5?D[i]:j===(i+4)%5?pc(D[j],cx(-1)):p0()));
 function det(rows,cols){if(!rows.length)return constant(cx(1));return cols.reduce((ans,c,j)=>pa(ans,pc(pm(arr[rows[0]][c],det(rows.slice(1),cols.filter(x=>x!==c))),cx(j%2?-1:1))),p0());}
 return det([0,1,2,3,4],[0,1,2,3,4])[5];
}
for(const p of [1,2]){
 const d=compute(p), b=p===1?[qi(-161,100000),qi(-160,100000)]:[qi(-57,1000000),qi(-56,1000000)];
 if(!(b[0][1]<d[1][0]&&d[1][1]<b[1][0]))throw Error('failed sign enclosure');
 if(!(d[0][0]<=0n&&d[0][1]>=0n))throw Error('real enclosure failed');
 console.log('PASS winding '+p+': certified imaginary interval within requested rational bracket.');
 console.log(JSON.stringify(d.map(x=>x.map(v=>v.toString()))));
}
