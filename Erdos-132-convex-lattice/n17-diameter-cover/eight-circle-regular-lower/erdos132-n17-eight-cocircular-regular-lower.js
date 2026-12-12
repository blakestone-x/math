// Node.js >=16. Exact/interval certificate for eight anchors from the
// regular polygons of orders 8 through 11. Directed BigInt interval
// endpoints use scale 10^30; all decisions are necessary conditions.
const W=10n**30n;
const dep=n=>[BigInt(n)*W,BigInt(n)*W];
function ck(test,msg){if(!test)throw Error(msg);}
const imin=a=>a.reduce((x,y)=>x<y?x:y),imax=a=>a.reduce((x,y)=>x>y?x:y);
function fd(a,b){ck(b!==0n,"zero divisor");if(b<0n)return fd(-a,-b);let q=a/b;if(a%b<0n)q--;return q;}
const cd=(a,b)=>-fd(-a,b);
const ia=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], is=(a,b)=>ia(a,neg(b));
function im(a,b){const z=a.flatMap(x=>b.map(y=>x*y));return [fd(imin(z),W),cd(imax(z),W)];}
function id(a,b){
 ck(b[0]>0n||b[1]<0n,"interval divisor straddles zero");
 const lo=a.flatMap(x=>b.map(y=>fd(x*W,y))), hi=a.flatMap(x=>b.map(y=>cd(x*W,y)));
 return [imin(lo),imax(hi)];
}
function rootfloor(n){
 ck(n>=0n,"negative square-root endpoint");
 let lo=0n,hi=1n;while(hi*hi<=n)hi*=2n;
 while(hi-lo>1n){const m=(lo+hi)>>1n;if(m*m<=n)lo=m;else hi=m;}
 return lo;
}
function ir(a){
 ck(a[0]>=0n,"square-root interval has negative lower endpoint");
 const x=rootfloor(a[0]*W),y=rootfloor(a[1]*W);
 return [x,y*y===a[1]*W?y:y+1n];
}
const dj=(a,b)=>a[1]<b[0]||b[1]<a[0];
// Node.js >= 16. Exact regular-polygon one-point extension audit.
// All BigInt polynomials are reduced modulo Phi_{2h}.

const Z=0n,O=1n;
const reduce=(a)=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const psub=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)-(b[i]??Z)));
const padd=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)+(b[i]??Z)));
const pmul=(a,b)=>{let c=Array(a.length+b.length-1).fill(Z); for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return reduce(c);};
const pq=(a,b,quot=false)=>{let c=[...a],q=Array(Math.max(1,c.length-b.length+1)).fill(Z);while(c.length>=b.length&&c.some(Boolean)){let i=c.length-b.length,s=c.at(-1);q[i]=s;for(let j=0;j<b.length;j++)c[i+j]-=s*b[j];reduce(c);} if(quot&&c.some(Boolean)) throw Error("remainder"); return quot?reduce(q):c;};
const cyclo=(n)=>{let a=Array(n+1).fill(Z);a[n]=O;a[0]=-O;for(let d=1;d<n;d++)if(n%d==0)a=pq(a,cyclo(d),true);return a;};
const is0=(a)=>a.length==1&&!a[0], eq=(a,b)=>is0(psub(a,b));

function fa(t,s){if(!t)throw Error(s);}
function popcount(m){let c=0;for(;m;m&=m-1)c++;return c;}


function prime(p){for(let d=2;d*d<=p;d++)if(p%d===0)return false;return true;}

