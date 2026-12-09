"use strict";
// Exact directed cover: short-middle reflected three-novel contactless crossing.
const S=1n<<55n;
const Dn=(p,q)=>{if(q<0n)return Dn(-p,-q);return p>=0n?p/q:-((-p+q-1n)/q);},
 Up=(p,q)=>-Dn(-p,q);
const K=i=>[BigInt(i)*S,BigInt(i)*S], add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=(...a)=>a.reduce((x,y)=>x<y?x:y), max=(...a)=>a.reduce((x,y)=>x>y?x:y);
const abs=a=>a[0]>=0n?a:a[1]<=0n?neg(a):[0n,max(-a[0],a[1])];
const mul=(a,b)=>{let q=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [Dn(min(...q),S),Up(max(...q),S)];};
const times=(a,n)=>mul(a,K(n));
const sq=a=>{const b=abs(a);return [Dn(b[0]**2n,S),Up(b[1]**2n,S)];};
const div=(a,b)=>{if(b[0]<=0n&&b[1]>=0n)throw "zero division";
 const as=[a[0],a[1]],bs=[b[0],b[1]];
 return [min(...as.flatMap(x=>bs.map(y=>Dn(x*S,y)))),max(...as.flatMap(x=>bs.map(y=>Up(x*S,y))))];};
function isqrt(a){if(a<0n)throw "negative isqrt";if(a<=1n)return a;let x=1n<<BigInt((a.toString(2).length+1)>>1);
 while(true){let y=(x+a/x)>>1n;if(y>=x)return x;x=y;}}
const sqrt=a=>a[1]<0n?null:[isqrt(max(a[0],0n)*S),isqrt(a[1]*S)+1n];
const con=(a,b)=>[max(a[0],b[0]),min(a[1],b[1])], meets=(a,b)=>a[0]<=b[1]&&b[0]<=a[1], zero=a=>a[0]<=0n&&a[1]>=0n;
const ratI=(p,q)=>[Dn(BigInt(p)*S,BigInt(q)),Up(BigInt(p)*S,BigInt(q))];
const hull=(a,b)=>[min(a[0],b[0]),max(a[1],b[1])];
const inside=(a,b)=>a[0]>=b[0]&&a[1]<=b[1], pos=a=>a[1]>0n;
const ds=(P,Q)=>add(sq(sub(P[0],Q[0])),sq(sub(P[1],Q[1])));

const half=ratI(1,2), quarter=ratI(1,4);
const plus=(x,y)=>x.map((a,i)=>add(a,y[i])), vscale=(x,l)=>x.map(a=>mul(a,l)),
 area=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const clip=(a,b)=>con(a,b);
const less=(a,b)=>a[0]<b[1], obst=(d,C)=>!C.some(q=>meets(q,d));

function ph(T,s,i,j){
 if(i===3||i===1&&j<=1||i===2&&j<=2)return;
 const C=sqrt(sub(K(1),sq(T))),c=sqrt(sub(K(1),sq(s)));
 if(!pos(sub(T,sub(times(s,3),times(mul(s,sq(s)),4)))))return;
 const cs=sub(c,C), b=times(sq(s),4),a=add(sq(cs),sq(sub(T,s))),g=add(sq(cs),sq(add(T,s))),d=times(sq(T),4);
 const old=[b,a,g,d]; const X=[C,c,c,C],Y=[neg(T),neg(s),s,T];
 const rt=sqrt(sub(old[j],sq(add(half,Y[i]))));if(!rt)return;
 const h=sub(X[i],rt); if(!pos(h)||!less(h,C))return;
 const r=add(sq(h),quarter);if(!less(r,K(1)))return;
 let n=X.map((x,k)=>add(sq(sub(x,h)),sq(add(half,Y[k]))));
 n[i]=old[j];
 if(!less(n[3],K(1))||n.some((x,k)=>k&& !less(n[k-1],x)))return;
 const nov=n.filter((_,k)=>k!==i), pal=old.concat(nov,[K(1)]);
 if(obst(r,old.concat(nov)))return;
 const R=[[K(0),K(0)],[C,neg(T)],[c,neg(s)],[c,s],[C,T],[h,neg(half)],[h,half]];
 return {r,pal,R,h,T,s,i,j,old,n,C,c};
}
function dmax(R){return sq([R[0][1]-R[0][0],R[0][1]-R[0][0]])[1]+sq([R[1][1]-R[1][0],R[1][1]-R[1][0]])[1];}
function bounding(X,Y){return X.map((x,i)=>[min(x[0],Y[i][0]),max(x[1],Y[i][1])]);}
function cluster(pts,limit){
  if(limit<=0n)return pts.length;
  let out=[];
  for(let P of pts){
    for(let i=0;i<=out.length;i++){
      if(i===out.length){out.push(P);break;}
      const Q=bounding(P,out[i]);
      if(dmax(Q)<limit){out[i]=Q;break;}
    }
  }
  return out.length;
}

