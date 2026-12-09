"use strict";
// Symmetric outer gaps (a,b,a), b>a. All variables are normalized by d=2a+b.
// Tests necessary only. Row elements are affine forms [constant,a,n_1,...,n_m,U],
// each interpreted as zero < form (strict) or zero <= form.
function verify(m,opt={}){
 const D=m+3, W=D-1,B=Array(D).fill(0n);
 const lin=(c=0,a=0)=>{let v=B.slice();v[0]=BigInt(c);v[1]=BigInt(a);return v;};
 const unit=lin();unit[W]=1n;
 const old=[lin(0,1),lin(1,-2),lin(1,-1),lin(1,0)];
 const nov=Array.from({length:m},(_,i)=>{let v=lin();v[i+2]=1n;return v;});
 const T=old.concat(nov,[unit]),S=[lin(),lin(0,1),lin(1,-1),lin(1,0)];
 const L=(v,w)=>v.map((x,i)=>x+w[i]),N=v=>v.map(x=>-x),K=(c,v)=>v.map(x=>BigInt(c)*x),sub=(v,w)=>L(v,N(w));
 const abs=x=>x<0n?-x:x;
 const g=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
 const row=(v,t=1)=>[v,t];
 const nc=(list)=>{
  const H=new Map();for(let [v,t] of list){let d=v.reduce(g,0n);if(d)v=v.map(x=>x/d);
    if(v.slice(1).every(x=>!x)){if(v[0]<0n||v[0]===0n&&t)return null;continue;}
    const k=v.join(",");if(!H.has(k)||H.get(k)[1]<t)H.set(k,[v,t]);
  }return [...H.values()];
 };
 function feas(q){
   q=nc(q); if(!q)return false;
   while(q.length){
    let cols=[];
    for(let i=1;i<D;i++){let pos=0,neg=0;for(let [v] of q){if(v[i]>0n)pos++;else if(v[i]<0n)neg++;}
      if(pos+neg)cols.push([pos*neg-pos-neg,pos*neg,i]);}
    cols.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);if(!cols.length)throw Error("empty columns");
    let i=cols[0][2],p=[],n=[],z=[];for(let r of q){if(r[0][i]>0n)p.push(r);else if(r[0][i]<0n)n.push(r);else z.push(r);}
    for(let [x,s] of p)for(let [y,t] of n)z.push([L(K(-y[i],x),K(x[i],y)),s|t]);
    q=nc(z);if(!q)return false;
   }return true;
 }
 const base=[row(lin(0,1)),row(lin(1,-3)),row(sub(unit,lin(1)))];
 for(let i=0;i<m;i++){base.push(row(sub(nov[i],i?nov[i-1]:lin())),row(sub(unit,nov[i])));}
 const labels=Array.from({length:4+m},(_,i)=>i);
 const lists=[];
 function rec(A,k){if(k===4){if(A.some(i=>i>=4))lists.push(A.slice());return;}
   if(k===3&&A.some(i=>i>=4))lists.push(A.concat(4+m));
   for(let j of labels)if(!A.includes(j))rec(A.concat(j),k+1);
 }
 rec([],0);
 const lk=(A)=>String(A);
 const point=[];
 for(let A of lists){
  let q=[];
  for(let i=1;i<4;i++){const d=sub(T[A[i]],T[A[i-1]]);
    q.push(row(d),row(sub(sub(S[i],S[i-1]),d)));
  }
  if(feas(base.concat(q)))point.push([A,q]);
 }
 // Contact rotor: if an old tag at a positive offset is no larger than its
 // star chord, then the near tag plus that offset strictly exceeds the span.
 // The nonunit old effect is uniform on 0<a<1/3, except old b vs a+b/a:
 // b>a and b<a+b, so componentwise enough in these offset rows.
 const leOld=(tag,i)=>i===1?tag===0:i===2?tag<=2:i===3?tag<=3:false;
 function rot(A){let q=[];for(let i=1;i<4;i++)if(A[i]<4&&leOld(A[i],i))q.push(row(sub(L(T[A[0]],S[i]),lin(1))));return q;}
 const rad=(A,C,sgn)=>{
  let shared=A.filter(t=>C.includes(t)),q=[];
  for(let i=0;i<shared.length;i++)for(let j=i+1;j<shared.length;j++){
    const x=shared[i],y=shared[j];
    const dd=sub(sub(S[A.indexOf(y)],S[A.indexOf(x)]),sub(S[C.indexOf(y)],S[C.indexOf(x)]));
    if(sgn)q.push(row(K(-sgn,dd)));else q.push(row(dd,0),row(N(dd),0));
  }
  return q;
 };
 const count={},res=[];
 function rotAll(A){let q=[];for(let i=1;i<4;i++)q.push([row(sub(T[A[i]],S[i])),row(sub(L(T[A[0]],S[i]),lin(1)))]);return q;}
 function disj(q,ds,i=0){if(i===ds.length)return feas(q);for(let r of ds[i])if(disj(q.concat([r]),ds,i+1))return true;return false;}
 for(let [A,aq] of point)for(let [C,cq] of point){
   if(lk(A)>lk(C))continue;
   if(new Set(A.concat(C).filter(i=>i>=4&&i<4+m)).size!==m)continue;
   const AC=A[3]===4+m,CC=C[3]===4+m,f=+AC + +CC;
   const H=(count[f]??=Array(7).fill(0));H[0]++;
   const q=base.concat(aq,cq);if(!feas(q))continue;H[1]++;
   const rr=q.concat(AC?rot(C):[],CC?rot(A):[]);
   if(!feas(rr))continue;H[2]++;
   for(let sg of [-1,0,1]){
      const qs=rr.concat(rad(A,C,sg));if(!feas(qs))continue;H[3]++;
      const strictTri=[];
      for(let i=0;i<4;i++)strictTri.push(row(sub(K(25,L(T[A[i]],T[C[3-i]])),K(24,unit))));
      if(!feas(qs.concat(strictTri)))continue;
      H[4]++;
      const same=lk(A)===lk(C);
      if(!sg&&!same&&A.some((x,i)=>x===C[i]))continue;
      if(same && (A[3]<4 || A[2]<=1))continue;
      if(!disj(qs.concat(strictTri), (AC?rotAll(C):[]).concat(CC?rotAll(A):[])))continue;
      H[5]++;
      if(AC&&C[3]<4 || CC&&A[3]<4)continue;
      H[6]++;res.push([A,C,sg]);
   }
 }
 return {m,termEach:point.length,count,res};
}

