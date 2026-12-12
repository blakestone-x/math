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
   if(f!==1||[A,C].some(L=>L.filter(x=>4<=x&&x<4+m).length!==2))continue;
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
 console.log("Gram quadruples/prefixes",local.size,counts.join(","));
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
const pentBands=[[RI(372,1000)[0],RI(392,1000)[1]],[RI(990,1000)[0],RI(1010,1000)[1]]];
const encl=(x,y)=>x[0]>=y[0]&&x[1]<=y[1];
let gp=false,ga=false;
const apBands=[[RI(11961,100000)[0],RI(12161,100000)[1]],[RI(46691,100000)[0],RI(46891,100000)[1]],[RI(999,1000)[0],RI(1001,1000)[1]]];
function ap(K){
 if(K[4][1]>=RI(1,100)[0]||K.some((x,i)=>i!==4&&!apBands.some(r=>encl(x,r))))return false;
 if(!ga){bandsGram(apBands);ga=true;}
 return true;
}
function pent(K){
 if(K[0][1]>=RI(1,100)[0]||K.slice(1).some(q=>!pentBands.some(r=>encl(q,r))))return false;
 if(!gp){bandsGram(pentBands);gp=true;}
 return true;
}


const signed=verify(3).res;
const grouped=new Map();
for(const [A,C,s] of signed){
 const reverse=A[3]===7, [p,q,sg]=reverse?[C,A,-s]:[A,C,s];
 const key=JSON.stringify([p,q]);
 if(!grouped.has(key))grouped.set(key,{p,q,sg:[]});
 grouped.get(key).sg.push(sg);
}
const rows=[...grouped.values()];
const signs=[-1,0,1].map(s=>signed.filter(row=>row[2]===s).length);
if(signed.length!==226||rows.length!==112||String(signs)!=="79,64,83")throw Error("single-contact 2+2 cohort changed");
console.log("signed two-plus-two single contacts",signed.length,"list pairs",rows.length,"pre-orientation radius signs",signs.join(","));

