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

const rows=verify(3).res.filter(([p,q])=>p.concat(q).filter(x=>x===4||x===5||x===6).length===6).map(([p,q,g])=>{
 if(String(p)!==String(q)||g!==0)throw Error("asymmetric cohort");return p;
});
if(JSON.stringify(rows)!=="[[0,4,5,6],[1,4,5,6],[2,4,5,6],[3,4,5,6],[4,0,5,6],[4,1,5,6],[4,2,5,6],[4,3,5,6],[4,5,2,6],[4,5,3,6],[4,5,6,7]]")throw Error("cohort changed");
console.log("exact reflected cohort 10 zero contacts, 1 double; zero rows 4 and 8 analytic");
const RI=(a,b=1)=>[flo(BigInt(a)*F,BigInt(b)),cei(BigInt(a)*F,BigInt(b))];
const mulN=(x,N)=>mul(x,[BigInt(N)*F,BigInt(N)*F]);
const addV=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])];
const scale=(a,t)=>[mul(a[0],t),mul(a[1],t)];
const dot=(a,b)=>add(mul(a[0],b[0]),mul(a[1],b[1]));
const Sin=x=>dvi(mul(T,x),add(I,sq(x)));
const Cos=x=>dvi(sub(I,sq(x)),add(I,sq(x)));
const boxIn=(a,b)=>a[0]>=b[0]&&a[1]<=b[1];
const sd=(P,Q)=>norm(V(P,Q));
const ord=p=>{
 const less=Array.from({length:8},()=>Array(8).fill(false));
 const t=[0,1,2,3,7];for(let i=1;i<t.length;i++)less[t[i-1]][t[i]]=true;
 less[4][5]=less[5][6]=less[6][7]=true;for(let i=1;i<4;i++)less[p[i-1]][p[i]]=true;
 for(let k=0;k<8;k++)for(let i=0;i<8;i++)for(let j=0;j<8;j++)if(less[i][k]&&less[k][j])less[i][j]=true;
 return less;
};
const meet=(x,y)=>meets(x,y)?[max([x[0],y[0]]),min([x[1],y[1]])]:null;
function star(u,v,p){
 if(v[0]>=u[1]||sub(sub(mulN(v,3),mul(v,sq(v))),mul(u,sub(I,mulN(sq(v),3))))[1]<=0n)return null;
 const T=Sin(u),C=Cos(u),s=Sin(v),c=Cos(v);
 if(T[0]>=H[1])return null;
 const refs=[[C,neg(T)],[c,neg(s)],[c,s],[C,T]];
 const pal=[mulN(sub(I,add(mul(C,c),mul(T,s))),2),mulN(sq(s),4),
             mulN(sub(I,sub(mul(C,c),mul(T,s))),2),mulN(sq(T),4),null,null,null,I];
 const fix=p.findIndex(x=>x<4||x===7);
 const K=sub(pal[p[fix]],sq(add(H,refs[fix][1])));
 if(K[1]<0n)return null;
 let h=sub(refs[fix][0],sqrt(K));if(h[0]>=C[1]||h[1]<=0n)return null;
 h=meet(h,[0n,C[1]]);
 const P=[h,neg(H)],Q=[h,H],rho=norm(P);
 if(rho[0]>=F)return null;
 const labs=refs.map(A=>sd(P,A));
 for(let i=0;i<4;i++)if(p[i]>=4&&p[i]<=6)pal[p[i]]=labs[i];
 const L=ord(p);
 for(let i=0;i<8;i++)for(let j=0;j<8;j++)if(L[i][j]&&pal[i][0]>=pal[j][1])return null;
 if(!pal.slice(0,7).some(x=>meets(x,rho)))return null;
 return {refs,pal,rho,h,P,Q,L,C,T,c,s};
}
function extend(z,p,lim){
 const {refs,pal,rho,h,P,Q,L}=z;
 if(h[0]<=0n)return null;
 const minpal=min(pal.map(a=>a[0]));if(minpal<=0n)return null;
 const cnt=[];
 const ref=[[Z,Z],...refs,P,Q];
 const hull=(a,b)=>[min([a[0],b[0]]),max([a[1],b[1]])];
 const width=R=>R.reduce((s,a)=>s+cei((a[1]-a[0])**2n,F),0n);
 for(let i=0;i<8;i++)for(let j=0;j<8;j++){
  const sh=dvd(sub(pal[i],pal[j]),2n);
  if(sh[0]>=H[1]||sh[1]<=-H[1])continue;
  for(let k=0;k<8;k++){
   const x=dvi(sub(add(add(rho,sh),pal[k]),pal[i]),mul(T,h));
   const W=[x,sh];
   if(!meets(norm(W),pal[k]))continue;
   let ok=true;
   for(let A of refs){const D=sd(W,A);if(!pal.some(p=>meets(D,p))){ok=false;break;}}
   if(!ok)continue;
   if(ref.some(A=>sd(W,A)[1]<minpal))continue;
   let placed=false;
   for(let l=0;l<cnt.length;l++){
     const M=cnt[l].map((z,t)=>hull(z,W[t]));
     if(width(M)<minpal){cnt[l]=M;placed=true;break;}
   }
   if(!placed){if(width(W)>=minpal)return null;cnt.push(W);}
   if(cnt.length>=lim)return null;
  }
 }
 return cnt.length;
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

function heptGram(B){
 let maxW=0;
 function score(G,k){
  const active=Array(k).fill(false);let adj=Array(k).fill(0);
  for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)if(G[i][j]===2){active[i]=active[j]=true;adj[i]|=1<<j;adj[j]|=1<<i;}
  let iso=active.filter(x=>!x).length,alpha=0;
  for(let m=0;m<(1<<k);m++){let n=0,ok=true;for(let i=0;i<k;i++)if(m>>i&1){if(!active[i]||(m&adj[i])){ok=false;break;}n++;} if(ok&&n>alpha)alpha=n;}
  return k+2*iso+alpha;
 }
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
 const counts=[L.length];
 for(let k=3;k<=7;k++){for(let G of L)maxW=Math.max(maxW,score(G,k));L=extend(L,k);counts.push(L.length);}
 console.log("heptagonal quadruples/prefixes/weighted cap",local.size,counts.join(","),maxW);
 if(L.length||maxW>=17)throw Error("unclosed heptagon cap");
}

