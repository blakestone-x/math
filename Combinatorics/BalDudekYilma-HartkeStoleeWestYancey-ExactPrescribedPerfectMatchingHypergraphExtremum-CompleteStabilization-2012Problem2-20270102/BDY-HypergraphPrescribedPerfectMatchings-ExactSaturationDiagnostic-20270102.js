// Exact finite sanity checks for the prescribed-perfect-matching theorem.
// Node.js; no dependencies. The proof itself is noncomputational.
const assert=(b)=>{if(!b)throw Error("failed")};
const bits=x=>{let n=0;for(;x;x&=x-1)n++;return n};
const C=(n,k)=>{let a=1;for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return a};
function universes(k,m){let U=[],full=[];for(let i=0;i<m;i++)full.push(((1<<k)-1)<<(i*k));for(let x=1;x<1<<(k*m);x++)if(bits(x)===k)U.push(x);return {U,full}}
function covers(k,m,U){const N=1<<(k*m), by=Array.from({length:k*m},()=>[]);for(let i=0;i<U.length;i++)for(let b=0;b<k*m;b++)if(U[i]&(1<<b))by[b].push(i);let out=[];function dfs(mask,L){if(!mask){out.push(L);return}let b=31-Math.clz32(mask&-mask);for(let i of by[b])if((U[i]&mask)===U[i])dfs(mask^U[i],[...L,i])}dfs(N-1,[]);return out}
let types=0,counts=0;
for(let k=2;k<=4;k++)for(let m=2;m<=k;m++){const {U,full}=universes(k,m);const key=e=>full.map(b=>bits(e&b)).sort((a,b)=>a-b).join(",");const E=U.filter(e=>full.every(b=>e&b));const A=covers(k,m,E);let maps=new Map;for(let i=0;i<E.length;i++){let t=key(E[i]);if(!maps.has(t))maps.set(t,new Int32Array(E.length));}for(let L of A){let t=key(E[L[0]]);if(L.every(i=>key(E[i])===t))for(let i of L)maps.get(t)[i]++}for(let [t,L] of maps){let positive=Array.from(L).filter((x,i)=>key(E[i])===t);assert(positive.length>0&&positive.every(x=>x===positive[0]&&x>=(m>=3?2:1)));types++;counts+=positive.length}}
let patterns=0,saturations=0;
for(let [k,m] of [[2,3],[3,2],[3,3]]){let {U,full}=universes(k,m);let all=covers(k,m,U);let E=U.filter(e=>!full.includes(e));let idx=E.map(e=>U.indexOf(e));let I=new Int32Array(U.length).fill(-1);idx.forEach((e,i)=>I[e]=i);let groups=Array.from({length:1<<m},()=>[]);for(let e of U){let S=0;for(let i=0;i<m;i++)if(e&full[i])S|=1<<i;groups[S].push(e)}let baseline=m;for(let S=1;S<1<<m;S++)if(bits(S)>=2)baseline+=(bits(S)-1)*groups[S].length/bits(S);
let n=E.length<=20?1<<E.length:2500;let seed=4321;function rand(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed}
for(let j=0;j<n;j++){let keep=idx.map((_,i)=>E.length<=20?(j>>i)&1:rand()>>>31);let p=all.filter(L=>L.every(i=>I[i]<0||keep[I[i]])).length;let d=m+keep.reduce((a,b)=>a+b,0)-baseline;assert(d<=p-1);if(d===p-1){assert(p<=C(2*k,k)/2);saturations++}patterns++}}
let triples=0;for(let N=1;N<=30;N++)for(let x=0;x<=N;x++)for(let y=0;y<=N;y++)for(let z=0;z<=N;z++){assert(x*y+(N-x)*z+(N-y)*(N-z)<=N*N);triples++}
console.log("PASS", {types, counts,patterns,saturations,triples});
