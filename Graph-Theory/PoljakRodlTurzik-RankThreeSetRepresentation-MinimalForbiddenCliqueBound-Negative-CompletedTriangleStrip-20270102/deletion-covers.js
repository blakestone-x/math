// Node.js standalone diagnostic of the uniform all-vertex deletion algorithm.
let cnt=0;
for(let r=2;r<=30;r++){
 const M=i=>i,T=i=>r+1+i,B=i=>2*(r+1)+i,l=3*(r+1),R=l+1,n=R+1,key=(a,b)=>a<b?a+','+b:b+','+a;
 const E=new Set(),add=(a,b)=>E.add(key(a,b));
 for(let i=0;i<=r;i++){add(M(i),T(i));add(M(i),B(i));for(let j=i+1;j<=r;j++)add(T(i),T(j))}
 for(let i=0;i<r;i++){add(M(i),M(i+1));add(B(i),B(i+1));add(M(i),T(i+1));add(M(i+1),B(i))}
 add(l,M(0));add(R,M(r));
 for(let d=0;d<n;d++){
  const c=d===l?0:d===R?r:d%(r+1),live=v=>v!==d,H=new Set(),L=Array(n).fill(0),
  put=S=>{if(S.length<2)return;for(let a of S){if(!live(a))throw Error('deleted');L[a]++}for(let a=0;a<S.length;a++)for(let b=a+1;b<S.length;b++){const k=key(S[a],S[b]);if(!E.has(k))throw Error('not clique');H.add(k)}};
  put(Array.from({length:r+1},(_,i)=>T(i)).filter(live));
  if(live(l)&&live(M(0)))put([l,M(0)]);
  if(live(R)&&live(M(r)))put([R,M(r)]);
  for(let i=0;i<r;i++)if(live(M(i))&&live(M(i+1))){
   const z=i<c?B(i):T(i+1);if(!live(z))throw Error('bad center triangle');put([M(i),M(i+1),z]);
  }
  for(let i=0;i<=r;i++)if(live(M(i)))for(let W of [T,B]){
   let S=[];for(let j=0;j<=r;j++)if(live(W(j))&&E.has(key(M(i),W(j)))&&!H.has(key(M(i),W(j))))S.push(W(j));put([M(i),...S]);
  }
  for(let i=1;i<=r;i++)if(live(B(i-1))&&live(B(i))&&!H.has(key(B(i-1),B(i))))put([B(i-1),B(i)]);
  for(let k of E){const [a,b]=k.split(',').map(Number);if(live(a)&&live(b)&&!H.has(k))throw Error('uncovered '+k)}
  if(Math.max(...L)>3)throw Error('overload r'+r+' d'+d+' '+L);cnt++;
 }
}
console.log('PASS',cnt,'all-deletion covers');