const RATIO=[hullQ(37,20,19,10),hullQ(59,20,299,100)];
function hullQ(a,b,c,d){return [ratI(a,b)[0],ratI(c,d)[1]];}
function comb(A,k,j=0){return k===0?[[]]:Array.from({length:A.length-j-k+1},(_,n)=>A[j+n]).flatMap((v,i)=>comb(A,k-1,j+i+1).map(s=>[v,...s]));}
const pas=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
const pss=(a,b)=>pas(a,b.map(t=>-t));
const pm=(a,b)=>a.reduce((x,u,i)=>pas(x,Array(i).fill(0n).concat(b.map(v=>u*v))),[]);
const pg=b=>{
 const E=comb([0,1,2,3],2),R=(i,j)=>((b>>E.findIndex(([x,y])=>x===i&&y===j))&1)?[0n,1n]:[1n];
 const g=(i,j)=>i===j?R(0,i).map(v=>2n*v):pss(pas(R(0,i),R(0,j)),R(i,j));
 const a=g(1,1), c=g(2,2), d=g(3,3), u=g(1,2),v=g(1,3),w=g(2,3);
 return pss(pss(pss(pas(pm(pm(a,c),d),pm(pm(u,v),w).map(x=>2n*x)),pm(a,pm(w,w))),pm(c,pm(v,v))),pm(d,pm(u,u)));
};
function gram(){
 const forms=Array.from({length:64},(_,i)=>pg(i)), Q=comb([0,1,2,3,4],4), E=comb([0,1,2,3,4],2),
 maps=Q.map(a=>comb(a,2).map(([x,y])=>E.findIndex(([v,w])=>v===x&&w===y))),
 tests=Array.from({length:1024},(_,m)=>maps.map(M=>M.reduce((x,k,j)=>x+(((m>>k)&1)<<j),0)));
 let n=0;
 for(const [a,b] of RATIO)for(let i=0n;i<1024n;i++){
  const A=[Dn((1024n-i)*a+i*b,1024n),Up((1023n-i)*a+(i+1n)*b,1024n)];
  const ok=forms.map(f=>zero([...f].reverse().reduce((p,c)=>add(mul(p,A),K(c)),K(0))));
  if(tests.some(T=>T.every(i=>ok[i])))throw "5-point Gram remainder";
  n++;
 }
 return n;
}
const around=(x,t)=>[x[0]-t[1],x[1]+t[1]], width=ratI(1,100);