function pop(m){let r=0;for(;m;m&=m-1)r++;return r;}
function ctx(h){
 let p=h*19+1;while(!prime(p))p+=h;
 const m=x=>(x%p+p)%p;
 function pow(a,k){let b=1;for(;k;k>>=1,a=m(a*a))if(k&1)b=m(a*b);return b;}
 let g=2;while(pow(g,h)!==1||Array.from({length:h-1},(_,i)=>i+1).some(i=>pow(g,i)===1))g++;
 const V=Array.from({length:h},(_,i)=>[pow(g,i),pow(g,(h-i)%h)]);
 const d=(a,b)=>m(m(a[0]-b[0])*m(a[1]-b[1]));
 const dOld=Array.from({length:h>>1},(_,j)=>d(V[0],V[j+1]));
 ck(new Set([0,...dOld]).size===1+dOld.length,"old collision");
 return {h,p,m,g,V,d,dOld,inv:a=>pow(m(a),p-2)};
}
function filterMod(h){
 const {p,m,g,V,d,dOld,inv}=ctx(h);
 const oldS=new Set(dOld);
 const q=8-dOld.length, rows=[];
 let raw=0,abs=0,keys=new Set;
 for(let i=0;i<h-2;i++)for(let j=i+1;j<h-1;j++)for(let k=j+1;k<h;k++){
  const a=m(V[j][1]-V[i][1]),b=m(V[j][0]-V[i][0]),c=m(V[k][1]-V[i][1]),e=m(V[k][0]-V[i][0]);
  const det=m(a*e-b*c); ck(det,"zero modular determinant");const id=inv(det);
  for(let u=0;u<dOld.length;u++)for(let v=0;v<dOld.length;v++)for(let w=0;w<dOld.length;w++){
   raw++;
   const f=m(dOld[u]-dOld[v]),l=m(dOld[u]-dOld[w]), x=m(m(f*e-b*l)*id),y=m(m(a*l-c*f)*id);
   if(d([x,y],V[i])!==dOld[u])continue;abs++;
   let old=0,nov=new Map;
   for(let t=0;t<h;t++){
    const z=d([x,y],V[t]);
    if(oldS.has(z))old++;else nov.set(z,(nov.get(z)??0)+1);
   }
   if(old+[...nov.values()].sort((x,y)=>y-x).slice(0,q).reduce((x,y)=>x+y,0)<8)continue;
   rows.push([i,j,k,u,v,w]);keys.add([x,y].join());
  }
 }
 return {h,p,g,raw,abs,mod:rows.length,keys:keys.size,rows};
}

