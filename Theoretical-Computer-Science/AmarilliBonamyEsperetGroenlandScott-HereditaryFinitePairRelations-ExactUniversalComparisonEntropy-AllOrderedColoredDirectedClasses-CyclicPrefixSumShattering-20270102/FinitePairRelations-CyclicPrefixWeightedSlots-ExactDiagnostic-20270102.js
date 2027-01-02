// Exact finite checks: prefix transforms in Z/s for rational-cosine moduli,
 // Dirichlet gap Jensen, and repeated-target Hall slot matching.
function assert(ok,msg){if(!ok)throw Error(msg)}
const cos2={2:[2,-2],3:[2,-1,-1],4:[2,0,-2,0],6:[2,1,-1,-2,-1,1]};
let phaseChecks=0, supportChecks=0;
for(const s of [2,3,4,6])for(let g=1;g<=7;g++){
 const A=Array(g).fill(0),N=s**g,h=g+1;
 for(let z=0;z<N;z++){
  let x=z,p=0,c=Array(s).fill(0),m=0;c[0]++;
  for(let i=0;i<g;i++){A[i]=x%s;x=Math.floor(x/s);m+=(A[i]!==0);p=(p+A[i])%s;c[p]++}
  let W=0; // W=2*|sum of prefix phases|^2, exact integer
  for(let i=0;i<s;i++)for(let j=0;j<s;j++)W+=c[i]*c[j]*cos2[s][(i-j+s)%s];
  assert(W>=0&&W<=2*h*h,"phase square bound");
  // Equal-gap transform squared is W/(2*h*h).
  // Dirichlet-gap averaged transform squared is (W+2*h)/(2*h*(h+1)).
  assert(W*h*(h+1)<=(W+2*h)*h*h,"Dirichlet Jensen");
  if(m===0)assert(W===2*h*h,"zero character");else supportChecks++;
  phaseChecks++;
 }
}
function mulset(A,B,s,g){const C=new Set(),powers=Array.from({length:g},(_,i)=>s**i);for(const x of A)for(const y of B){
 let t=0;for(const p of powers)t+=((Math.floor(x/p)%s+Math.floor(y/p)%s)%s)*p;C.add(t);
}return C}
function chain(pi,s){let r=0;return [0,...pi.map(x=>(r+=s**x))]}
let translationChecks=0;
for(let s=2;s<=7;s++)for(let g=1;g<=5;g++){
 // Every vector is sum of <=s-1 layer indicators, and each is a prefix of a chosen permutation.
 for(let x=0;x<s**g;x++){let z=x,dig=[];for(let i=0;i<g;i++){dig.push(z%s);z=Math.floor(z/s)}
 let t=0;for(let a=1;a<s;a++){let on=[],off=[];for(let j=0;j<g;j++)(dig[j]>=a?on:off).push(j);
 let ch=chain([...on,...off],s);t+=ch[on.length]}
 assert(t===x,"translation layer indicators");translationChecks++;
 }
}
// Randomized deterministic-seed slot construction, arbitrary heterogeneous demands.
let seed=123456789;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/2**32}
const m=64,R=420,marks=Array.from({length:m},()=>Array.from({length:R},()=>rnd()<0.24));
let arcCount=0,unitCount=0,ownerSlots=Array.from({length:m},()=>Array(R).fill(-1));
for(let u=0;u<m;u++){
 const copies=[];for(let v=0;v<m;v++)if(u!==v&&((u*7+v*13)%9)<3){const d=1+((u+v*3)%5);arcCount++;unitCount+=d;for(let z=0;z<d;z++)copies.push(v)}
 const assigned=Array(R).fill(-1);
 function augment(i,seen){let v=copies[i];for(let r=0;r<R;r++)if(!marks[u][r]&&marks[v][r]&&!seen[r]){
 seen[r]=true;if(assigned[r]<0||augment(assigned[r],seen)){assigned[r]=i;return true}
 }return false}
 for(let i=0;i<copies.length;i++)assert(augment(i,Array(R).fill(false)),"repeated demand failed");
 let got=Array(copies.length).fill(0);
 for(let r=0;r<R;r++)if(assigned[r]>=0){let i=assigned[r],v=copies[i];assert(!marks[u][r]&&marks[v][r],"slot roles");ownerSlots[u][r]=v;got[i]++;}
 assert(got.every(x=>x===1),"copy capacity");
}
for(let r=0;r<R;r++)for(let u=0;u<m;u++)if(ownerSlots[u][r]>=0)assert(ownerSlots[ownerSlots[u][r]][r]<0,"center leaf role collision");
console.log("PASS",{phaseChecks,supportChecks,translationChecks,m,R,arcCount,unitCount});