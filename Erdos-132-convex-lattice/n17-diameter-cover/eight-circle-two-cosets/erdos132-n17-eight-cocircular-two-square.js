// Node.js >=16. Exact phase and packing certificate for two square cosets.
// Coefficient field Q(i); Y=exp(iθ), T=tan(θ/2).
const z=[0n,0n], o=[1n,0n], sz=f=>f.every(a=>!a), fs=(a,b,s=1n)=>a.map((x,i)=>x+s*b[i]), fi=(a,s)=>a.map(x=>x*s);
function fm([a,b],[c,d]){return [a*c-b*d,a*d+b*c];}
function eta(i){i=(i%4+4)%4;return [[1n,0n],[0n,1n],[-1n,0n],[0n,-1n]][i];}
const ig=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b];}return a;};
const trim=a=>{while(a.length>1&&sz(a.at(-1)))a.pop();return a;};
const P0=a=>a.every(sz), deg=a=>P0(a)?-1:a.length-1;
function ps(a,b,s=1n){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>fs(a[i]||z,b[i]||z,s)));}
function pm(a,b){let c=Array(a.length+b.length-1).fill(z);for(let i=0;i<a.length;i++)if(!sz(a[i]))for(let j=0;j<b.length;j++)if(!sz(b[j]))c[i+j]=fs(c[i+j],fm(a[i],b[j]));return trim(c);}
function pg(a){return a.reduce((g,f)=>f.reduce((g,x)=>ig(g,x),g),0n);}
function primitive(a){const g=pg(a);return g>1n?a.map(f=>f.map(x=>x/g)):a;}
function aut(a,k){return a.reduce((s,x,i)=>fs(s,fi(eta(i*k),x)),z);}
function cof(a){return aut(a,3);}
// Multiplication by the product of the other three Galois conjugates
// makes the leading coefficient an integer norm without taking fractions.
function normalizeLC(a){
 if(P0(a))return a;
 const l=a.at(-1);
 if(l.slice(1).every(x=>!x))return l[0]<0n?a.map(f=>fi(f,-1n)):a;
 const z=cof(l);return primitive(a.map(f=>fm(f,z)));
}
// Fraction-free pseudoremainder: multiply the dividend by LC(b) before
// removing one leading term. Dividing integer content changes only a unit.
function prem(a,b){if(P0(b))throw Error("zero divisor");a=primitive(a);b=normalizeLC(b);const l=b.at(-1);
 while(a.length>=b.length&&!P0(a)){
   const k=a.length-b.length,r=a.at(-1);
   a=trim(a.map((f,i)=>i<k?fm(l,f):fs(fm(l,f),fm(r,b[i-k]),-1n)));
   a=primitive(a);
 }
 return a;
}
function exactgcd(a,b){a=normalizeLC(a);b=normalizeLC(b);while(!P0(b)){if(b.length===1)return [o];[a,b]=[b,normalizeLC(prem(a,b))];}return a;}
// Return an exact quotient up to a nonzero scalar, or fail closed.
function pquot(a,b){b=normalizeLC(b);a=[...a];const l=b.at(-1),q=Array(Math.max(a.length-b.length+1,1)).fill(z);
 while(a.length>=b.length&&!P0(a)){
  const k=a.length-b.length,r=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]=fm(q[i],l);
  q[k]=r;
  a=trim(a.map((f,i)=>i<k?fm(l,f):fs(fm(l,f),fm(r,b[i-k]),-1n)));
 }
 if(!P0(a))throw Error("not divisible");
 return normalizeLC(primitive(q));
}
function strip(a){a=trim(a);if(!P0(a))while(a.length>1&&sz(a[0]))a=a.slice(1);return primitive(a);}

