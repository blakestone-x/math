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
 if(opt.cap)base.push(row(lin(BigInt(opt.cap[0]),-BigInt(opt.cap[1])),0));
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
 const count={},res=[],hist={},sig=[0,0,0];
 function rotAll(A){let q=[];for(let i=1;i<4;i++)q.push([row(sub(T[A[i]],S[i])),row(sub(L(T[A[0]],S[i]),lin(1)))]);return q;}
 function disj(q,ds,i=0){if(i===ds.length)return feas(q);for(let r of ds[i])if(disj(q.concat([r]),ds,i+1))return true;return false;}
 for(let [A,aq] of point)for(let [C,cq] of point){
   if(lk(A)>lk(C))continue;
   if(new Set(A.concat(C).filter(i=>i>=4&&i<4+m)).size!==m)continue;
   const AC=A[3]===4+m,CC=C[3]===4+m,f=+AC + +CC;
   if(f!==2)continue;
   const n=a=>a.filter(i=>i>=4&&i<4+m).length;
   const j=[n(A),n(C)].sort((a,b)=>a-b).join('+');
   const H=(hist[j]??=Array(7).fill(0));H[0]++;
   const q=base.concat(aq,cq);if(!feas(q))continue;H[1]++;
   const rr=q.concat(AC?rot(C):[],CC?rot(A):[]);
   if(!feas(rr))continue;H[2]++;
   for(let sg of [-1,0,1]){
      const qs=rr.concat(rad(A,C,sg));if(!feas(qs))continue;H[3]++;if(j==='2+3')sig[sg+1]++;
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
 return {m,termEach:point.length,hist,res,sig};
}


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
const close=x=>[x[0],min([x[1],UC[1]])];
const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])], norm=x=>add(sq(x[0]),sq(x[1]));
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(T,mul(T,p[0]));

const take=opt=>verify(3,opt).res.filter(([p,q])=>[p,q].every(a=>a.filter(x=>x>=4&&x<=6).length===2));
const rows=take({});const small=new Set(take({cap:[1,5]}).map(x=>JSON.stringify(x)));
const compact=rows.flatMap((r,i)=>small.has(JSON.stringify(r))?[]:[i]);
if(rows.length!==42||String(compact)!=="1,2,3,6,7,10")throw Error("suspect 2+2 cohort");
console.log("exact 2+2 double-contact cohort",rows.length,"angularly compact rows",compact.join(","));
const RI=(a,b=1)=>[flo(BigInt(a)*F,BigInt(b)),cei(BigInt(a)*F,BigInt(b))];
const mulN=(x,k)=>[x[0]*BigInt(k),x[1]*BigInt(k)];
const dot=(x,y)=>add(mul(x[0],y[0]),mul(x[1],y[1]));
const isN=i=>4<=i&&i<=6;
const inter=(x,y)=>meets(x,y)?[max([x[0],y[0]]),min([x[1],y[1]])]:null;
function circle(s,t,r,R){
 const h=dvd(sub(t,s),2n),m=dvd(add(t,s),2n), CS=point(h),M=point(m);
 if(CS[1][0]<=0n)return 0;
 const Y=dvi(sub(r,R),mulN(CS[1],4));
 const rad=sub(r,sq(add(Y,CS[1])));if(rad[1]<0n)return null;
 const X=sub(CS[0],sqrt(rad));
 return [sub(mul(M[0],X),mul(M[1],Y)),add(mul(M[1],X),mul(M[0],Y))];
}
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

function arct(q){
 q=BigInt(q);let I=[0n,0n],U=0n;
 for(let k=0n;k<=33n;k++){
   const den=(2n*k+1n)*q**(2n*k+1n);
   const v=[flo(F,den),cei(F,den)];
   I=k%2n?sub(I,v):add(I,v);
   if(k===32n)U=I[1];
 }
 return [I[0],U];
}
const UC=dvd(sub(mulN(arct(5),16),mulN(arct(239),4)),3n);
const radSmall=L=>[0,1].some(i=>L[i]>=1&&L[i]<=3);
const pentBands=[[RI(372,1000)[0],RI(392,1000)[1]],[RI(990,1000)[0],RI(1010,1000)[1]]];
const encl=(x,y)=>x[0]>=y[0]&&x[1]<=y[1];
let gp=false,g8=false;
function tinyHigh(k,p,q,share,a,d){
  if(a[1]>=RI(1,200)[0]||d[0]<=RI(26,25)[1])return 0;
  if((radSmall(p)&&q.indexOf(share)<=1)||(radSmall(q)&&p.indexOf(share)<=1))return 1;
  if([0,4,5,9].includes(k))return 2;
  if(k===8 && a[1]<RI(1,10000)[0]){
    if(!g8){bandsGram([I,[RI(299,100)[0],RI(301,100)[1]],[RI(571,100)[0],RI(575,100)[1]]]);g8=true;}return 3;
  }
  return 0;
}
function pent(K){
 if(K[0][1]>=RI(1,100)[0]||K.slice(1).some(q=>!pentBands.some(r=>encl(q,r))))return false;
 if(!gp){bandsGram(pentBands);gp=true;}
 return true;
}

