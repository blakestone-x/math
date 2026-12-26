// Exact integer arithmetic modulo p. Node.js; no dependencies.
"use strict";
const p=10007,n=4,mod=x=>((x%p)+p)%p;
function pow(x,e){let y=1;for(;e;e>>=1,x=x*x%p)if(e&1)y=y*x%p;return y;}
function run(d){
 let s=24681357;
 const next=()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s%101-50;};
 let M=[];function part(a,left){if(a.length===n-1){M.push([...a,left]);return;}for(let j=0;j<=left;j++)part([...a,j],left-j);}
 for(let i=0;i<=d;i++)part([],i);
 const N=M.length,k=Math.floor(N/15),K=Math.ceil(N/15),index=new Map(M.map((a,i)=>[a.join(),i]));
 let piv=Array(N).fill(null),rank=0,stats=[];
 for(let j=0;j<K;j++){
  let u=Array.from({length:n},next),S=Array.from({length:n},()=>Array(n).fill(0));
  for(let a=0;a<n;a++){S[a][a]=200+Math.abs(next());for(let b=0;b<a;b++)S[a][b]=S[b][a]=next();}
  const m=[];const get=a=>a.some(x=>x<0)?0:m[index.get(a.join())];
  for(const a of M){let i=a.findIndex(x=>x>0);if(i<0){m.push(1);continue;}let b=a.slice();b[i]--;let z=u[i]*get(b);for(let l=0;l<n;l++)if(b[l]){let c=b.slice();c[l]--;z+=b[l]*S[i][l]*get(c);}m.push(mod(z));}
  const vec=Array.from({length:15},()=>[]);
  for(let t=0;t<N;t++){const a=M[t];vec[0].push(m[t]);let v=5;
   for(let i=0;i<n;i++){let b=a.slice();b[i]--;vec[i+1].push(mod(a[i]*get(b)));for(let l=0;l<=i;l++){let c=b.slice();c[l]--;vec[v++].push(mod(a[i]*(a[l]-(l===i))*get(c)/(l===i?2:1)));}}}
  for(const r of vec)for(let c=0;c<N;c++){let x=r[c];if(!x)continue;if(!piv[c]){let z=pow(x,p-2);for(let t=c;t<N;t++)r[t]=r[t]*z%p;piv[c]=r;rank++;break;}let q=piv[c];for(let t=c;t<N;t++)r[t]=(r[t]+p*p-x*q[t])%p;}
  if(d===3||j+1>=k)stats.push([j+1,rank]);
 }
 return [d,N,stats];
}
const expected=[[2,15,[[1,15]]],[3,35,[[1,15],[2,28],[3,35]]],[4,70,[[4,60],[5,70]]],[5,126,[[8,120],[9,126]]],[6,210,[[14,210]]],[7,330,[[22,330]]]];
const results=Array.from({length:6},(_,i)=>run(i+2));
if(JSON.stringify(results)!==JSON.stringify(expected))throw Error("rank mismatch "+JSON.stringify(results));
console.log(JSON.stringify(results));