function dsq(a){
 if(a[0]>=0n)return im(a,a);
 if(a[1]<=0n)return im(neg(a),neg(a));
 return [0n,imax([cd(a[0]*a[0],W),cd(a[1]*a[1],W)])];
}
const twice=a=>ia(a,a);
const pd=(p,r)=>ia(dsq(is(p[0],r[0])),dsq(is(p[1],r[1])));
const absI=a=>a[0]>=0n?a:a[1]<=0n?neg(a):[0n,imax([-a[0],a[1]])];
function ring(h){
 const f=(x)=>{
  let a=1n,b=x;
  for(let i=2;i<=h-1;i++)[a,b]=[b,x*b-W*W*a];
  return b;
 };
 let lo=9n*W/5n,hi=2n*W;
 ck(f(lo)<0n&&f(hi)>0n,"Chebyshev bracket endpoints");
 while(hi-lo>1n){
  const m=(lo+hi)>>1n,v=f(m);
  if(v===0n){lo=m;hi=m;break;}
  if(v<0n)lo=m;else hi=m;
 }
 const cos=id([lo,hi],dep(2)),sin=ir(is(dep(1),dsq(cos))),N=2*h;
 const I=[[dep(1),dep(0)]];
 for(let i=1;i<N;i++){
  const [a,b]=I[i-1];
  I.push([is(im(cos,a),im(sin,b)),ia(im(cos,b),im(sin,a))]);
 }
 const C=cyclo(N),rem=p=>pq(p,C),mul=(a,b)=>rem(pmul(a,b));
 const ix=k=>(k%N+N)%N, trig=k=>I[ix(k)], proI=k=>twice(trig(k)[0]);
 const x=k=>{k=ix(k);let a=Array(k+1).fill(Z);a[k]=O;return rem(a);};
 const pro=k=>padd(x(k),x(-k)), V=Array.from({length:h},(_,i)=>[x(2*i),x(-2*i)]), VI=V.map((_,i)=>trig(2*i));
 const D=Array.from({length:h>>1},(_,i)=>psub([2n],pro(2*(i+1)))), DI=D.map((_,i)=>is(dep(2),proI(2*(i+1))));
 const ds=P=>VI.map(v=>pd(P,v));
 return {h,N,mul,pro,trig,proI,x,V,VI,D,DI,ds};
}
function qEval({S,B},t,mul){return padd(psub(mul([t],[t]),mul(S,[t])),B);}
function duplicates(a,b,mul){
 if(eq(a.S,b.S)){
  if(!eq(a.B,b.B))return false;
  return a.branch===b.branch;
 }
 const A=psub(b.B,a.B),U=psub(b.S,a.S),AU=mul(A,U),A2=mul(A,A),U2=mul(U,U);
 for(const p of [a,b])if(!is0(padd(psub(A2,mul(p.S,AU)),mul(p.B,U2))))return false;
 const Q=id(is(b.BI,a.BI),is(b.SI,a.SI));
 for(const p of [a,b]){
  ck(!dj(Q,p.T),"common radius missed its selected root");
  if(p.other!==null)ck(dj(Q,p.other),"common radius did not identify unique root");
 }
 return true;
}
function profiles(h,rows){
 const R=ring(h),{N,mul,pro,trig,proI,x,V,VI,D,DI,ds}=R, H=[];
 let exact=0,on=0,onAxis=0,center=0;
 for(const [i,j,k,u,v,w] of rows){
  const a=psub(V[j][1],V[i][1]),b=psub(V[j][0],V[i][0]),c=psub(V[k][1],V[i][1]),e=psub(V[k][0],V[i][0]);
  const F=psub(mul(a,e),mul(b,c)),F2=mul(F,F);ck(!is0(F),"singular exact");
  const f=psub(D[u],D[v]),l=psub(D[u],D[w]),X=psub(mul(f,e),mul(b,l)),Y=psub(mul(a,l),mul(c,f));
  const dist=mul(psub(X,mul(F,V[i][0])),psub(Y,mul(F,V[i][1])));
  if(!eq(dist,mul(D[u],F2)))continue;
  exact++;
  if(eq(mul(X,Y),F2)){on++;continue;}
  if(is0(X)&&is0(Y)){center++;continue;}
  let axis=false;
  for(let b=0;b<h;b++)if(eq(X,mul(x(2*b),Y))){axis=true;break;}
  if(axis){onAxis++;continue;}
  throw Error("a nonaxis noncentral profile survived the exact Cramer test");
 }
 const A=Array.from({length:N},()=>[]);
 let roots=0,rootSkip=0,dup=0;
 for(let a=0;a<=1-(h%2);a++){
  const S=[];
  for(let j=0;j<h;j++){
   const v=pro(2*j-a), J=proI(2*j-a);
   if(!S.some(p=>eq(p.v,v)))S.push({v,J});
  }
  for(const {v:S0,J:SI} of S)for(let u=0;u<D.length;u++){
   const B=psub([O],D[u]),BI=is(dep(1),DI[u]),f=psub(mul(S0,S0),mul([4n],B)),F=is(dsq(SI),im(dep(4),BI));
   if(F[1]<0n)continue;
   ck(is0(f)||F[0]>0n,"quadratic discriminant sign unresolved");
   const r=is0(f)?dep(0):ir(F), lo=id(is(SI,r),dep(2)),hi=id(ia(SI,r),dep(2));
   ck(is0(f)||dj(lo,hi),"distinct roots not isolated");
   for(const branch of (is0(f)?[1]:[-1,1])){
    roots++;
    const T=branch<0?lo:hi,other=is0(f)?null:branch<0?hi:lo;
    if([-1n,0n,1n].some(z=>is0(qEval({S:S0,B},z,mul))&&!dj(T,dep(z)))){rootSkip++;continue;}
    ck(T[0]>0n||T[1]<0n,"quadratic sign not isolated");
    const sign=T[1]<0n?-1:1;
    const row=sign>0?{S:S0,SI,B,BI,T,other,branch}:{
     S:S0.map(v=>-v),SI:neg(SI),B,BI,T:neg(T),other:other===null?null:neg(other),branch:-branch
    };
    for(let k=0;k<h;k++){
     const ray=(a+2*k+(sign<0?h:0))%N,R=A[ray];
     const ov=R.filter(p=>!dj(p.T,row.T));
     if(ov.length){ck(ov.length===1&&duplicates(ov[0],row,mul),"unresolved axis radius equality");dup++;continue;}
     const P=trig(ray).map(v=>im(row.T,v));R.push({...row,P,kind:"axis"});
    }
   }
  }
 }
 const G=H.concat(A.flat(),[{P:[dep(0),dep(0)],kind:"center"}]);
 for(const p of G)p.L=ds(p.P);
 return {h,G,R,stats:{exact,on,onAxis,center,linear:H.length,roots,rootSkip,dup,axis:A.flat().length}};
}