let gramReg=false,gramShort=false,gramHept=false,gramCap5=false;
const bandsCap5=[[RI(11961,100000)[0],RI(12161,100000)[1]],[RI(46691,100000)[0],RI(46891,100000)[1]],[RI(999,1000)[0],RI(1001,1000)[1]]];
const bd=(a,b)=>[RI(a,1000)[0],RI(b,1000)[1]];
const bandsReg=[bd(372,392),bd(990,1010)], bandsHept=[bd(193,203),bd(638,648),bd(995,1005)];
const nearLong=X=>X[0]>RI(51,100)[1], nearShort=X=>X[1]<RI(1,100)[0];
function terminal(k,z,u,v){
 const {T,pal,rho}=z;
 if(k===5&&nearShort(pal[4])&&[0,1].every(i=>boxIn(pal[i],bandsCap5[0]))&&[2,5].every(i=>boxIn(pal[i],bandsCap5[1]))&&[3,6,7].every(i=>boxIn(pal[i],bandsCap5[2]))){
  if(!gramCap5){bandsGram(bandsCap5);gramCap5=true;}return 5;
 }
 if(k===0&&[0,4].every(i=>nearShort(pal[i]))&&[1,2,3,5,6,7].every(i=>nearLong(pal[i])))return 1;
 if(nearShort(pal[0])&&pal.slice(1).every(x=>bandsReg.some(B=>boxIn(x,B)))){
   if(!gramReg){bandsGram(bandsReg);gramReg=true;}return 2;
 }
 if(pal[0][1]<RI(1,10000)[0]&&[1,2,3,4].every(i=>boxIn(pal[i],bandsHept[0]))&&[5,6].every(i=>boxIn(pal[i],bandsHept[1]))){
   if(!gramHept){heptGram(bandsHept);gramHept=true;}return 4;
 }
 if(k===9&&T[0]>RI(49,100)[1]&&dvi(sub(u,v),add(I,mul(u,v)))[1]<RI(15,1000)[0]&&
  [0,4,5].every(i=>nearShort(pal[i]))&&[1,2,3,6,7].every(i=>nearLong(pal[i]))&&nearLong(rho)){
   if(!gramShort){zeroNormCover(RI(1,100)[1]);gramShort=true;}
   return 3;
 }
 return 0;
}
function run(k,maxDepth,lim){
 const p=rows[k],root=[[flo(F,12n),27n*F/100n],[0n,27n*F/100n]];
 let todo=[[...root,0]],count=[0,0,0,0,0,0,0,0],deep=0,seen=0;
 while(todo.length){
   const [u,v,l]=todo.pop();seen++;deep=Math.max(deep,l);
   const z=star(u,v,p);if(!z){count[0]++;continue;}
   const gr=terminal(k,z,u,v);if(gr){count[gr+2]++;continue;}
   const n=max([u[1]-u[0],v[1]-v[0]])<RI(1,250)[1]?extend(z,p,10):null;if(n!==null){count[2]++;continue;}
   if(l>=maxDepth||seen>lim)throw Error("unresolved phase " + [k,u,v,l]);
   if(u[1]-u[0]>v[1]-v[0]){
     const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,l+1],[[m,u[1]],v,l+1]);
   }else{
     const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],l+1],[u,[m,v[1]],l+1]);
   }
 }
 console.log(k,p.join(","),seen,deep,count.join(","),"PASS");
}