// Exact reflected leaf checks
"use strict";
// Four reflected scarce-novelty rows: exact directed phase cover + finite extension.
const F=10n**27n,Z=[0n,0n],I=[F,F],T=[2n*F,2n*F],H=[F/2n,F/2n];
const flo=(n,d)=>{if(d<0n)return flo(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d);},cei=(n,d)=>-flo(-n,d);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b),valid=x=>x[0]<=0n&&x[1]>=0n;
const meets=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const dvi=(a,b)=>{if(valid(b))throw Error("zero denominator");return [min(a.flatMap(x=>b.map(y=>flo(x*F,y)))),max(a.flatMap(x=>b.map(y=>cei(x*F,y))))];};
const dvd=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return valid(x)?[0n,a[1]]:a;};
function isqrt(x){if(x<0n)throw Error("sqrt negative");if(x===0n)return 0n;let z=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){let y=(z+x/z)/2n;if(y>=z)return z;z=y;}}
function sqrt(r){let lo=isqrt((r[0]>0n?r[0]:0n)*F),hi=isqrt(r[1]*F);if(hi*hi!==r[1]*F)hi++;return [lo,hi];}
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=14n;k++){
   tc=dvd(mul(tc,x2),(2n*k-1n)*(2n*k));ts=dvd(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):add(c,tc);s=k%2n?sub(s,ts):add(s,ts);
   if(k===13n)upper=[c[0],s[0]];
 }
 const r=[[upper[0],c[1]],[upper[1],s[1]]];cache.set(p,r);return r;
}
function point(x){const p=trig(x[0]),q=trig(x[1]);return [[q[0][0],p[0][1]],[p[1][0],q[1][1]]];}
const cap=22n*F/21n+1n, clip=x=>[x[0],x[1]<cap?x[1]:cap];
const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])], norm=x=>add(sq(x[0]),sq(x[1]));
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(T,mul(T,p[0]));

