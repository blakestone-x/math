/* Exact check of the spectral factor identity (7) for rational weights.
   Run: node AudenaertKittanehCartesianFactorExactCheck.js */
let tests=0;
function cmul(a,b){return [a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]]}
function cadd(a,b){return[a[0]+b[0],a[1]+b[1]]}
function det(M){let n=M.length;if(!n)return[1n,0n];let v=[0n,0n];for(let j=0;j<n;j++){let a=cmul(M[0][j],det(M.slice(1).map(r=>r.filter((_,k)=>k!==j))));if(j%2)a=[-a[0],-a[1]];v=cadd(v,a)}return v}
let seed=12345;function rand(m){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%m}
function prod(A){return A.reduce((x,y)=>x*y,1n)}
for(let it=0;it<240;it++){
  let n=1+rand(5),a=Array.from({length:n},()=>BigInt(rand(9)-4)),beta=BigInt(rand(9)-4),b=BigInt(rand(9)-4);if(b===0n)b=1n;
  let k=Array.from({length:n},()=>BigInt(1+rand(5))),W=k.reduce((x,y)=>x+y,0n);
  for(let x0=-7;x0<=7;x0++){
    let x=BigInt(x0);
    let P=z=>prod(a.map(v=>z-v)),Q=z=>a.reduce((s,_,i)=>s+k[i]*prod(a.filter((_,j)=>j!==i).map(v=>z-v)),0n),T=z=>W*beta*P(z)+b*z*Q(z);
    // Similarity by diag(sqrt(w)), then multiply by W.
    let M=a.map((ai,i)=>a.map((aj,j)=>[(i===j?W*(x*x-ai*ai):0n)-(2n*beta*b+b*b)*k[j],-b*(ai-aj)*k[j]]));
    let [dd,im]=det(M),sg=n%2?-1n:1n;
    let lhs=(x*x+beta*beta)*P(x)*P(-x)*W**BigInt(n)-sg*x*x*dd;
    if(im!==0n||lhs*W*W!==T(x)*T(-x)*W**BigInt(n))throw Error("failed "+[it,n,x]);tests++;
  }
}
console.log("PASS",tests);