function cluster(records){
 const R=records.slice().sort((a,b)=>a.box[0]<b.box[0]?-1:a.box[0]>b.box[0]?1:a.box[1]<b.box[1]?-1:a.box[1]>b.box[1]?1:0);
 const bounds=[];
 for(const r of R){
  const [l,u]=r.box;
  if(!bounds.length||l>bounds.at(-1)[1])bounds.push([l,u]);
  else if(u>bounds.at(-1)[1])bounds.at(-1)[1]=u;
  r.id=bounds.length-1;
 }
 return bounds;
}
function clique(points,allowed,paired){
 const A=points.map((x,i)=>new Set(points.map((q,j)=>j).filter(j=>j>i&&allowed(paired(x,points[j])))));
 let best=0;
 function dfs(L,k){
  best=Math.max(best,k);
  for(let i=0;i<L.length;i++){
   if(k+L.length-i<=best)return;
   const v=L[i],R=L.slice(i+1).filter(j=>A[v].has(j));
   dfs(R,k+1);
  }
 }
 dfs(points.map((_,i)=>i),0);return best;
}
function audit(h){
 const M=filterMod(h),{G,R,stats}=profiles(h,M.rows),{DI,D,pro,proI,trig}=R,q=8-D.length;
 const olds=DI.map(box=>({box})), anchors=G.map(p=>p.L.map(box=>({box})));
 const input=olds.concat(anchors.flat());
 const fine=cluster(input), fineOld=new Set(olds.map(o=>o.id)), masks=[];
 const pcs=new Map();
 const key=(i,j)=>i<j?i*G.length+j:j*G.length+i;
 const max0=h===8?8:h===9?2:0;
 for(let mask=0;mask<1<<h;mask++)if(popcount(mask)===8&&(h===8||(mask&1)===0)){
  const K=Array.from({length:h},(_,j)=>j).filter(j=>(mask&(1<<j))!==0);
  const ids=G.map((p,i)=>K.map(j=>anchors[i][j].id));
  const novel=ids.map(L=>[...new Set(L.filter(r=>!fineOld.has(r)))]);
  const pool=G.map((_,i)=>i).filter(i=>
    novel[i].length<=q&&(G[i].kind==="center"||ids[i].some(r=>fineOld.has(r))));
  const seeds=new Set();
  if(max0)for(const i of pool){
   ck(novel[i].length>0,"fixed point lacks a certified novel level");
   seeds.add(novel[i][0]);
  }
  for(let i=0;i<pool.length;i++)for(let j=i+1;j<pool.length;j++){
   const u=pool[i],v=pool[j],s=key(u,v);
   if(!pcs.has(s))pcs.set(s,{box:pd(G[u].P,G[v].P)});
  }
  masks.push({K,pool,seeds:[...seeds].map(id=>fine[id])});
 }
 cluster(input.concat([...pcs.values()]));
 const old=new Set(olds.map(z=>z.id));
 let poolMax=0,fixedMax=0,seedMax=0,seedBranches=0,zeroMax=0,zeroPool=0;
 for(const {K,pool,seeds} of masks){
  poolMax=Math.max(poolMax,pool.length);
  const F=pool.map(i=>[...new Set(K.map(j=>anchors[i][j].id).filter(id=>!old.has(id)))]);
  let fbest=0;
  function dfs(j,U,S){
   fbest=Math.max(fbest,U.length);
   for(let i=j;i<pool.length;i++){
    if(U.length+pool.length-i<=fbest)return;
    const v=pool[i],B=new Set([...S,...F[i]]);
    for(const u of U){const id=pcs.get(key(u,v)).id;if(!old.has(id))B.add(id);}
    if(B.size<=q)dfs(i+1,[...U,v],B);
   }
  }
  dfs(0,[],new Set());
  fixedMax=Math.max(fixedMax,fbest);
  if(!max0)continue;
  const a=h===8?1:0,S=[];
  for(const j of K){
   const c=pro(2*j-a);
   if(!S.some(p=>eq(p.c,c)))S.push({c,box:proI(2*j-a)});
  }
  ck(S.length===4,"wrong zero-old axis level count");
  seedMax=Math.max(seedMax,seeds.length);
  for(const w of seeds)for(const {box:s} of S){
   const f=ia(dsq(s),im(dep(4),is(w,dep(1))));
   if(f[1]<0n)continue;
   const r=ir([f[0]<0n?0n:f[0],f[1]]);
   for(const t0 of [id(is(s,r),dep(2)),id(ia(s,r),dep(2))]){
    seedBranches++;
    const t=h===8?absI(t0):t0;
    const levels=S.map(({box:s})=>is(ia(dep(1),dsq(t)),im(t,s)));
    const allowed=DI.concat(levels), fits=d=>allowed.some(z=>!dj(z,d));
    const Z=Array.from({length:max0},(_,k)=>{
     const P=trig(h===8?a+2*k:k*h).map(v=>im(t,v));
     return {P,L:R.ds(P)};
    });
    const pts=pool.map(j=>({...G[j],j})).concat(Z).filter(p=>K.every(j=>fits(p.L[j])));
    zeroPool=Math.max(zeroPool,pts.length);
    const n=clique(pts,fits,(u,v)=>u.j!==undefined&&v.j!==undefined?pcs.get(key(u.j,v.j)).box:pd(u.P,v.P));
    zeroMax=Math.max(zeroMax,n);
   }
  }
 }
 return {h,p:M.p,g:M.g,raw:M.raw,abs:M.abs,mod:M.mod,...stats,global:G.length,masks:masks.length,
         pairIntervals:pcs.size,poolMax,fixedMax,seedMax,seedBranches,zeroPool,zeroMax,zeroOnly:max0};
}

