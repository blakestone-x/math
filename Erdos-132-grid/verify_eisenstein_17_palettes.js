'use strict';
// Node >=18. Exact real squared palettes for a rhombus and common trio, and for two common trios.
const assert=require('node:assert/strict');
let RAD=2n;
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;}
function F(a,b=0n,d=1n){a=BigInt(a);b=BigInt(b);d=BigInt(d);assert(d!==0n);if(d<0n){a=-a;b=-b;d=-d;}let g=gcd(gcd(a,b),d);return[a/g,b/g,d/g];}
function sum(a,b){return F(a[0]*b[2]+b[0]*a[2],a[1]*b[2]+b[1]*a[2],a[2]*b[2]);}
function neg(a){return[-a[0],-a[1],a[2]];}
function diff(a,b){return sum(a,neg(b));}
function mul(a,b){return F(a[0]*b[0]+RAD*a[1]*b[1],a[0]*b[1]+a[1]*b[0],a[2]*b[2]);}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1]&&a[2]===b[2];}
function sign(a){let x=a[0],y=a[1];if(x===0n)return y<0n?-1:y>0n?1:0;if(y===0n||((x>0n)===(y>0n)))return x>0n?1:-1;let c=x*x-RAD*y*y;return (x>0n?1:-1)*(c>0n?1:c<0n?-1:0);}
function times(a,c){return mul(a,F(c));}
function squared(a){return mul(a,a);}
function norm(x,y){return sum(squared(x),times(squared(y),3n));}
function tokey(a){return a.join('/');}
function rootInt(n){if(n<0n)return null;let a=0n,b=1n;while(b*b<n)b*=2n;while(a+1n<b){let m=(a+b)/2n;if(m*m<n)a=m;else b=m;}return a*a===n?a:b*b===n?b:null;}
function roots(p){
 let [c,b,a]=p;
 if(a===0n)return b===0n?(c===0n?null:[]):[[2n,F(-c,0n,b)]];
 let D=b*b-4n*a*c;if(D<0n)return[];
 let sr=rootInt(D);
 if(sr!==null)return sr===0n?[[2n,F(-b,0n,2n*a)]]:[[2n,F(-b+sr,0n,2n*a)],[2n,F(-b-sr,0n,2n*a)]];
 return [[D,F(-b,1n,2n*a)],[D,F(-b,-1n,2n*a)]];
}
function coef(m,j,b){const k=Number((BigInt(m)/BigInt(b)**BigInt(j))%BigInt(b));return k;}
function admissible(U,w,z,B,A){let L=[U,sum(U,w),sum(U,z)];return sign(U)>0&&sign(diff(F(B),L.at(-1)))>0&&L.every(x=>!eq(x,F(A)));}

const trioProfiles=s=>{
 const t=8n-4n*s;
 return Array.from({length:8},(_,m)=>{
  let b=[0,1,2].map(i=>BigInt(coef(m,i,2))),u=b[1]-b[0],v=b[2]-b[0];
  return {m,b:b[0],x:-3n*u,y:-2n*v+s*u,t};
 });
};
const trioPos=(m,w)=>[mul(sum(F(12n),times(w,m.x)),F(1n,0n,12n)),mul(sum(F(m.t),times(w,m.y)),F(1n,0n,12n))];
const trioU=(m,w)=>diff(norm(...trioPos(m,w)),times(w,m.b));
const trioCounts={};
for(let s of [1n,-1n]){
 const P=trioProfiles(s);const good=[];
 for(let a=0;a<8;++a)for(let b=a+1;b<8;++b)for(let c=b+1;c<8;++c){
   const C=[P[a],P[b],P[c]];
   if(C.every(p=>p.m===0)||C.every(p=>p.m===7))continue;
   const dx=C[0].x-C[1].x,dy=C[0].y-C[1].y,N=dx*dx+3n*dy*dy;
   if(N===0n)continue; // same projected coordinates for every nonzero shift
   for(let l of [4n,12n])for(let [rad,w] of roots([-144n*l,0n,N])){
      RAD=rad;
      if(sign(w)<=0)continue;
      const U=trioU(C[0],w),V=sum(U,w);
      if(sign(U)<=0||sign(diff(F(12n),V))<=0||eq(U,F(4n))||eq(V,F(4n)))continue;
      if(!C.every(p=>eq(trioU(p,w),U)))continue;
      let D=[],A=C.map(p=>trioPos(p,w));
      for(let i=0;i<3;++i)for(let j=0;j<i;++j)D.push(norm(diff(A[i][0],A[j][0]),diff(A[i][1],A[j][1])));
      if(!D.every(d=>eq(d,F(4n))||eq(d,F(12n)))||D.filter(d=>eq(d,F(12n))).length>1)continue;
      assert(s===1n&&eq(U,F(4n,0n,3n))&&eq(w,F(4n)));
      good.push([a,b,c]);
   }
 }
 trioCounts[String(s)]=good;
}
assert.deepEqual(trioCounts,{'1':[[1,2,4]],'-1':[]});
console.log({trioCounts});

