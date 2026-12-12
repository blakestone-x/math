// Node.js >=16; exact eight-anchor, three-triangle-coset extension.
// The cyclotomic coefficient field is Q(e), e^2+e+1=0. Coefficients
// are represented by integral vectors (1,e). All phase constraints are
// in Q(e)[Y], with Y=exp(i theta); anchors and old squares are scaled by Y^2.
const z=[0n,0n], o=[1n,0n], sz=f=>f.every(a=>!a), fs=(a,b,s=1n)=>a.map((x,i)=>x+s*b[i]), fi=(a,s)=>a.map(x=>x*s);
function fm([a,b],[c,d]){return [a*c-b*d,a*d+b*c-b*d];}
function eta(i){i=(i%3+3)%3;return [[1n,0n],[0n,1n],[-1n,-1n]][i];}
const ig=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b];}return a;};
const trim=a=>{while(a.length>1&&sz(a.at(-1)))a.pop();return a;};
const P0=a=>a.every(sz), deg=a=>P0(a)?-1:a.length-1;
function ps(a,b,s=1n){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>fs(a[i]||z,b[i]||z,s)));}
function pm(a,b){let c=Array(a.length+b.length-1).fill(z);for(let i=0;i<a.length;i++)if(!sz(a[i]))for(let j=0;j<b.length;j++)if(!sz(b[j]))c[i+j]=fs(c[i+j],fm(a[i],b[j]));return trim(c);}
function pg(a){return a.reduce((g,f)=>f.reduce((g,x)=>ig(g,x),g),0n);}
function primitive(a){const g=pg(a);return g>1n?a.map(f=>f.map(x=>x/g)):a;}
function aut(a,k){return a.reduce((s,x,i)=>fs(s,fi(eta(i*k),x)),z);}
function cof(a){return aut(a,2);}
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

function strip(a){
 a=trim(a);if(!P0(a))while(a.length>1&&sz(a[0]))a=a.slice(1);return primitive(a);
}
function X(d){return [...Array(d).fill(z),o];}


function makeZ(h){
 const V=[];
 for(let r=-1;r<=1;r++)for(let j=0;j<3;j++)V.push([X(2+r).map(a=>fm(a,eta(j))),X(2-r).map(a=>fm(a,eta(-j)))]);
 const W=[[z,z,[3n,0n]]];
 for(let r=1;r<=2;r++)for(let j=0;j<3;j++){
  const a=X(2+r).map(a=>z);a[2]=fi(o,2n);a[2+r]=fi(eta(j),-1n);a[2-r]=fi(eta(-j),-1n);W.push(a);
 }
 return [V,W];
}
function makeRow(V,W,i,j,k,u,v,w){
 const [A,B]=V[i];
 const a=ps(V[j][1],B,-1n),b=ps(V[j][0],A,-1n),c=ps(V[k][1],B,-1n),d=ps(V[k][0],A,-1n);
 const f=ps(W[u],W[v],-1n),l=ps(W[u],W[w],-1n);
 const D=ps(pm(a,d),pm(b,c),-1n),P=ps(pm(f,d),pm(b,l),-1n),Q=ps(pm(a,l),pm(c,f),-1n);
 const d2=pm(D,D),px=pm(P,X(2)),qx=pm(Q,X(2)),unit=strip(ps(pm(P,Q),d2,-1n));
 const abs=strip(ps(pm(ps(px,pm(A,D),-1n),ps(qx,pm(B,D),-1n)),pm(pm(W[u],X(2)),d2),-1n));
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
 const [V,W]=makeZ(h),n=V.length,m0=6, Memo=new Map(), rows=[];
 const forb=[1,2,3,4,5,6,9,12,15].map(d=>ps(X(d),[o],-1n));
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
}function zgcd(a,b){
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
 const plus=[[1n,0n],[1n,2n]], minus=[[1n,0n],[-1n,-2n]], U=[[o]],V=[[o]];
 for(let i=1;i<=d;i++){U.push(pm(U.at(-1),plus));V.push(pm(V.at(-1),minus));}
 let F=[z];
 for(let j=0;j<=d;j++)F=ps(F,pm([g[j]],pm(U[j],V[d-j])));
 const out=zgcd(F.map(v=>v[0]),F.map(v=>v[1]));
 if(out.length===1)return out;
 const n=out.length-1, U0=[[o]], V0=[[o]];
 for(let i=1;i<=n;i++){U0.push(pm(U0.at(-1),[z,[1n,0n]]));V0.push(pm(V0.at(-1),[[3n,0n],[3n,0n]]));}
 let S=[z];
 for(let j=0;j<=n;j++)S=ps(S,pm([[out[j],0n]],pm(U0[j],V0[n-j])));
 if(!S.some(v=>v[0]>0n)||!S.some(v=>v[0]<0n))return [1n];
 return out;
}
function refine(rows){
 const [V,W]=makeZ(3), memo=new Map(), kept=[];
 const phaseOnly=[];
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
  arced++;phaseOnly.push({p:P,...r});
  const row=makeRow(V,W,i,j,k,u,v,w);
  for(const hole of [0,3]){
  const K=Array.from({length:9},(_,l)=>l).filter(l=>![i,j,k,hole].includes(l));
  const gOK=new Map();
  function solve(j,g,N){
   if(deg(g)===0)return;
   const p=real(g);
   if(p.length===1&&p[0]===1n)return;
   if(j===K.length){gOK.set(g.join(";"),{g,p});return;}
   const a=K[j];
   for(let u=0;u<W.length;u++)solve(j+1,exactgcd(g,row.rel(a,u)),N);
   for(const v of N)solve(j+1,exactgcd(g,row.dist(a,v)),N);
   if(N.length<1)solve(j+1,g,[...N,a]);
  }
  solve(0,r.g,[]);
  for(const {g,p} of gOK.values()){full++;kept.push({...r,g,p,hole});}
  }
 }
 return {arced,full,phasePolys:memo.size,phaseOnly,kept};
}
const A=audit(3),R=refine(A.rows);
const {rows,...counts}=A,{phaseOnly,kept,...refinement}=R;
if([A.total,A.triv,A.first,A.rare,A.active,A.off,A.generic].join()!=="6860,344,0,1872,4644,72,0")throw Error("six-old audit counts changed");
if([R.arced,R.full,R.phasePolys].join()!=="15,3,18")throw Error("arc or palette counts changed");
const phases=new Map();
for(const t of phaseOnly){const s=t.p.join();phases.set(s,(phases.get(s)??0)+1);}
const roots=[...phases.keys()].map(p=>p.split(",").map(BigInt));
for(let i=0;i<roots.length;i++)for(let j=i+1;j<roots.length;j++){
 if(zgcd(roots[i],roots[j]).length!==1)throw Error("phase roots not disjoint");
}
if([...phases].map(a=>a.join(":")).join(";")!=="-1,3,9,21:6;-1,0,9,12:3;-1,4,1:3;-1,0,21:3")throw Error("phase spectrum changed");
const residue=kept.map(r=>[r.hole,r.p.join(),[r.i,r.j,r.k,r.u,r.v,r.w]]);
if(residue.some(r=>r[0]!==3)||new Set(residue.map(r=>r[1])).size!==3)throw Error("outer-hole or simultaneous phase residue");
console.log(JSON.stringify(counts));
console.log(JSON.stringify({...refinement,arcPhases:[...phases],palette:residue}));