const cohort=verify(2).res.filter(([p,q])=>p.concat(q).filter(x=>x===4||x===5).length===4);
if(cohort.length!==31)throw Error("both-shared cohort");
const rows=cohort.flatMap(([p,q],i)=>String(p)===String(q)&&i!==24?[[i,p]]:[]);
if(String(rows.map(([i])=>i))!=="0,7,10,15,17,19,21,22,23,25,26,27,28,29,30")throw Error("reflected cohort");
if(String(rows.filter(([i,p])=>p[3]===6).map(([i])=>i))!=="10,19,22,23,26,28,29,30")throw Error("contact cohort");
console.log("exact reflected cohort, zero and double contacts:",7,8,"analytic rows 7,15; global algebra row 10");
const NEG=neg(H), half=H;
const mulN=(x,N)=>mul(x,[BigInt(N)*F,BigInt(N)*F]);
const addV=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])];
const scale=(a,t)=>[mul(a[0],t),mul(a[1],t)];
const closeUpper=(a,b)=>a[0]>=b[1];
const cross=(a,b)=>det(a,b);
const Sin=x=>dvi(mul(T,x),add(I,sq(x)));
const Cos=x=>dvi(sub(I,sq(x)),add(I,sq(x)));
const dot=(x,y)=>add(mul(x[0],y[0]),mul(x[1],y[1]));
const order=p=>{
 const less=Array.from({length:7},()=>Array(7).fill(false));
 const t=[0,1,2,3,6];for(let i=1;i<t.length;i++)less[t[i-1]][t[i]]=true;
 less[4][5]=less[5][6]=true;for(let i=1;i<4;i++)less[p[i-1]][p[i]]=true;
 for(let k=0;k<7;k++)for(let i=0;i<7;i++)for(let j=0;j<7;j++)if(less[i][k]&&less[k][j])less[i][j]=true;
 return less;
};
const meet=(x,y)=>meets(x,y)?[max([x[0],y[0]]),min([x[1],y[1]])]:null;
function star(u,v,p){
 if(v[0]>=u[1]||sub(sub(mulN(v,3),mul(v,sq(v))),mul(u,sub(I,mulN(sq(v),3))))[1]<=0n)return null;
 const T=Sin(u),C=Cos(u),s=Sin(v),c=Cos(v);
 if(T[0]>=half[1])return null;
 const refs=[[C,neg(T)],[c,neg(s)],[c,s],[C,T]];
 const pal=[mulN(sub(I,add(mul(C,c),mul(T,s))),2),mulN(sq(s),4),
             mulN(sub(I,sub(mul(C,c),mul(T,s))),2),mulN(sq(T),4),null,null,I];
 let h=[0n,F];
 for(let i=0;i<4;i++)if(p[i]!==4&&p[i]!==5){
   const R=sub(pal[p[i]],sq(add(half,refs[i][1])));
   if(R[1]<0n)return null;
   h=meet(h,sub(refs[i][0],sqrt(R)));
   if(!h||h[1]<=0n)return null;
 }
 const P=[h,NEG],Q=[h,half],rho=norm(P);
 if(rho[0]>=F)return null;
 const labs=refs.map(A=>norm(V(P,A)));
 for(let i=0;i<4;i++)if(p[i]===4||p[i]===5)pal[p[i]]=labs[i];
 const L=order(p);
 for(let i=0;i<7;i++)for(let j=0;j<7;j++)if(L[i][j]&&pal[i][0]>=pal[j][1])return null;
 const t=dvi(sub(u,v),add(I,mul(u,v))), ca=dvi(I,sqrt(add(I,sq(t)))), sa=mul(t,ca);
 return {refs,pal,rho,h,P,Q,L,T,C,s,c,t,ca,sa};
}
const RI=(a,b=1)=>[flo(BigInt(a)*F,BigInt(b)),cei(BigInt(a)*F,BigInt(b))];
const inside=(x,a,b)=>x[0]>=a[1]&&x[1]<=b[0];
function pentGuard(k,z,other){
 if(![19,22,23,26,28,29].includes(k))return false;
 const {pal,rho,h,P,Q,T,C,s,c,t,ca,sa,refs}=z;
 if(!inside(mulN(T,2),RI(616,1000),RI(620,1000))||t[1]>=RI(5,100)[0])return false;
 if(pal[0][1]>=RI(1,100)[0]||pal[5][0]<=RI(8,10)[1]||![1,2,3,4].every(i=>inside(pal[i],RI(35,100),RI(42,100))))return false;
 if(other.slice(2,5).every(R=>R[0]>RI(8,10)[1]))return true;
 // The high A1 incidence is above N2 and below unit; it uses the unique hidden label.
 if(other[2][0]<=RI(8,10)[1]||other[6][1]>=RI(35,100)[0])return false;
 // Then QR=a. For y_R<1/2 the rotation about A0 is +a, since w>1/2 and tan(a/2)<.05.
 if(sub(C,h)[0]<=H[1])return false;
 const sine2=mulN(mul(T,C),2),cos2=sub(sq(C),sq(T));
 const g1=mulN(sub(mul(sine2,ca),mul(cos2,sa)),2);
 const ca2=sub(sq(ca),sq(sa)),sa2=mulN(mul(ca,sa),2);
 const ca3=sub(mul(ca2,ca),mul(sa2,sa)),sa3=add(mul(sa2,ca),mul(ca2,sa));
 const g2=mulN(sub(mul(sine2,ca3),mul(cos2,sa3)),2);
 if(![g1,g2].every(g=>inside(g,RI(110,100),RI(126,100))))return false;
 const thetaSin=sub(mul(T,ca),mul(C,sa)),thetaCos=add(mul(C,ca),mul(T,sa));
 const Pinc=neg(mulN(dot(P,[thetaSin,thetaCos]),2));
 const W=V(Q,refs[0]), rot=[add(mul(W[1],ca),mul(W[0],sa)),sub(mul(W[1],sa),mul(W[0],ca))];
 const Rinc=mulN(dot(V(refs[2],refs[0]),rot),2);
 if(![Pinc,Rinc].every(r=>inside(r,RI(67,100),RI(80,100))))return false;
 // The actual low A2 incidence must stay below the high band for the exclusions.
 return other[3][1]<RI(8,10)[0];
}