const unit=p=>[BigInt(p===1),BigInt(p===2)];
const vadd=(a,b)=>[a[0]+b[0],a[1]+b[1]],vsub=(a,b)=>[a[0]-b[0],a[1]-b[1]];
const det=(a,b)=>a[0]*b[1]-a[1]*b[0];
const M=Array.from({length:81},(_,m)=>{
 let p=[0,1,2,3].map(i=>coef(m,i,3)),[a,b,c,d]=p.map(unit);
 return {m,p,a,x:vsub(a,b),y:vsub(c,d),L:vsub(vadd(a,b),vadd(c,d))};
}).filter(p=>p.L[0]||p.L[1]);
const lin=(a,w,z)=>sum(times(w,a[0]),times(z,a[1]));
const position=(p,w,z)=>[mul(lin(p.x,w,z),F(1n,0n,12n)),mul(lin(p.y,w,z),F(1n,0n,12n))];
const base=(p,w,z)=>{let [x,y]=position(p,w,z);return diff(norm(sum(x,F(3n)),y),lin(p.a,w,z));};
function accept(P,w,z,kind){
 if(sign(w)<=0||sign(diff(z,w))<=0)return;
 if(new Set(P.flatMap(p=>p.p)).size!==3)return;
 if(!P.every(p=>eq(lin(p.L,w,z),F(12n))))return;
 const U=base(P[0],w,z);if(!P.every(p=>eq(base(p,w,z),U))||!admissible(U,w,z,36n,12n))return;
 let C=P.map(p=>position(p,w,z)),D=[];
 for(let i=0;i<3;++i)for(let j=0;j<i;++j){let d=norm(diff(C[i][0],C[j][0]),diff(C[i][1],C[j][1]));if(!eq(d,F(12n))&&!eq(d,F(36n)))return;D.push(d);}
 let L=D.map(d=>Number(d[0])).sort((a,b)=>a-b);
 if(L.filter(d=>d===36).length>1)return;
 assert(eq(U,F(4n))&&eq(w,F(12n))&&eq(z,F(24n)));
 assert.equal(kind,'independent');
 accepted[String(L)]=(accepted[String(L)]||0)+1;
}
const peval=(p,t)=>sum(F(p[0]),mul(t,sum(F(p[1]),times(t,p[2]))));
const pdiff=(a,b)=>a.map((x,i)=>x-b[i]);
const pairNorm=(X,Y)=>[X[0]*X[0]+3n*Y[0]*Y[0],2n*(X[0]*X[1]+3n*Y[0]*Y[1]),X[1]*X[1]+3n*Y[1]*Y[1]];
const accepted={};let checked=0,independent=0,oneLine=0,generic=0;
for(let i=0;i<M.length;++i)for(let j=0;j<i;++j)for(let k=0;k<j;++k){
 const P=[M[i],M[j],M[k]],L=P[0].L;checked++;
 let m=-1,D=0n;
 for(let t=1;t<3;++t)if((D=det(L,P[t].L))!==0n){m=t;break;}
 if(m>=0){independent++;const R=P[m].L;accept(P,F(12n*(R[1]-L[1]),0n,D),F(12n*(L[0]-R[0]),0n,D),'independent');continue;}
 if(!P.every(p=>p.L[0]===L[0]&&p.L[1]===L[1]))continue;
 oneLine++;const [a,b]=L,sgn=v=>v<0n?-1n:1n,d=(b||a)*sgn(b||a);
 let W=b?[0n,d]:[12n*sgn(a),0n],S=b?[12n*sgn(b),-a*sgn(b)]:[0n,d];
 const scaled=f=>[f[0]*W[0]+f[1]*S[0],f[0]*W[1]+f[1]*S[1]];
 const sky=P.map(p=>({p,X:scaled(p.x),Y:scaled(p.y),col:scaled(p.a)}));
 const den=12n*d,den2=den*den;
 const u=sky.map(q=>{const f=pairNorm(q.X,q.Y);for(let i=0;i<2;++i)f[i]+=6n*den*q.X[i]-144n*d*q.col[i];f[0]+=9n*den2;return f;});
 let norms=[];
 for(let i=0;i<3;++i)for(let j=0;j<i;++j)norms.push(pairNorm(pdiff(sky[i].X,sky[j].X),pdiff(sky[i].Y,sky[j].Y)));
 let fix=norms.find(q=>q[1]||q[2]);let pool=[];
 if(fix){
   for(let l of [12n,36n])pool.push(...roots([fix[0]-l*den2,fix[1],fix[2]]));
 }else{
   if(!norms.every(q=>[12n*den2,36n*den2].includes(q[0])))continue;
   const residual=[pdiff(u[0],u[1]),pdiff(u[0],u[2])].find(q=>q.some(x=>x!==0n));
   if(residual)pool=roots(residual);else{generic++;continue;}
 }
 for(let [rad,t] of pool){RAD=rad;accept(P,mul(peval([...W,0n],t),F(1n,0n,d)),mul(peval([...S,0n],t),F(1n,0n,d)),'one-line');}
}
assert.equal(generic,0);
assert.deepEqual(accepted,{'12,12,12':6,'12,12,36':8});
console.log({masks:M.length,checked,independent,oneLine,generic,accepted});

const corePalette=[4,12,16,28,36],lineProfiles=[];
for(let a of corePalette)for(let b of corePalette){
 const c=8+2*b-a,d=8+2*c-b;
 if(!corePalette.includes(c)||!corePalette.includes(d))continue;
 const x=1-(b-a)/4,h=(a-x*x)/3;
 if(h>=0)lineProfiles.push({radii:[a,b,c,d],x,ySquared:h});
}
assert.deepEqual(lineProfiles,[
 {radii:[4,4,12,28],x:1,ySquared:1},
 {radii:[12,4,4,12],x:3,ySquared:1},
 {radii:[16,12,16,28],x:2,ySquared:4},
 {radii:[28,12,4,4],x:5,ySquared:1},
 {radii:[28,16,12,16],x:4,ySquared:4},
 {radii:[36,28,28,36],x:3,ySquared:9}
]);
console.log({lineProfiles});