function bandsGramNoSix(B){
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
 return !L.length;
}


function zeroNormCover(Emax) {
 const todo=[[[0n,Emax],0]];let checks=0,deep=0;
 while(todo.length){
  const [E,t]=todo.pop();checks++;deep=Math.max(deep,t);
  const norm=scaledNine(E);
  if(norm.every(B=>bandsGramNoSix([I,...B])))continue;
  if(t>=17)throw Error("unresolved eta "+E.map(t=>Number(t)/Number(F)));
  const m=(E[0]+E[1])/2n;todo.push([[E[0],m],t+1],[[m,E[1]],t+1]);
 }
 console.log("scaled short-class eta intervals/depth",checks,deep);
}
function scaledNine(E){
 const T=sub(H,E), C=sqrt(sub(I,sq(T)));
 let ol=[];
 for(let m of [3,5,7,9]){
  let lam=[0n,RI(17)[1]],ell=[0n,RI(27,10)[1]];
  for(let i=0;i<8;i++){
   const sa=dvd(mul(ell,E),2n),ca=sqrt(sub(I,sq(sa)));
   const S0=sub(mul(T,ca),mul(C,sa)),C0=add(mul(C,ca),mul(T,sa));
   const h=sub(C,mul(lam,E)),kf=add(C0,mulN(mul(h,S0),2));
   ell=dvi(add(RI(2),mul(E,sub(sq(lam),RI(3)))),kf);
   const sdelta=mulN(mul(T,C),2), cdelta=sub(sq(C),sq(T));
   const ds1=sub(mul(sdelta,ca),mul(cdelta,sa));
   const ds2=sub(mul(sdelta,sub(sq(ca),sq(sa))),mul(cdelta,mulN(mul(ca,sa),2)));
   let base=add(RI(5),mul(E,sub(sq(lam),RI(5))));
   if(m===3)base=sub(RI(3),mulN(E,2));
   if(m===7)base=add(base,mulN(mul(ell,ds1),2));
   if(m===9)base=add(base,mulN(mul(mul(ell,ca),ds2),4));
   lam=dvi(base,mulN(C,2));
  }
  const sa=dvd(mul(ell,E),2n),ca=sqrt(sub(I,sq(sa))),h=sub(C,mul(lam,E));
  const near=dvi(add(I,sq(lam)),sq(ell));
  const K=add(mul(mulN(add(C,mul(lam,T)),2),ca),mul(add(T,mulN(mul(h,C),2)),dvd(ell,2n)));
  ol.push([near,add(near,dvi(K,ell))]);
 }
 return ol;
}


const runRows=[0,1,2,3,5,6,7,9];
for(let k of (process.argv.length>2?process.argv.slice(2).map(Number):runRows)){
 if(!runRows.includes(k))throw Error("choose a contactless directed row");
 run(k,54,400000);
}