function X(d){return [...Array(d).fill(z),o];}
function makeZ(h){
 const V=[];
 for(let s=0;s<2;s++)for(let j=0;j<h;j++)V.push([X(1+s).map(a=>fm(a,eta(j))),X(1-s).map(a=>fm(a,eta(-j)))]);
 const W=[];
 for(let j=1;j<=(h>>1);j++){
  const a=fs(fs(fi(o,2n),eta(j),-1n),eta(-j),-1n);
  W.push([z,a]);
 }
 for(let j=0;j<h;j++)W.push([fi(eta(-j),-1n),fi(o,2n),fi(eta(j),-1n)]);
 return [V,W];
}
function makeRow(V,W,i,j,k,u,v,w){
 const [A,B]=V[i];
 const a=ps(V[j][1],B,-1n),b=ps(V[j][0],A,-1n),c=ps(V[k][1],B,-1n),d=ps(V[k][0],A,-1n);
 const f=ps(W[u],W[v],-1n),l=ps(W[u],W[w],-1n);
 const D=ps(pm(a,d),pm(b,c),-1n),P=ps(pm(f,d),pm(b,l),-1n),Q=ps(pm(a,l),pm(c,f),-1n);
 const d2=pm(D,D),px=pm(P,X(1)),qx=pm(Q,X(1)),unit=strip(ps(pm(P,Q),d2,-1n));
 const abs=strip(ps(pm(ps(px,pm(A,D),-1n),ps(qx,pm(B,D),-1n)),pm(pm(W[u],X(1)),d2),-1n));
 const rel=(j,w)=>strip(ps(ps(pm(ps(V[j][1],B,-1n),P),pm(ps(V[j][0],A,-1n),Q)),pm(ps(W[u],W[w],-1n),D),-1n));
 const dist=(j,l)=>strip(ps(pm(ps(V[j][1],V[l][1],-1n),P),pm(ps(V[j][0],V[l][0],-1n),Q)));
 return {D,P,Q,abs,unit,rel,dist};
}
function remove(a,f){
 if(deg(a)<=0)return a;
 if(P0(f))return [o];
 let g;
 while((g=exactgcd(a,f)).length>1)a=pquot(a,g);
 return a;
}
function audit(h){
 const [V,W]=makeZ(h),n=V.length,m0=h===4?4:6, Memo=new Map(), rows=[];
 const forb=Array.from({length:2*h},(_,i)=>ps(X(i+1),[o],-1n));
 let total=0, triv=0, first=0, rare=0, generic=0, off=0, active=0;
 function stripPhase(g){
  g=normalizeLC(g);
  const key=g.join(";");
  if(!Memo.has(key)){
   for(const f of forb)g=remove(g,f);
   Memo.set(key,g);
  }
  return Memo.get(key);
 }
 for(let i=0;i<n-2;i++)for(let j=i+1;j<n-1;j++)for(let k=j+1;k<=n-1-(m0-3);k++)
 for(let u=0;u<W.length;u++)for(let v=0;v<W.length;v++)for(let w=0;w<W.length;w++){
  total++;
  const r=makeRow(V,W,i,j,k,u,v,w), {D,P,Q,abs,unit,rel}=r;
  const ctr=exactgcd(P,Q);
  if(P0(unit)||P0(ctr)||P0(D)){triv++;continue;}
  if(deg(abs)===0){first++;continue;}
  let g0=stripPhase(abs);
  for(const f of [D,unit,ctr])g0=remove(g0,f);
  if(deg(g0)===0){rare++;continue;}
  active++;
  const sols=new Map;
  function solve(j,l,g){
   if(deg(g)===0)return;
   if(l===m0){
    if(deg(g)>0){
     g=stripPhase(g);
     for(const f of [D,unit,ctr])g=remove(g,f);
    }
    if(deg(g)===0)return;
    const key=g.join(";");
    sols.set(key,g);return;
   }
   if(n-j<m0-l)return;
   solve(j+1,l,g);
   for(let a=0;a<W.length;a++){
    const f=rel(j,a);
    solve(j+1,l+1,exactgcd(g,f));
   }
  }
  solve(k+1,3,g0);
  for(const g of sols.values()){
   off++;
   if(P0(g))generic++;
   rows.push({i,j,k,u,v,w,D,P,Q,g});
  }
 }
 return {h,n,m0,total,triv,first,rare,active,off,generic,rows};
}
function zgcd(a,b){
 const Z0=0n;
 const stripz=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
 const norm=a=>{
  a=stripz(a);
  if(a.every(x=>!x))return [Z0];
  let g=a.reduce((u,v)=>ig(u,v),Z0);
  if(a.at(-1)<Z0)g=-g;
  return a.map(x=>x/g);
 };
 a=norm(a);b=norm(b);
 while(b.some(Boolean)){
  if(b.length===1)return [1n];
  while(a.length>=b.length&&a.some(Boolean)){
   const d=a.length-b.length,A=a.at(-1),B=b.at(-1);
   a=norm(a.map((v,i)=>v*B-A*(b[i-d]??Z0)));
  }
  [a,b]=[b,a];
 }
 return a;
}
function realPhase(g){
 if(P0(g))return [0n];
 const d=g.length-1;
 const plus=[[1n,0n],[0n,1n]], minus=[[1n,0n],[0n,-1n]], U=[[o]],V=[[o]];
 for(let i=1;i<=d;i++){U.push(pm(U.at(-1),plus));V.push(pm(V.at(-1),minus));}
 let F=[z];
 for(let j=0;j<=d;j++)F=ps(F,pm([g[j]],pm(U[j],V[d-j])));
 const out=zgcd(F.map(v=>v[0]),F.map(v=>v[1]));
 if(out.length===1)return out;
 const n=out.length-1, U0=[[o]], V0=[[o]];
 for(let i=1;i<=n;i++){U0.push(pm(U0.at(-1),[z,[5n,0n]]));V0.push(pm(V0.at(-1),[[12n,0n],[12n,0n]]));}
 let S=[z];
 for(let j=0;j<=n;j++)S=ps(S,pm([[out[j],0n]],pm(U0[j],V0[n-j])));
 if(!S.some(v=>v[0]>0n)||!S.some(v=>v[0]<0n))return [1n];
 return out;
}
function refine(rows){
 const [V,W]=makeZ(4), memo=new Map(), kept=[];
 let arced=0, full=0;
 function real(g){
  if(deg(g)<=0)return deg(g)<0?[0n]:[1n];
  g=normalizeLC(g);
  const key=g.join(";");
  if(!memo.has(key))memo.set(key,realPhase(g));
  return memo.get(key);
 }
 for(const r of rows){
  const {i,j,k,u,v,w}=r;
  const P=real(r.g);
  if(P.length===1&&P[0]===1n)continue;
  arced++;
  const row=makeRow(V,W,i,j,k,u,v,w);
  const K=Array.from({length:8},(_,l)=>l).filter(l=>![i,j,k].includes(l));
  const gOK=new Map();
  function solve(j,g,N){
   if(deg(g)===0)return;
   const p=real(g);
   if(p.length===1&&p[0]===1n)return;
   if(j===K.length){gOK.set(g.join(";"),{g,p});return;}
   const a=K[j];
   for(let u=0;u<W.length;u++)solve(j+1,exactgcd(g,row.rel(a,u)),N);
   for(const v of N)solve(j+1,exactgcd(g,row.dist(a,v)),N);
   if(N.length<2)solve(j+1,g,[...N,a]);
  }
  solve(0,r.g,[]);
  for(const {g,p} of gOK.values()){full++;kept.push({...r,g,p});}
 }
 return {arced,full,phasePolys:memo.size,kept};
}
const ztrim=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
function znorm(a){
 a=ztrim(a);if(!a.some(Boolean))return [0n];
 let g=a.reduce((u,v)=>ig(u,v),0n);if(a.at(-1)<0n)g=-g;
 return a.map(b=>b/g);
}
function zquo(a,b){
 a=znorm(a);b=znorm(b);
 const g=b.at(-1),r=Array(Math.max(1,a.length-b.length+1)).fill(0n);
 while(a.length>=b.length&&a.some(Boolean)){
  const k=a.length-b.length,c=a.at(-1);
  for(let i=0;i<r.length;i++)r[i]*=g;
  r[k]+=c;
  a=ztrim(a.map((v,j)=>v*g-c*(b[j-k]??0n)));
 }
 if(a.some(Boolean))throw Error("nonexact real quotient");
 return znorm(r);
}
function squareFree(p){
 const dt=p.slice(1).map((v,i)=>v*BigInt(i+1));
 return zquo(p,zgcd(p,dt));
}
function phaseAtoms(L){
 const F=[];
 for(let p of L){
  p=squareFree(p);
  for(let i=0,n=F.length;i<n&&p.length>1;i++){
   const q=F[i],g=zgcd(p,q);
   if(g.length===1)continue;
   F[i]=g;if(g.length!==q.length)F.push(zquo(q,g));
   p=zquo(p,g);
  }
  if(p.length>1)F.push(p);
 }
 return F;
}
function cayley(g){
 const n=g.length-1, plus=[o,[0n,1n]],minus=[o,[0n,-1n]],A=[[o]],B=[[o]];
 for(let i=1;i<=n;i++){A.push(pm(A.at(-1),plus));B.push(pm(B.at(-1),minus));}
 let U=[z];
 for(let i=0;i<=n;i++)U=ps(U,pm([g[i]],pm(A[i],B[n-i])));
 return U;
}
function equalOn(r,s,p){
 for(const t of ["P","Q"]){
  const F=ps(pm(r[t],s.D),pm(s[t],r.D),-1n),U=cayley(F);
  for(let i=0;i<2;i++)if(zgcd(p,U.map(v=>v[i])).length!==p.length)return false;
 }
 return true;
}
function analyzeRows(rows){
 const unique=[...new Map(rows.map(r=>[r.p.join(),r.p])).values()];
 const atoms=phaseAtoms(unique), stats=[];
 for(const atom of atoms){
  const M=rows.filter(r=>zgcd(r.p,atom).length===atom.length),P=[];
  for(const r of M)if(!P.some(w=>equalOn(r,w,atom)))P.push(r);
  stats.push({atom,n:M.length,profiles:P});
 }
 return stats;
}

