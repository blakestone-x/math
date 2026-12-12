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

// Directed geometry for all compact one-shared radius rows except the algebraic row 32.

const F=10n**15n, Z=[0n,0n], I=[F,F], TWO=[2n*F,2n*F];
const flo=(n,d)=>n>=0n?n/d:-((-n+d-1n)/d), cei=(n,d)=>-flo(-n,d);
const adj=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], sub=(a,b)=>adj(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b);
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const div=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return x[0]<=0n&&x[1]>=0n?[0n,a[1]]:a;};
const valid=x=>x[0]<=0n&&x[1]>=0n;
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=11n;k++){
   tc=div(mul(tc,x2),(2n*k-1n)*(2n*k));
   ts=div(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):adj(c,tc);s=k%2n?sub(s,ts):adj(s,ts);
   if(k===10n)upper=[c[1],s[1]];
 }
 const r=[[c[0],upper[0]],[s[0],upper[1]]];
 cache.set(p,r);return r;
}
function point(x){
 const p=trig(x[0]),q=trig(x[1]);
 return [[q[0][0],p[0][1]],[p[1][0],q[1][1]]];
}
const X=[I,Z];
const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])];
const norm=x=>adj(sq(x[0]),sq(x[1]));
const scale=(x,t)=>[mul(x[0],t),mul(x[1],t)];
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(TWO,mul(TWO,p[0]));



