// Exact finite-field necessary-condition checker. No diameter-inactive sites are assumed.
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
  assert(old.length===7&&!O.has(0),'old palette must be injective and nonzero');
  const A=choose(B,7).find(a=>choose(a,3).every(([x,y,z])=>det(sub(y,x),sub(z,x))!==0));
  assert(A,'seven anchors, every triple nonsingular');
  const existing=new Set(B.map(a=>a.join(','))),C=new Map();
  function add(X,T,r=null){
   const key=X.join(',');
   if(existing.has(key)){
    assert(r?T.every((a,i)=>dist(X,a)===r[i]):T.every(a=>dist(X,a)===dist(X,T[0])),'existing-site lift');return;
   }
   if(C.has(key))return;
   const ds=B.map(a=>dist(X,a)),N=[...new Set(ds.filter(v=>!O.has(v)))];
   if(N.length<=2)C.set(key,{X,N,counts:old.map(v=>ds.filter(w=>w===v).length)});
  }
  for(const T of choose(A,3)){
   const [a,b,c]=T,U=sub(b,a),V=sub(c,a),iv=inv(det(U,V));
   const solve=(r,s,t)=>{const h=mod(r-s+norm(b)-norm(a)),j=mod(r-t+norm(c)-norm(a));return [mod((U[0]*j-V[0]*h)*iv),mod((h*V[1]-j*U[1])*iv)];};
   add(solve(0,0,0),T);
   for(const r of old)for(const s of old)for(const t of old){const X=solve(r,s,t);if(dist(X,a)===r&&dist(X,b)===s&&dist(X,c)===t)add(X,T,[r,s,t]);}
  }
  const cand=[...C.values()],initial=old.map(v=>choose(B,2).filter(([a,b])=>dist(a,b)===v).length);
  let survivors=0;
  function dfs(start,selected,newValues){
   if(selected.length===5){
    const counts=initial.slice();for(const a of selected)for(let k=0;k<7;k++)counts[k]+=a.counts[k];
    for(const [a,b] of choose(selected,2)){const k=old.indexOf(dist(a.X,b.X));if(k>=0)counts[k]++;}
    if(counts.every(c=>c>=20))survivors++;return;
   }
   for(let j=start;j<cand.length;j++){
    const a=cand[j],N=new Set([...newValues,...a.N,...selected.map(b=>dist(a.X,b.X)).filter(v=>!O.has(v))]);
    if(N.size<=2)dfs(j,[...selected,a],[...N]); // repetitions deliberately allowed
   }
  }
  dfs(0,[],[]);assert(survivors===0,'surviving necessary-condition multiset');return cand.length;
 }
 return {mod,pow,root,core};
}
const H=[];for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(a*a+a*b+b*b))H.push([a,b]);
const E1=[...H,[-2,0],[-2,2],[0,-2]],E2=[...H,[-2,0],[0,2],[2,-2]],F=[...H.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)),[2,0],[0,2],[-2,2],[2,1]];
const L=field(1009),w=L.root(3),q=L.mod(-w*w),z=L.mod(-w),counts=[];
for(const P of [E1,E2,F])for(const B of choose(P,14))counts.push(L.core(B.map(([a,b])=>[L.mod(a+q*b),L.mod(a+z*b)])));
assert(counts.length===255,'complete lattice coverage');
const R=field(1093),r=R.root(13),polygon=Array.from({length:13},(_,i)=>[R.pow(r,i),R.pow(r,(13-i)%13)]);polygon.push([0,0]);
const polygonCandidates=R.core(polygon);
console.log(JSON.stringify({latticeRows:255,maxCandidates:Math.max(...counts),latticeSurvivors:0,polygonCases:1,polygonCandidates,polygonSurvivors:0,candidateCountsSha256:crypto.createHash('sha256').update(JSON.stringify(counts)).digest('hex')},null,2));