function extra(A,P,Q,K){
 if(A[3][1][0]<=0n)return false;
 const ref=[[Z,Z],...A,P,Q],small=min(K.map(x=>x[0]));
 const d=K.map((r,i)=>K.map((s,j)=>dvd(sub(add(I,r),s),2n)));
 const k=[];
 for(let i=0;i<7;i++)for(let j=0;j<8;j++){
  const X=d[i][j],m=mul(X,A[3][0]);
  for(let l=0;l<8;l++){
   const W=[X,dvi(sub(d[i][l],m),A[3][1])];
   if(!meets(norm(W),K[i]))continue;
   let pass=true;
   for(const r of ref){
    const D=norm(V(W,r));
    if(D[1]<small||!K.some(s=>meets(D,s))){pass=false;break;}
   }
   if(pass)k.push(W);
  }
 }
 if(k.length<=9)return true;
 if(k.length>70)return false;
 const ok=k.map(U=>k.map(V1=>K.some(s=>meets(norm(V(U,V1)),s))));
 function hasTen(A,m){
  if(m===0)return true;
  for(let j=m-1;j<A.length;j++){
    const x=A[j];if(hasTen(A.slice(0,j).filter(y=>ok[x][y]),m-1))return true;
  }
  return false;
 }
 return !hasTen(k.map((_,i)=>i),10);
}
function caseRow(k,limit=100000,lev=32){
 const {p,q,sg}=rows[k],ix=[0,1,2,3].filter(i=>p[i]<4),jx=3-q.findIndex(j=>j<4),shared=p.find(v=>isN(v)&&q.includes(v));
 const todo=[[[0n,RI(35,100)[1]],[0n,RI(105,100)[1]],0]];let test=0,depth=0,C=Array(16).fill(0);
 while(todo.length){
  let [a,b,l]=todo.pop(),c=add(a,b),d=add(a,c);test++;depth=Math.max(l,depth);
  if(b[1]<=a[0]||d[1]<=RI(1,3)[0]||d[0]>=UC[1]){C[0]++;continue;}
  if(jx===1&&add(d,a)[1]<=UC[0]){C[0]++;continue;}
  const off=[Z,a,c,d],old=[a,b,c,d], diff=(x,y)=>{const out=[Z,a,b,c,d];return out[[[0,1,3,4],[0,0,2,3],[0,0,0,1]][x][y]];};
  if(sub(old[p[ix[1]]],old[p[ix[0]]])[0]>=diff(ix[0],ix[1])[1]){C[0]++;continue;}
  if(add(old[q[3-jx]],diff(0,jx))[1]<=UC[0]){C[0]++;continue;}
  if(a[1]<RI(1,200)[0]&&d[0]>RI(26,25)[1]&&[p,q].some((L,i)=>[0,1].some(j=>1<=L[j]&&L[j]<=3)&&(i?p:q).indexOf(shared)<=1)){C[14]++;continue;}
  c=close(c);d=close(d);off[2]=c;off[3]=d;const A=off.map(point),K=[S(A[1]),S(point(b)),S(A[2]),S(A[3]),null,null,null,I];
  const P=circle(off[ix[0]],off[ix[1]],K[p[ix[0]]],K[p[ix[1]]]),Q=circle(Z,off[jx],I,K[q[3-jx]]);
  if(P===null||Q===null){C[1]++;continue;}
  if(P!==0&&Q!==0){
    if(P[1][0]>=0n||det(A[3],Q)[1]<=0n){C[2]++;continue;}
    const rp=norm(P),rq=inter(norm(Q),mulN(Q[0],2));
    if(!rq||rp[0]>=F||rq[0]>=F){C[3]++;continue;}
    const allowedSigns=sg.some(s=>s<0?rp[0]<rq[1]:s>0?rp[1]>rq[0]:meets(rp,rq));
    if(!allowedSigns){C[4]++;continue;}
    if(!meets(norm(V(P,Q)),I)){C[5]++;continue;}
    const pp=A.map(z=>inter(norm(V(P,z)),sub(add(I,rp),mulN(dot(P,z),2)))),
     qq=A.map(z=>inter(norm(V(Q,z)),sub(I,mulN(dot(Q,V(z,A[0])),2)))).reverse();
    if([...pp,...qq].some(x=>!x)){C[6]++;continue;}
    let ok=true;
    for(let l=0;l<4;l++){
      const a=p[l],b=q[l];
      K[a]=K[a]?inter(K[a],pp[l]):pp[l];if(!K[a]){ok=false;break;}
      K[b]=K[b]?inter(K[b],qq[l]):qq[l];if(!K[b]){ok=false;break;}
    }
    if(!ok){C[7]++;continue;}
    if(!K.slice(0,7).some(t=>meets(t,rp))||!K.slice(0,7).some(t=>meets(t,rq))){C[8]++;continue;}
    if(K[4][0]>=K[5][1]||K[5][0]>=K[6][1]||
       [p,q].some(L=>L.some((x,i)=>i>0&&K[L[i-1]][0]>=K[x][1]))){C[9]++;continue;}
    if(pent(K)){C[10]++;continue;}
    if(ap(K)){C[15]++;continue;}
    if(l>=25&&extra(A,P,Q,K)){C[13]++;continue;}
    const sh=K.filter(z=>z[1]<RI(1,500)[0]).length,lg=K.filter(z=>z[0]>RI(51,100)[1]).length;
    if(sh<=2&&sh+lg===8){C[11]++;continue;}
    if(!K.slice(0,7).some((r,i)=>K.slice(i+1).some(z=>meets(r,z)))&&(!sg.includes(0)||!meets(rp,rq))){
      const A1=K.slice(0,7).flatMap((r,i)=>meets(r,rp)?[i]:[]),A2=K.slice(0,7).flatMap((r,i)=>meets(r,rq)?[i]:[]);
      if(!A1.some(i=>A2.some(j=>i!==j&&sg.some(s=>s<0?K[i][0]<K[j][1]:s>0?K[i][1]>K[j][0]:false)))){C[12]++;continue;}
    }
  }
  if(l>=lev||test>limit)throw Error("unresolved directed single-contact row "+[k,a,b,l]);
  if(a[1]-a[0]>b[1]-b[0]){
   let m=(a[0]+a[1])/2n;todo.push([[a[0],m],b,l+1],[[m,a[1]],b,l+1]);
  }else{
   let m=(b[0]+b[1])/2n;todo.push([a,[b[0],m],l+1],[a,[m,b[1]],l+1]);
  }
 }
 console.log(k,test,depth,C.join(","),"PASS");
}
const args=process.argv.slice(2).map(Number);
for(const k of (args.length?args:rows.map((_,i)=>i))){
 if(!Number.isInteger(k)||k<0||k>=rows.length)throw Error("row index");
 caseRow(k,100000,40);
}
