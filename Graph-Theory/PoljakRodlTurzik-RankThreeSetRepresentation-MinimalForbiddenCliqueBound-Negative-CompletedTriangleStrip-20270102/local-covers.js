// Exact combinatorial diagnostics, Node.js standalone.
// Vertices M_i=i, T_i=r+1+i, B_i=2(r+1)+i, end leaves 3(r+1),3(r+1)+1.
const assert=(x,msg)=>{if(!x) throw Error(msg)};
const key=(u,v)=>u<v?u+','+v:v+','+u;
let repairs=0, forced=0;
for(let r=2;r<=60;r++){
 const M=i=>i,T=i=>r+1+i,B=i=>2*(r+1)+i, l=3*(r+1), R=l+1,n=R+1;
 const E=new Set(), add=(u,v)=>E.add(key(u,v));
 for(let i=0;i<=r;i++){add(M(i),T(i));add(M(i),B(i));for(let j=i+1;j<=r;j++)add(T(i),T(j));}
 for(let i=0;i<r;i++){add(M(i),M(i+1));add(B(i),B(i+1));add(M(i),T(i+1));add(M(i+1),B(i));}
 add(l,M(0));add(R,M(r));
 // Exact enumerate all matchings covering the neighborhood, once an isolated leaf removed.
 const pairs=(V)=>{if(!V.length) return [[]];const a=V[0],ans=[];for(let j=1;j<V.length;j++)if(E.has(key(a,V[j])))for(const p of pairs(V.slice(1,j).concat(V.slice(j+1))))ans.push([key(a,V[j]),...p].sort());return ans};
 for(let i=0;i<=r;i++){
  const N=Array.from({length:n},(_,j)=>j).filter(j=>j!==l&&j!==R&&E.has(key(M(i),j)));
  // Every clique in neighborhood has size at most two.
  for(const a of N)for(const b of N)for(const c of N)if(a<b&&b<c)assert(!(E.has(key(a,b))&&E.has(key(b,c))&&E.has(key(a,c))),'triangle in local neighborhood');
  const got=pairs(N).map(x=>x.join(';')).sort(), exp=[];
  if(i>0&&i<r){exp.push([key(M(i-1),T(i)),key(M(i+1),T(i+1)),key(B(i-1),B(i))].sort().join(';'));exp.push([key(M(i-1),B(i-1)),key(M(i+1),B(i)),key(T(i),T(i+1))].sort().join(';'))}
  else if(i===0)exp.push([key(T(0),T(1)),key(M(1),B(0))].sort().join(';'));
  else exp.push([key(M(r-1),T(r)),key(B(r-1),B(r))].sort().join(';'));
  assert(JSON.stringify(got)===JSON.stringify(exp.sort()),'wrong exact matching');forced++;
 }
 for(let j=1;j<r;j++){
  const C=[Array.from({length:r+1},(_,i)=>T(i)).filter(v=>v!==T(j)),[l,M(0)],[R,M(r)]];
  for(let i=0;i<r;i++)C.push([M(i),M(i+1),i<j?B(i):T(i+1)]);
  for(let i=0;i<j-1;i++)C.push([M(i),T(i),T(i+1)]);
  C.push([M(j-1),T(j-1)],[M(j),B(j)]);
  for(let i=j+1;i<=r;i++)C.push([M(i),B(i-1),B(i)]);
  for(let i=1;i<=j;i++)C.push([B(i-1),B(i)]);
  const got=new Set(),load=Array(n).fill(0);
  for(const S of C){for(let a=0;a<S.length;a++){assert(S[a]!==T(j),'deleted vertex');load[S[a]]++;for(let b=a+1;b<S.length;b++){const k=key(S[a],S[b]);assert(E.has(k),'not a clique');got.add(k)}}}
  for(const k of E){const uv=k.split(',').map(Number);if(!uv.includes(T(j)))assert(got.has(k),'uncovered edge '+k)}
  assert(Math.max(...load)<=3,'overload');repairs++;
 }
}
console.log('PASS', JSON.stringify({forced,repairs}));