const expect=[{"h":8,"p":193,"g":9,"raw":3584,"abs":312,"mod":296,"exact":296,"on":280,"onAxis":16,"center":0,"linear":0,"roots":66,"rootSkip":8,"dup":248,"axis":216,"global":217,"masks":1,"pairIntervals":23436,"poolMax":217,"fixedMax":4,"seedMax":79,"seedBranches":564,"zeroPool":16,"zeroMax":3,"zeroOnly":8},{"h":9,"p":181,"g":39,"raw":5376,"abs":648,"mod":648,"exact":612,"on":504,"onAxis":108,"center":0,"linear":0,"roots":36,"rootSkip":4,"dup":27,"axis":261,"global":262,"masks":1,"pairIntervals":32131,"poolMax":254,"fixedMax":3,"seedMax":105,"seedBranches":728,"zeroPool":9,"zeroMax":2,"zeroOnly":2},{"h":10,"p":191,"g":7,"raw":15000,"abs":920,"mod":880,"exact":880,"on":840,"onAxis":40,"center":0,"linear":0,"roots":100,"rootSkip":10,"dup":490,"axis":410,"global":411,"masks":9,"pairIntervals":6062,"poolMax":65,"fixedMax":3,"seedMax":0,"seedBranches":0,"zeroPool":0,"zeroMax":0,"zeroOnly":0},{"h":11,"p":331,"g":74,"raw":20625,"abs":1320,"mod":1320,"exact":1320,"on":1320,"onAxis":0,"center":0,"linear":0,"roots":54,"rootSkip":5,"dup":0,"axis":539,"global":540,"masks":45,"pairIntervals":5808,"poolMax":33,"fixedMax":1,"seedMax":0,"seedBranches":0,"zeroPool":0,"zeroMax":0,"zeroOnly":0}];
for(let h=8;h<=11;h++){
 const row=audit(h);
 if(JSON.stringify(row)!==JSON.stringify(expect[h-8]))throw Error("audit or geometry counts changed");
 if(Math.max(row.fixedMax,row.zeroMax,row.zeroOnly)>=9)throw Error("nine off-circle points not excluded");
 console.log(JSON.stringify(row));
}
