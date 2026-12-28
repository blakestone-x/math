'use strict';
let cases=0, tri=0, targetChecks=0,otherChecks=0;
function check(ok,msg){if(!ok)throw Error(msg);}
function comb(n,k,fn,a=[],start=0){if(!k){fn(a);return;}for(let i=start;i<=n-k;i++)comb(n,k-1,fn,[...a,i],i+1);}
for(let N=1;N<=4;N++)for(let p=3;p<=5;p++){
 const s=0,t=1, U=Array.from({length:N},(_,j)=>2+j),A=Array.from({length:p},(_,j)=>2+N+j),B=Array.from({length:p},(_,j)=>2+N+p+j),P=Array.from({length:p-3},(_,j)=>2+N+2*p+j),n=N+3*p-1;
 for(let mask=1;mask<1<<N;mask++){
 const E=new Set(U.filter((_,j)=>mask>>j&1));
 const d=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:10));
 for(const w of [...A,...B,...P,...U]){
  const [a,b]=A.includes(w)?[10,19]:B.includes(w)?[19,10]:P.includes(w)?[13,13]:E.has(w)?[14,14]:[16,16];
  d[s][w]=d[w][s]=a;d[t][w]=d[w][t]=b;
 }
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let w=0;w<n;w++)if(i!==j&&i!==w&&j!==w){check(d[i][j]<d[i][w]+d[w][j],'triangle');tri++;}
 function good(i,j,L){const set=new Set(L);const sums=d[i].map((v,w)=>v+d[w][j]);for(let w=0;w<n;w++)if(!set.has(w)&&L.filter(v=>sums[v]<=sums[w]).length<p)return false;return true;}
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(!((i===s&&j===t)||(i===t&&j===s))){
  const helpers=(i===t||j===t)?B:A, L=[...new Set([i,j,...helpers])].slice(0,p);
  check(good(i,j,L),'other-pair list'); otherChecks++;
 }
 // exhaustive all cardinalities p,p+1,p+2 (bounds manageable)
 for(let q=p;q<=Math.min(n,p+2);q++)comb(n,q,L=>{
  const ok=L.includes(s)&&L.includes(t)&&P.every(v=>L.includes(v))&&L.some(v=>E.has(v));
  check(good(s,t,L)===ok&&good(t,s,L)===ok,'target iff');targetChecks+=2;
 });
 cases++;
 }}
console.log(JSON.stringify({cases,tri,targetChecks,otherChecks}));