function leaves(z,p,k){
 const {refs,pal,rho,h,P,Q,L}=z, U=refs[0], O=[Z,Z];
 const residual=[];
 for(let j=1;j<=3;j++){
  const v=V(refs[j],U),m=pal[[0,0,2,3][j]];
  for(let t=0;t<=5;t++){
    const qlab=p[3-j];
    if(t===qlab||L[t][qlab]||pal[t][1]<=pal[qlab][0])continue;
    if(m[0]<=0n){residual.push([j,t,"den"]);continue;}
    const r=dvi(sub(add(I,m),pal[t]),mul(T,m));
    const s2=sub(dvi(I,m),sq(r));if(s2[1]<0n)continue;
    const R=addV(addV(U,scale(v,r)),scale([neg(v[1]),v[0]],sqrt(s2)));
    if(R[0][1]<=0n||R[1][1]<=0n||R[1][0]>=half[1]||R[0][0]>=h[1])continue;
    if(cross(refs[3],R)[1]<=0n)continue;
    const other=[O,...refs,P,Q].map(A=>norm(V(R,A)));
    other[1]=I; other[j+1]=pal[t];
    if(other[0][0]>=F||other.some((A,i)=>i!==1&&A[0]>F))continue;
    if(other.slice(2,5).some((A,k)=>A[1]<=pal[p[2-k]][0]))continue;
    const absent=x=>!pal.some(y=>meets(x,y));
    if(absent(rho)&&[other[0],other[5],other[6]].some(absent))continue;
    if(other.slice(2,5).filter(absent).length>=2)continue;
    const facts=[rho,...other].filter(absent);
    if(facts.some((A,i)=>facts.slice(i+1).some(x=>!meets(x,A))))continue;
    if(pentGuard(k,z,other))continue;
    residual.push([j,t,R,other]);
  }
 }
 return residual;
}