const ones=(z)=>z.res.filter(([a,b])=>a.concat(b).filter(x=>x===4||x===5).length===3);
const rows=ones(verify(2)), thin=ones(verify(2,{cap:[1,5]}));
const small=new Set(thin.map(x=>JSON.stringify(x)));
const actual=rows.map((x,i)=>small.has(JSON.stringify(x))?i:-1).filter(i=>i>=0);
function assert(b,s){if(!b)throw Error(s);}
assert(rows.length===44,"unexpected one-shared count");
const tags=[0,0,0];
for(let [a,b] of rows)tags[+(a[3]===6)+ +(b[3]===6)]++;
assert(String(tags)==="17,16,11","unexpected contact split");
assert(String(actual)==="32,35,36,37,38,39,40,41,42,43","unexpected tiny-A rows");
for(let i of actual){
 let [p,q,sg]=rows[i];
 if(p.filter(x=>x===4||x===5).length===2)[p,q,sg]=[q,p,-sg];
 assert(p[2]===3&&p[3]===6&&(p[0]===1||p[0]===2||p[1]===2),"missing tiny-A contact/near");
 if([35,36,37,38,42].includes(i))assert(sg>=0,"tiny-A radius");
 else if(i===32)assert(String(p)==="2,5,3,6"&&String(q)==="0,4,5,6"&&sg===-1,"wrong algebra row");
 else assert(q[0]===1||q[1]===1,"wrong tiny-A Q near");
}
console.log("one-shared counts by contacts",String(tags),"tiny-A rows",String(actual));
const midDomain=[32,35,36,37,38,39,40,41,42,43];
const compare=(a,b)=>a[1]<b[0]||b[1]<a[0];
const quotient=(x,y)=>{if(valid(y))throw Error("division by interval including zero"); if(y[1]<0n)return quotient(neg(x),neg(y));let t=x.flatMap(u=>y.map(v=>[flo(u*F,v),cei(u*F,v)]));return [min(t.map(x=>x[0])),max(t.map(x=>x[1]))];};
const dot=(a,b)=>adj(mul(a[0],b[0]),mul(a[1],b[1]));
const half=x=>div(x,2n);
const outer=[0n,105n*F/100n], cap=22n*F/21n+1n;
function clip(x){return [x[0],x[1]<cap?x[1]:cap];}
function prod(a,b){return mul(a,b);}
function run(k){
 let [p,q,sg]=rows[k];
 if(p.filter(x=>x===4||x===5).length===2){[p,q,sg]=[q,p,-sg];}
 const pK=p.map((t,i)=>[t,i]).filter(([t,i])=>t!==4&&t!==5);
 const qK=q.map((t,i)=>[t,3-i]).filter(([t,i])=>t!==4&&t!==5);
 const L=(p.includes(4)&&q.includes(4))?4:5;
 const N=k=>k===4||k===5;
 const alo=F/200n;
 let list=[[[alo,35n*F/100n],outer,0]],visited=0,depth=0,count=Array(10).fill(0);
 while(list.length){
  let [a,b,l]=list.pop();visited++;depth=Math.max(depth,l);
  let c=adj(a,b),d=adj(a,c);
  if(b[1]<=a[0]||d[1]<=F/2n||21n*d[0]>=22n*F){count[0]++;continue;}
  if(!midDomain.includes(k)&&5n*a[1]<=d[0]){count[0]++;continue;}
  c=clip(c);d=clip(d);
  const A=[X,point(a),point(c),point(d)];
  const old=[S(A[1]),S(point(b)),S(A[2]),S(A[3]),null,null,I];
  const angles=[a,b,c,d,null,null,[flo(157n*F,150n),cap]];
  // Necessary old chord comparisons, using adjacent or skipped arc gaps.
  const offsets=[Z,a,c,d];
  function badOld(list){
   for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(!N(list[i])&&!N(list[j])){
     if(sub(sub(angles[list[j]],angles[list[i]]),sub(offsets[j],offsets[i]))[0]>=0n)return true;
   }
   return false;
  }
  if(badOld(p)||badOld(q)){count[1]++;continue;}
  const sharedSlot=[p.indexOf(L),3-q.indexOf(L)];
  const knownCircle=(pairs)=>pairs.map(([t,i])=>[A[i],old[t]]);
  const [[B,Br],[C,Cr],[D,Dr]]=knownCircle(pK);
  const [[I0,Ir],[J,Jr]]=knownCircle(qK);
  const solve=(u,v,r,t)=>[sub(mul(r,v[1]),mul(t,u[1])),sub(mul(u[0],t),mul(v[0],r))];
  const inorm=(x,y)=>norm(V(x,y));
  const u=V(C,B),v=V(D,B),den=mul(TWO,det(u,v)),Y=solve(u,v,sub(Br,Cr),sub(Br,Dr));
  if(!valid(sub(inorm(Y,scale(B,den)),mul(Br,sq(den))))){count[2]++;continue;}
    if(!valid(den)){
    const P=Y.map(x=>quotient(x,den)),pNorm=norm(P);
    if(P[1][0]>=0n||pNorm[0]>=F){count[3]++;continue;}
    const v=V(J,I0),w=V(P,I0),e=mul(TWO,det(v,w)),Qh=solve(v,w,sub(Ir,Jr),sub(adj(Ir,pNorm),TWO));
    if(sub(norm(Qh),sq(e))[0]>=0n){count[4]++;continue;}
    if(!valid(sub(inorm(Qh,scale(I0,e)),mul(Ir,sq(e))))){count[5]++;continue;}
    if(!valid(sub(mul(inorm(P,A[sharedSlot[0]]),sq(e)),inorm(Qh,scale(A[sharedSlot[1]],e))))){count[6]++;continue;}
    if(!valid(e)){
      const Q=Qh.map(x=>quotient(x,e)),qNorm=norm(Q);
      if(qNorm[0]>=F||det(A[3],Q)[1]<=0n||Q[0][1]<=0n){count[7]++;continue;}
      const dNorm=sub(pNorm,qNorm);
      if(sg===0?!valid(dNorm):sg===1?dNorm[1]<=0n:dNorm[0]>=0n){count[8]++;continue;}
      const pn=A.map(z=>inorm(P,z)),qn=A.map(z=>inorm(Q,z)).reverse();
      let n1,n2;for(let j=0;j<4;j++){if(p[j]===4)n1=pn[j];if(q[j]===4)n1=qn[j];if(p[j]===5)n2=pn[j];if(q[j]===5)n2=qn[j];}
      if(n1[0]>=n2[1]||n2[0]>=F){count[9]++;continue;}
    }
  }
  if(l===45||visited>250000)throw Error("unclosed interval: "+[k,a,b,l]);
  if(a[1]-a[0]>b[1]-b[0]){
   let s=(a[0]+a[1])/2n;list.push([[a[0],s],b,l+1],[[s,a[1]],b,l+1]);
  }else{
   let s=(b[0]+b[1])/2n;list.push([a,[b[0],s],l+1],[a,[s,b[1]],l+1]);
  }
 }
 console.log(k,visited,depth,count.join(","),"PASS");
}
for(let k of (process.argv.length>2?process.argv.slice(2).map(Number):rows.map((_,i)=>i))) {
 assert(Number.isInteger(k)&&k>=0&&k<rows.length,"row index");
 if(k!==32)run(k);
}