function limiting(J,Q){
 const {r,pal,R,h,T,s,i,j,old,n,C,c}=J;
 if(s[1]>ratI(1,5000)[0])return false;
 const sets=[[R[0],R[3],R[1],R[4],R[5],R[6]],
             [R[0],R[3],bounding(R[1],R[5]),bounding(R[4],R[6])]];
 for(let k=0;k<2;k++){
  if(k===1&&T[0]<ratI(2499,5000)[1])continue;
  const V=sets[k].map(P=>P.map(a=>around(a,width))), mx=max(...V.map(dmax));
  if(R.concat(Q).some(p=>!V.some(q=>inside(p[0],q[0])&&inside(p[1],q[1]))))continue;
  if(k===0){
   if(pal.filter(d=>d[0]<=mx).length>1)continue;
   // A singleton long label connecting two neighborhoods reduces their total cap to 3.
   for(const [p,q] of comb(V,2)){
    const d=ds(p,q),els=pal.filter(a=>meets(a,d));
    if(els.length===1&&els[0][0]>mx&&4n*els[0][0]>dmax(p)+dmax(q))return 1;
   }
  } else {
   if(i!==1||j!==2||[old[1],old[2],old[3],n[2],n[3],K(1)].some(d=>d[0]<=mx))continue;
   if([old[0],old[1],old[2],n[0],n[2]].some(z=>meets(r,z)))continue;
   const eta=sub(half,T), h2=sqrt(sub(old[3],quarter));
   if(!h2)continue;
   const Z=[[n[3],div(C,add(K(1),T))],[old[3],div(add(C,h2),times(add(half,T),5))]];
   const ok=Z.every(([b,v])=>{
    if(!meets(b,r))return true;
    const w=div(eta,v),t=div(add(add(times(sub(c,C),2),w),mul(v,add(half,T))),add(K(1),times(T,2)));
    const d=times(sq(t),4);
    if(zero(d))return false;
    const z=div(add(K(1),sq(v)),d);
    return RATIO.some(q=>inside(z,q));
   });
   if(ok)return 2;
  }
 }
 return false;
}
const GUARDS=[0,0,0,0,0];
function countBoxes(J){
 const {r,pal,R,h,s}=J,c=R[3][0], Q=[];
 const den=times(sub(c,h),2);den[0]=max(den[0],ratI(1,48)[0]);
 if(den[0]>den[1])return 0;
 for(const rp of pal)for(const rq of pal){
  const y=mul(sub(rp,rq),half), YY=mul(add(K(1),times(s,2)),y);
  for(const ra of pal){
   const x=div(add(sub(sub(sub(rp,ra),YY),r),K(1)),den);
   const p=[x,y], z=ds(p,R[0]);
   if(!less(z,K(1))||!meets(ds(p,R[5]),rp)||!meets(ds(p,R[6]),rq)||!meets(ds(p,R[3]),ra))continue;
   if([0,1,2,4].some(i=>obst(ds(p,R[i]),pal)))continue;
   Q.push(p);
  }
 }
 if(Q.length<=9){GUARDS[0]++;return Q.length;}
 const t=limiting(J,Q);
 if(t){GUARDS[t]++;return 9;}
 const lo=pal.map(a=>a[0]).sort((a,b)=>a<b?-1:a>b?1:0);
 const k=cluster(Q,lo[0]); if(k<=9){GUARDS[3]++;return k;}
 if(3*cluster(R.concat(Q),lo[1])<=16){GUARDS[4]++;return 9;}
 return k;
}
function run(){
 console.log('gram subdivisions',gram());
 const root=[[ratI(1,6)[0],S/2n],[0n,ratI(1,5)[1]]];
 for(let i=0;i<4;i++)for(let j=0;j<4;j++){
  let tests=0,dep=0,ge=0,bx=0;
  const todo=[[...root,0]];
  while(todo.length){
   const [T,s,d]=todo.pop();tests++;dep=Math.max(dep,d);const J=ph(T,s,i,j);
   if(!J){ge++;continue;}
   if(countBoxes(J)<=9){bx++;continue;}
   if(d>=60)throw Error("unresolved phase "+i+" "+j+" "+T.join(",")+" "+s.join(","));
   if(T[1]-T[0]>s[1]-s[0]){const m=(T[0]+T[1])/2n;todo.push([[T[0],m],s,d+1],[[m,T[1]],s,d+1]);}
   else {const m=(s[0]+s[1])/2n;todo.push([T,[s[0],m],d+1],[T,[m,s[1]],d+1]);}
  }
  console.log("slot/chord "+i+"/"+j+" visits "+tests+" depth "+dep+" phase "+ge+" extension "+bx);
 }
 console.log("extension guards "+GUARDS.join(" ")+" unresolved 0");
}
run();
