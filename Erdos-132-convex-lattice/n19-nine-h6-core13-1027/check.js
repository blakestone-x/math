// Exact finite-field necessary-condition checker. All thirteen base sites are assumed diameter-inactive.
const crypto=require('crypto');
const choose=(a,k)=>k===0?[[]]:a.flatMap((v,i)=>choose(a.slice(i+1),k-1).map(t=>[v,...t]));
const assert=(b,m)=>{if(!b)throw Error(m)};
function field(p){
 const mod=x=>((x%p)+p)%p;
 const pow=(x,k)=>{let y=1;for(;k;k>>=1,x=mod(x*x))if(k&1)y=mod(y*x);return y;};
 const inv=x=>{assert(mod(x)!==0,'division by zero');return pow(x,p-2)};
 const sub=(a,b)=>[mod(a[0]-b[0]),mod(a[1]-b[1])];
 const norm=a=>mod(a[0]*a[1]);
 const dist=(a,b)=>norm(sub(a,b));
 const det=(a,b)=>mod(a[0]*b[1]-a[1]*b[0]);
 const root=n=>{for(let x=2;x<p;x++)if(pow(x,n)===1&&Array.from({length:n-1},(_,i)=>i+1).every(k=>pow(x,k)!==1))return x;throw Error('root');};
 function core(B){
  const old=[...new Set(choose(B,2).map(([a,b])=>dist(a,b)))].sort((a,b)=>a-b),O=new Set(old);
  assert([6,7].includes(old.length)&&!O.has(0),'old palette');const k=old.length,budget=9-k,basebudget=budget-1;
  let A=choose(B,2*basebudget+3).find(a=>choose(a,3).every(([x,y,z])=>det(sub(y,x),sub(z,x))!==0));
  if(!A){assert(p===1009&&k===6,'only triangular H needs fallback');A=B.slice(0,9);assert(choose(A,5).every(a=>choose(a,3).some(([x,y,z])=>det(sub(y,x),sub(z,x))!==0)),'no five collinear');}
  const existing=new Set(B.map(a=>a.join(','))),C=new Map();
  function add(X,T,r=null){
   const key=X.join(',');
   if(existing.has(key)){
    assert(r?T.every((a,i)=>dist(X,a)===r[i]):T.every(a=>dist(X,a)===dist(X,T[0])),'existing-site lift');return;
   }
   if(C.has(key))return;
   const ds=B.map(a=>dist(X,a)),N=[...new Set(ds.filter(v=>!O.has(v)))];
   if(N.length<=basebudget)C.set(key,{X,N,counts:old.map(v=>ds.filter(w=>w===v).length)});
  }
  for(const T of choose(A,3)){
   const [a,b,c]=T,U=sub(b,a),V=sub(c,a);if(det(U,V)===0)continue;const iv=inv(det(U,V));
   const solve=(r,s,t)=>{const h=mod(r-s+norm(b)-norm(a)),j=mod(r-t+norm(c)-norm(a));return [mod((U[0]*j-V[0]*h)*iv),mod((h*V[1]-j*U[1])*iv)];};
   add(solve(0,0,0),T);
   for(const r of old)for(const s of old)for(const t of old){const X=solve(r,s,t);if(dist(X,a)===r&&dist(X,b)===s&&dist(X,c)===t)add(X,T,[r,s,t]);}
  }
  const cand=[...C.values()],initial=old.map(v=>choose(B,2).filter(([a,b])=>dist(a,b)===v).length);
  let survivors=0;
  function dfs(start,selected,newValues,baseNew){
   if(selected.length===6){
    const counts=initial.slice();for(const a of selected)for(let k=0;k<old.length;k++)counts[k]+=a.counts[k];
    for(const [a,b] of choose(selected,2)){const k=old.indexOf(dist(a.X,b.X));if(k>=0)counts[k]++;}
    if(counts.every(c=>c>=20)&&baseNew.every(v=>selected.reduce((t,a)=>t+B.filter(b=>dist(a.X,b)===v).length,0)+choose(selected,2).filter(([a,b])=>dist(a.X,b.X)===v).length>=20))survivors++;return;
   }
   for(let j=start;j<cand.length;j++){
    const a=cand[j],N=new Set([...newValues,...a.N,...selected.map(b=>dist(a.X,b.X)).filter(v=>!O.has(v))]);
    const bn=new Set([...baseNew,...a.N]);if(N.size<=budget&&bn.size<=basebudget)dfs(j,[...selected,a],[...N],[...bn]); // repetitions deliberately allowed
   }
  }
  dfs(0,[],[],[]);return {candidates:cand.length,survivors,k,anchorCount:A.length,points:cand.map(a=>a.X),old};
 }
 return {mod,pow,root,core,dist};
}
const H=[];for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(a*a+a*b+b*b))H.push([a,b]);
const E1=[...H,[-2,0],[-2,2],[0,-2]],E2=[...H,[-2,0],[0,2],[2,-2]],F=[...H.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)),[2,0],[0,2],[-2,2],[2,1]];
const L=field(1009),w=L.root(3),q=L.mod(-w*w),z=L.mod(-w);
const cv=([a,b])=>[L.mod(a+q*b),L.mod(a+z*b)];
// Lattice H fallback: a real nonzero integer determinant cannot vanish modulo1009.
for(const [a,b,c]of choose(H,3)){const d=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);assert(Math.abs(d)<1009,'H triangle determinant bound');}
const known=JSON.parse(require('fs').readFileSync(__dirname+'/known321.json','utf8'));
const rows=known.map(r=>L.core(r.points.map(cv)));assert(rows.length===321&&rows.every(r=>r.survivors===0),'catalogue lattice closure');
const brief=r=>({k:r.k,candidates:r.candidates,anchorCount:r.anchorCount,survivors:r.survivors});
const six=[{name:'H',...brief(L.core(H.map(cv)))}],polys=[];
for(const [n,p,omit,center] of [[13,1093,[],false],[12,1009,[],true],[14,1009,[0],false],...Array.from({length:7},(_,i)=>[15,1021,[0,i+1],false]),[13,1093,[0],true]]){
 const R=field(p),r=R.root(n),full=Array.from({length:n},(_,i)=>[R.pow(r,i),R.pow(r,(n-i)%n)]),B=full.filter((_,i)=>!omit.includes(i));if(center)B.push([0,0]);
 const v=R.core(B);
 if(omit.length===0){assert(v.survivors===0,'six-distance core');six.push({name:'R'+n+(center?'+center':''),...brief(v)});}
 else{
  let cap=null;
  if(n===14||n===15){
   const expected=[[0,0],...omit.map(i=>full[i])].map(a=>a.join(',')).sort();
   assert(JSON.stringify(v.points.map(a=>a.join(',')).sort())===JSON.stringify(expected),'only center/missing polygon vertices');
   const fullOld=[...new Set(choose(full,2).map(([a,b])=>R.dist(a,b)))].sort((a,b)=>a-b);
   assert(!v.old.includes(1)&&JSON.stringify(v.old)===JSON.stringify(fullOld),'polygon unique lift old palette');cap=expected.length;
  }else assert(v.survivors===0,'R13-center minus vertex');
  polys.push({n,omit,center,...brief(v),actualExtensionCap:cap});
 }
}
assert(six.every(r=>r.survivors===0),'six-distance core');
console.log(JSON.stringify({latticeRows:rows.length,maxCandidates:Math.max(...rows.map(r=>r.candidates)),latticeSurvivors:0,countsSha256:crypto.createHash('sha256').update(JSON.stringify(rows.map(r=>r.candidates))).digest('hex'),six,polys},null,2));