const midpoints=[RI(247380615,1000000000),RI(112672940,1000000000)];
const rig=RI(8,10000000)[1];
const proto=midpoints.map(x=>[x[0]-rig,x[1]+rig]);
const boxIn=(a,b)=>a[0]>=b[0]&&a[1]<=b[1];
const band=(x,e)=>[x[0]-e,x[1]+e];
const sqd=(P,Q)=>norm(V(P,Q));
function packed(x){
 x.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let c=0,t=-1n;
 for(let a of x)if(a[0]>t){t=a[1];c++;}
 return c;
}
function inspectSix(k){
 const p=rows.find(z=>z[0]===k)[1],z=star(proto[0],proto[1],p);
 if(!z)throw Error("invalid prototype rectangle");
 const {refs,P,Q,pal}=z, C=[[Z,Z],...refs,P,Q],N=C.map(norm);
 const known=pal.slice(0,4).concat([pal[k===0?4:5],I]);
 const bands=known.map(t=>band(t,RI(2,1000)[1]));
 if(bands.some((x,i)=>x[0]<=RI(1,1000)[1]||bands.slice(i+1).some(y=>meets(x,y))))throw Error("prototype bands collide");
 const BM=C.map((x,i)=>C.map((y,j)=>i===j?-1:bands.findIndex(b=>boxIn(sqd(x,y),b))));
 for(let i=0;i<7;i++)if(BM[i].filter(x=>x>=0).length!==6||bands.some((_,j)=>BM[i].filter(x=>x===j).length>4)){
   throw Error("prototype incidence bands "+k+" "+BM[i]);
 }
 const tiny=RI(1,1000000)[1],distMin=C.map((R,i)=>{
  let x=[];for(let j=0;j<7;j++)for(let k=j+1;k<7;k++)if(j!==i&&k!==i)x.push(4n*sq(det(V(C[j],C[k]),V(R,C[k])))[0]); return min(x);
 });
 if(distMin.some(x=>x<=tiny))throw Error("prototype altitude too small");
 let n=0,near=0,pass=0,cl=[];
 function test(R){
   n++;const D=C.map(Q=>sqd(R,Q));if(D.some(v=>v[0]>F))return;
   const fresh=D.filter(d=>known.every(t=>!meets(d,t)));
   if(packed(fresh.slice())>=3)return;
   for(let i=0;i<7;i++)if(D[i][1]<tiny&&D.every((d,j)=>i===j||boxIn(d,bands[BM[i][j]]))){near++;return;}
   if(packed(fresh.filter(d=>d[0]>RI(1,1000)[1]))<2)throw Error("prototype noncluster palette");
   pass++;
   const hull=(a,b)=>[min([a[0],b[0]]),max([a[1],b[1]])];
   const dia=R=>R.reduce((sum,x)=>sum+cei((x[1]-x[0])**2n,F),0n);
   for(let i=0;i<cl.length;i++){
      const M=R.map((x,j)=>hull(x,cl[i][j]));
      if(dia(M)<RI(1,1000)[0]){cl[i]=M;return;}
   }
   if(dia(R)>=RI(1,1000)[0])throw Error("prototype wide output"); cl.push(R);
 }
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++){
   const A=V(C[j],C[i]),B=V(C[k],C[i]),d=mul(T,det(A,B));
   if(valid(d))throw Error("prototype denominator");
   const u=sub(N[j],N[i]),v=sub(N[k],N[i]);
   const testDiff=(x,y)=>test([dvi(sub(mul(x,B[1]),mul(y,A[1])),d),dvi(sub(mul(A[0],y),mul(B[0],x)),d)]);
   for(let x of known)for(let y of known)for(let z of known)testDiff(add(u,sub(x,y)),add(v,sub(x,z)));
   testDiff(u,v);
 }
 if(cl.length>=10)throw Error("prototype too many extensions");
 console.log("prototype",k,"rules/near/remnant/clusters",n,near,pass,cl.length);
 return cl.length;
}
let protoDone={};
function protoGuard(k,u,v){
 if(![0,26].includes(k)||!boxIn(u,proto[0])||!boxIn(v,proto[1]))return false;
 if(!(k in protoDone))protoDone[k]=inspectSix(k);
 return true;
}
const B3=[[11961,12161],[46691,46891],[99900,100100]].map(([a,b])=>[RI(a,100000)[0],RI(b,100000)[1]]);
function bandsGram(B){
 let local=new Set(),n=B.length;
 for(let idx=0;idx<n**6;idx++){
  let t=idx,l=[];for(let i=0;i<6;i++){l.push(B[t%n]);t=Math.floor(t/n);}
  let [a,b,c,d,e,f]=l;
  const M=mulN(a,2),N=mulN(b,2),P=mulN(c,2),U=sub(add(a,b),d),V=sub(add(a,c),e),W=sub(add(b,c),f);
  const det=add(sub(mul(M,sub(mul(N,P),sq(W))),mul(U,sub(mul(U,P),mul(V,W)))),mul(V,sub(mul(U,W),mul(N,V))));
  if(valid(det))local.add(idx);
 }
 const comp=(G,i,j)=>i<j?G[i][j]:G[j][i];
 function extend(Bs,k){
  let Z=Array.from({length:k},()=>[]);const choices=Array(k).fill(0),ret=[];
  for(let G of Bs){
   for(let i=0;i<k;i++)Z[i]=G[i].slice();
   function rec(j){
    if(j===k){ret.push(Z.map(x=>x.slice()).concat([[]]));return;}
    for(let x=0;x<n;x++){
     Z[j][k]=x;
     let ok=true;for(let i=0;i<j;i++)for(let h=i+1;h<j;h++){
       let index=comp(Z,i,h)+n*comp(Z,i,j)+n**2*comp(Z,i,k)+n**3*comp(Z,h,j)+n**4*comp(Z,h,k)+n**5*x;
       if(!local.has(index))ok=false;
     }
     if(ok)rec(j+1);
    }
   }
   rec(0);
  }
  return ret;
 }
 let L=[];for(let a=0;a<n;a++)for(let b=a;b<n;b++)for(let c=b;c<n;c++)L.push([[null,a,b],[null,null,c],[]]);
 const counts=[L.length];for(let k=3;k<=5;k++){L=extend(L,k);counts.push(L.length);}
 console.log("three-band quadruples/prefixes",local.size,counts.join(","));
 if(L.length)throw Error("six points in three bands");
}
let gramDone=false;
function equalGapCap(k,z){
 if(k!==26||z.T[0]<=RI(499999,1000000)[1])return false;
 const {pal,rho}=z;
 if(![0,1].every(i=>boxIn(pal[i],B3[0]))||![2,5].every(i=>boxIn(pal[i],B3[1]))||
    ![3,6].every(i=>boxIn(pal[i],B3[2]))||!boxIn(rho,B3[2])||pal[4][1]>=RI(1,10000)[0])return false;
 if(!gramDone){bandsGram(B3);gramDone=true;}
 return true;
}