function squarePacking(phases){
 const [V,W]=makeZ(4);
 const info=[];
 let splits=0;
 const zero={P:[z],Q:[z],D:[o]};
 function sqdist(p,r){
  const P=ps(pm(p.P,r.D),pm(r.P,p.D),-1n),Q=ps(pm(p.Q,r.D),pm(r.Q,p.D),-1n),D=pm(p.D,r.D);
  return [pm(P,Q),pm(D,D)];
 }
 const anchors=V.map(([P,Q])=>({P,Q,D:X(1)}));
 const old=W.map(p=>[p,X(1)]);
 for(const phase of phases){
  const P=phase.profiles.concat([zero]);
  if(P.length<=8){info.push({atom:phase.atom,pool:P.length,packing:P.length,check:"count"});continue;}
  const crossCache=new Map();
  const dist=P.map(v=>anchors.map(w=>sqdist(v,w)));
  const between=P.map(v=>P.map(w=>sqdist(v,w)));
  function assess(atom){
   const values=old.concat([[[z],[o]]]);
   const getId=(L)=>{
    for(let i=0;i<values.length;i++){
     const M=values[i];
     const f=ps(pm(L[0],M[1]),pm(M[0],L[1]),-1n),key=normalizeLC(f).join(";");
     if(!crossCache.has(key))crossCache.set(key,cayley(f));
     const F=crossCache.get(key),p=zgcd(zgcd(atom,F.map(v=>v[0])),F.map(v=>v[1]));
     if(p.length===1)continue;
     if(p.length===atom.length)return i;
     throw {split:p};
    }
    values.push(L);
    return values.length-1;
   };
   try{
    const Q=dist.map(L=>[...new Set(L.map(getId).filter(v=>v>=old.length))]);
    const U=P.map((_,j)=>j).filter(j=>Q[j].length<=2);
    const pair=between.map((L,i)=>L.map((d,j)=>j>i?getId(d):-1));
    let max=0;
    function dfs(i,T,N){
     max=Math.max(max,T.length);
     for(let k=i;k<U.length;k++){
      if(T.length+U.length-k<=max)return;
      const j=U[k],M=new Set([...N,...Q[j]]);
      let clash=false;
      for(const t of T){
       const v=pair[t][j];
       if(v===old.length){clash=true;break;}
       if(v>old.length)M.add(v);
      }
      if(!clash&&M.size<=2)dfs(k+1,T.concat(j),M);
     }
    }
    dfs(0,[],new Set());
    info.push({atom,pool:P.length,packing:max,check:"exact"});
   }catch(e){
    if(!e.split)throw e;
    splits++;
    assess(e.split);
    assess(zquo(atom,e.split));
   }
  }
  assess(phase.atom);
 }
 return {splits,info,max:Math.max(...info.map(r=>r.packing))};
}
const A=audit(4), B=refine(A.rows), C=analyzeRows(B.kept), D=squarePacking(C);
const {rows,...r}=A,{kept,...s}=B;
if([r.total,r.triv,r.first,r.rare,r.active,r.off,r.generic].join()!=="7560,430,20,1055,6055,1528,0")throw Error("four-old audit changed");
if([s.arced,s.full,s.phasePolys,C.length,D.splits,D.max].join()!=="292,172,130,24,0,6")throw Error("phase/packing audit changed");
console.log(JSON.stringify(r));
console.log(JSON.stringify({...s,atoms:C.length,splits:D.splits,max:D.max}));
for(const p of D.info)console.log(JSON.stringify({...p,atom:p.atom.map(String)}));
