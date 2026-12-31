"use strict";
const gcd=(a,b)=>{if(a<0n)a=-a;while(b){let r=a%b;a=b;b=r;}return a;};
function f(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}if(!b)throw Error("zero denominator");let d=gcd(a,b);return [a/d,b/d];}
const F=n=>[f(n),f(n)], cmp=(x,y)=>x[0]*y[1]-x[1]*y[0], a=(x,y)=>f(x[0]*y[1]+x[1]*y[0],x[1]*y[1]), n=x=>f(-x[0],x[1]), m=(x,y)=>f(x[0]*y[0],x[1]*y[1]), d=(x,y)=>f(x[0]*y[1],x[1]*y[0]), min=(...z)=>z.reduce((x,y)=>cmp(x,y)<=0?x:y), max=(...z)=>z.reduce((x,y)=>cmp(x,y)>=0?x:y);
const plus=(x,y)=>[a(x[0],y[0]),a(x[1],y[1])], minus=(x,y)=>[a(x[0],n(y[1])),a(x[1],n(y[0]))], times=(x,y)=>{let z=[m(x[0],y[0]),m(x[0],y[1]),m(x[1],y[0]),m(x[1],y[1])];return[min(...z),max(...z)]}, square=x=>{let z=[m(x[0],x[0]),m(x[1],x[1])];return [cmp(x[0],f(0))<=0&&cmp(x[1],f(0))>=0?f(0):min(...z),max(...z)]}, reciprocal=x=>{if(cmp(x[0],f(0))<=0)throw Error("not positive");return[d(f(1),x[1]),d(f(1),x[0])]}, divide=(x,y)=>times(x,reciprocal(y)), sum=(...z)=>z.reduce(plus,F(0)), ratioLower=(x,y)=>{if(cmp(x[0],f(0))<0||cmp(y[1],f(0))<=0)throw Error("sign assumption");return d(x[0],y[1]);}, sumQ=(...z)=>z.reduce(a,f(0)), one=f(1), target=f(601,100);
function certify(box,kind){
 const [A,B,R]=box,q=minus(F(1),square(R)),K=[max(A[0],B[0]),max(A[1],B[1])],ca=times(q,square(reciprocal(A))),cb=times(q,square(reciprocal(B))),c=divide(plus(F(1),R),times(F(2),square(K)));
 const corner=(z,C)=>a(ratioLower(square(plus(F(1),z)),minus(F(1),C)),n(one));
 const planar=ratioLower(F(2),plus(F(1),R));
 const triPlane=ratioLower(sum(A,B,times(F(2),R)),q);
 const vA=minus(plus(q,A),reciprocal(B)),vB=minus(plus(q,B),reciprocal(A));
 let M,G;
 if(kind==="cut"){
   M=sumQ(planar,corner(reciprocal(A),ca),corner(reciprocal(B),cb),corner(reciprocal(K),c));
   if(cmp(M,target)>=0)return 1;
   let det=minus(times(plus(F(1),A),plus(F(1),B)),square(minus(F(1),R)));
   let den=sum(times(plus(F(1),B),square(A)),times(F(2),times(minus(F(1),R),times(A,B))),times(plus(F(1),A),square(B)));
   G=sumQ(triPlane,ratioLower(vA,minus(square(A),q)),ratioLower(vB,minus(square(B),q)),ratioLower(det,times(den,minus(F(1),c))));
 }else{
   let b0=reciprocal(B),a0=times(plus(F(1),b0),reciprocal(A)),C=times(q,square(a0));
   if(cmp(C[0],one)>=0)return 3;
   M=sumQ(planar,corner(plus(a0,b0),C),corner(b0,cb));
   if(cmp(M,target)>=0)return 1;
   G=sumQ(triPlane,ratioLower(times(vA,square(a0)),minus(F(1),C)),ratioLower(vB,minus(square(B),q)));
 }
 return cmp(G,target)>=0?2:0;
}
for(let kind of ["cut","small"]){
 let nodes=0,counts=[0,0,0,0],depth=0;
 function rec(B,k=0){
  if(++nodes>2000000||k>90)throw Error("unresolved");depth=Math.max(depth,k);
  let v=certify(B,kind);if(v){counts[v]++;return;}
  // Cyclic relative-coordinate bisection, not author's longest-axis schedule.
  let axis=k%3,lo=B[axis][0],hi=B[axis][1],mid=d(a(lo,hi),f(2));
  let X=B.slice(),Y=B.slice();X[axis]=[lo,mid];Y[axis]=[mid,hi];rec(X,k+1);rec(Y,k+1);
 }
 rec([[f(1),f(7)],[f(1),f(7)],[f(-11,16),f(0)]]);
 if(nodes!==2*(counts[1]+counts[2]+counts[3])-1)throw Error("tree");
 console.log(JSON.stringify({kind,nodes,counts,depth}));
}