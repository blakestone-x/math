// Exact BigInt checks for the ordered-partition strong-orientation formula.
function* unordered(n){if(!n){yield [];return}let a=[0];function* g(i,m){if(i===n){yield a.slice();return}for(let v=0;v<=m+1;v++){a[i]=v;yield* g(i+1,Math.max(m,v))}}yield* g(1,0)}
function fact(n){let z=1n;for(let i=2;i<=n;i++)z*=BigInt(i);return z}
function C(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n+1-i)/BigInt(i);return z}
function complete(n){let E=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)E.push([u,v]);return E}
function numstrong(n,ears){let E=complete(n);ears.forEach((L,i)=>L.forEach(v=>E.push([v,n+i])));let N=n+ears.length;let z=0n;
 for(let h=0;h<2**E.length;h++){let A=Array(N).fill(0),B=A.slice();for(let i=0;i<E.length;i++){let[u,v]=E[i];if(h>>i&1)[u,v]=[v,u];A[u]|=1<<v;B[v]|=1<<u}function reach(A){let seen=1,Q=[0];for(let v of Q){let r=A[v]&~seen;for(;r;r&=r-1){let w=31-Math.clz32(r&-r);Q.push(w);seen|=1<<w}}return seen===(1<<N)-1}if(reach(A)&&reach(B))z++}return z}
function partval(n,ears){let z=0n;for(let b of unordered(n)){let k=Math.max(...b)+1,M=0;for(let[u,v]of complete(n))if(b[u]===b[v])M++;let w=2n**BigInt(M);for(let L of ears){let d=new Set(L.map(v=>b[v])).size;w*=BigInt(L.length===2?(d===1?2:1):(d===1?6:d===2?3:2))}
 // h2,h3 depend only on number of different blocks, so all k! orderings coincide.
 z+=(k%2?1n:-1n)*fact(k)*w}return z}
function easy(r){let n=r.length,F=[1n],H=[];for(let j=1;j<=n;j++){let z=0n;for(let s=1;s<=j;s++)z-=C(j,s)*2n**BigInt(s*(s-1)/2)*F[j-s];F.push(z)}for(let j=0;j<=n;j++){let z=0n;for(let l=0;l<=j;l++)z+=C(j,l)*F[l]*F[j-l];H.push(z)}let E=[1n,...Array(n).fill(0n)];for(let x of r)for(let j=n;j>=1;j--)E[j]+=2n**BigInt(x)*E[j-1];return E.reduce((z,e,s)=>z+e*2n**BigInt(s*(s+1)/2)*H[n-s],0n)}
function chi(n,E,x){let z=0n; // Whitney expansion over all edge subsets, independent of ordered partitions
 for(let h=0;h<2**E.length;h++){let p=Array.from({length:n},(_,i)=>i),s=0,c=n;function f(i){while(p[i]!==i)i=p[i];return i}for(let i=0;i<E.length;i++)if(h>>i&1){s++;let[u,v]=E[i].map(f);if(u!==v){p[u]=v;c--}}z+=(s&1?-1n:1n)*x**BigInt(c)}return z}
let count=0,eq=0,lo=0,hi=0,seed=183791;function random(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let n=1;n<=4;n++){let E=complete(n),T=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)T.push([a,b,c]);let L=[...E,...T];for(let trial=0;trial<200;trial++){let ears=[];if(L.length)for(let k=0,k0=random(4);k<k0;k++)ears.push(L[random(L.length)]);let a=numstrong(n,ears),b=partval(n,ears);if(a!==b)throw Error("direct "+JSON.stringify({n,ears,a:String(a),b:String(b)}));count++}}
for(let n=0;n<=6;n++){for(let h=0;h<3**n;h++){let r=[],a=h;for(let j=0;j<n;j++){r.push(a%3);a=Math.floor(a/3)}let ears=[];for(let j=0;j<n;j++)for(let k=0;k<r[j];k++)ears.push([0,j+1]);if(easy(r)!==partval(n+1,ears))throw Error("easy");eq++}}
for(let n=1;n<=5;n++){let all=complete(n);for(let h=0;h<2**all.length;h++){let E=all.filter((_,i)=>h>>i&1);let p1=0n,p2=0n;for(let p of unordered(n)){if(E.some(([u,v])=>p[u]===p[v]))continue;let k=Math.max(...p)+1;p1+=(k%2?1n:-1n)*fact(k);p2+=(k%2?-1n:1n)*fact(k+1)}if(p1!==-chi(n,E,-1n)||p2!==chi(n,E,-2n))throw Error("projection");lo++;hi++}}
console.log({directMixedEar:count,easyUniversalDegreeTwo:eq,degreeTwoChromaticProjection:lo,universalDegreeThreeChromaticProjection:hi,allExact:true});