function caseRow(k,limit=100000){
 const [p,q,sg]=rows[k], i=p.findIndex(j=>j<4),j=3-q.findIndex(j=>j<4),shared=p.find(v=>isN(v)&&q.includes(v));
 const x=compact.includes(k)?F/10n:0n;
 const todo=[[[x,RI(35,100)[1]],[0n,RI(105,100)[1]],0]];let test=0,depth=0,C=Array(12).fill(0);
 while(todo.length){
  let [a,b,l]=todo.pop(),c=add(a,b),d=add(a,c);test++;depth=Math.max(l,depth);
  if(b[1]<=a[0]||d[1]<=F/2n||d[0]>=UC[1]||compact.includes(k)&&5n*a[1]<=d[0]){C[0]++;continue;}
  if(i===2||j===1){if(add(d,a)[1]<=UC[0]){C[0]++;continue;}}
  const h=tinyHigh(k,p,q,shared,a,d);if(h){C[7+h]++;continue;}
  c=close(c);d=close(d);const off=[Z,a,c,d],A=off.map(point),K=[S(A[1]),S(point(b)),S(A[2]),S(A[3]),null,null,null,I];
  const P=circle(off[i],d,K[p[i]],I),Q=circle(Z,off[j],I,K[q[3-j]]);
  if(P===null||Q===null){C[1]++;continue;}
  if(P!==0&&Q!==0){
    if(P[1][0]>=0n||det(A[3],Q)[1]<=0n){C[2]++;continue;}
    const rp=inter(norm(P),mulN(dot(P,A[3]),2)),rq=inter(norm(Q),mulN(Q[0],2));
    if(!rp||!rq||rp[0]>=F||rq[0]>=F||sg<0&&rp[0]>=rq[1]||sg>0&&rp[1]<=rq[0]||sg===0&&!meets(rp,rq)){C[3]++;continue;}
    if(!meets(norm(V(P,Q)),I)){C[4]++;continue;}
    const pp=A.map(z=>sub(I,mulN(dot(P,V(z,A[3])),2))),qq=A.map(z=>sub(I,mulN(dot(Q,V(z,A[0])),2))).reverse();
    let ok=true;
    for(let l=0;l<3;l++){
      const a=p[l],b=q[l];
      if(isN(a)){K[a]=K[a]?inter(K[a],pp[l]):pp[l];if(!K[a]){ok=false;break;}}
      if(isN(b)){K[b]=K[b]?inter(K[b],qq[l]):qq[l];if(!K[b]){ok=false;break;}}
    }
    if(!ok){C[5]++;continue;}
    if(pent(K)){C[11]++;continue;}
    if(!K.slice(0,7).some(t=>meets(t,rp))||!K.slice(0,7).some(t=>meets(t,rq))){C[6]++;continue;}
    if(K[4][0]>=K[5][1]||K[5][0]>=K[6][1]||
       [p,q].some(L=>L.some((x,i)=>i>0&&K[L[i-1]][0]>=K[x][1]))){C[7]++;continue;}
  }
  if(l>=47||test>limit)throw Error('unresolved directed 2+2 phase '+[k,a,b,l]);
  if(a[1]-a[0]>b[1]-b[0]){
   let m=(a[0]+a[1])/2n;todo.push([[a[0],m],b,l+1],[[m,a[1]],b,l+1]);
  }else{
   let m=(b[0]+b[1])/2n;todo.push([a,[b[0],m],l+1],[a,[m,b[1]],l+1]);
  }
 }
 console.log(k,test,depth,C.join(","),"PASS");
}
const args=process.argv.slice(2).map(Number);
for(let q of (args.length?args:rows.map((r,i)=>i))){
 if(!Number.isInteger(q)||q<0||q>=rows.length)throw Error("row index");
 caseRow(q);
}
