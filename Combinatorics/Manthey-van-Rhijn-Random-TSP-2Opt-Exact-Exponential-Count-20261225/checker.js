// Exact finite regression for the 2-opt cyclic chord decomposition and weighted block-selection bound.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const key=(i,j)=>i<j?i+','+j:j+','+i;
let count=0, blockChecks=0, quadChecks=0;
for(let n=5;n<=100;n++){
 let chords=new Map(), pairs=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(j!==i+1&&!(i===0&&j===n-1)){
  let e=key(i,j);chords.set(e,key((i+1)%n,(j+1)%n));pairs.push([i,j]);
 }
 if(chords.size!==n*(n-3)/2)throw Error('chord count');
 let seen=new Set(), orbits=[];
 for(let e of chords.keys())if(!seen.has(e)){
  let cur=e, o=[];
  do{if(seen.has(cur)||!chords.has(cur))throw Error('not a cycle');seen.add(cur);o.push(cur);cur=chords.get(cur);}while(cur!==e);
  if(o.length!==n&&!(n%2===0&&o.length===n/2))throw Error('orbit length');
  orbits.push(o);count++;
 }
 for(let k=1;k<=8;k++){
  let X=Array.from({length:n},(_,i)=>BigInt((i*i*31+i*k*19+n*13+k)%101));
  let sq=X.reduce((s,x)=>s+x*x,0n),sum=X.reduce((s,x)=>s+x,0n),adj=X.reduce((s,x,i)=>s+(x+X[(i+1)%n])**2n,0n);
  let P=pairs.reduce((s,[i,j])=>s+(X[i]+X[j])**2n,0n);
  if(P!==BigInt(n-2)*sq+sum**2n-adj||P<BigInt(n-6)*sq+sum**2n)throw Error('quadratic identity');
  quadChecks++;
  for(let L=2;L<=12;L++)for(let o of orbits){
   let m=o.length,w=o.map(e=>{let [i,j]=e.split(',').map(Number);return (X[i]+X[j])**2n}),total=w.reduce((a,b)=>a+b,0n);
   let kept=[];
   for(let r=0;r<m;r++){
    let z=0n;
    for(let i=0;i<m;i++)if(i!==m-1&&(i%L)!==L-1)z+=w[(i+r)%m];
    kept.push(z);
   }
   let blocks=Math.ceil(m/L),N=m-blocks;
   if(kept.reduce((a,b)=>a+b,0n)!==BigInt(N)*total)throw Error('rotation average');
   let max=kept.reduce((a,b)=>a>b?a:b,0n);
   if(max*BigInt(m)<BigInt(N)*total)throw Error('rotation max');
   blockChecks++;
  }
 }
}
console.log('PASS',count,'chord orbits',quadChecks,'quadratic forms',blockChecks,'exact weighted rotation averages');
// Numeric constant for display only; the inequalities and theorem are analytical.
function Z(a){let N=10000,h=10/N,z=0;for(let i=0;i<=N;i++){let y=i*h;z+=(i===0||i===N?1:i%2?4:2)*Math.exp(-y*y/2-a*y)}return z*h/3}
let lo=0,hi=1;for(let i=0;i<50;i++){let m=(lo+hi)/2;if(2*m*Z(m)<1)lo=m;else hi=m}
let a=(lo+hi)/2;
console.log('display only lambda',a,'base',Math.exp((a*a-1)/2)*Z(a));