function saturationCap(k,z){
 if(k!==30||z.T[0]<=RI(499999,1000000)[1]||z.t[1]>=RI(1,400)[0])return false;
 const {pal,rho}=z;
 return [1,2,3,6].every(i=>pal[i][0]>RI(98,100)[1])&&rho[0]>RI(98,100)[1]
     &&[0,4,5].every(i=>pal[i][1]<RI(1,10000)[0]);
}

function boxrun(k,maxDepth,limit){
 const p=rows.find(z=>z[0]===k)[1],c=p[3]===6;
 const lo=c?F/8n:flo(F,12n);
 let todo=[[[lo,27n*F/100n],[0n,27n*F/100n],0]],seen=0,depth=0,cnt=[0,0];
 const guards=[0,0,0];
 while(todo.length){
   const [u,v,l]=todo.pop();seen++;depth=Math.max(depth,l);
   const z=star(u,v,p);if(!z){cnt[0]++;continue;}
   if(protoGuard(k,u,v)){guards[0]++;continue;}
   if(equalGapCap(k,z)){guards[1]++;continue;}
   if(saturationCap(k,z)){guards[2]++;continue;}
   const r=leaves(z,p,k);if(!r.length){cnt[1]++;continue;}
   if(l>=maxDepth||seen>limit)throw Error("unresolved directed leaf row "+[k,u,v,l]);
   if(u[1]-u[0]>v[1]-v[0]){
     const m=(u[1]+u[0])/2n;todo.push([[u[0],m],v,l+1],[[m,u[1]],v,l+1]);
   }else{
     const m=(v[1]+v[0])/2n;todo.push([u,[v[0],m],l+1],[u,[m,v[1]],l+1]);
   }
 }
 console.log(k,p.join(","),"nodes/depth",seen,depth,"base/leaf exclusions",cnt.join(","),"terminal prototype/equal-gap/saturation",guards.join(","),"PASS");
}
for (let k of (process.argv.length>2?process.argv.slice(2).map(Number):rows.map(r=>r[0]))) {
 if(k===7||k===15||k===10)continue;
 boxrun(k,53,200000);
}
