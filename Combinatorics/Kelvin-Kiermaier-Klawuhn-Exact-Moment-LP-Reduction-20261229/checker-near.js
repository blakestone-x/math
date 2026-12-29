// Independent primal-support enumeration and comparison to dual roots.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]},add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),cmp=(a,b)=>a[0]*b[1]-b[0]*a[1],zero=R(0),one=R(1);
function choices(n,k){let out=[];function rec(a,j){if(a.length===k){out.push(a);return}for(let i=j;i<=n-k+a.length;i++)rec([...a,i],i+1)}rec([],0);return out}
function nu(s,r,q){if(r>s)return 0n;let a=1n,b=1n;for(let j=0;j<r;j++){a*=q===1n?BigInt(s-j):q**BigInt(s)-q**BigInt(j);b*=q===1n?BigInt(r-j):q**BigInt(r)-q**BigInt(j)}if(a%b)throw Error("nu");return a/b}
let seed=71675;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>12)%n}
let stats={fixtures:0,primalSupports:0,feasible:0,dualRoots:0,upper:0,uniqueness:0,largeT:0};
for(let q of [1n,2n,3n,5n,7n])for(let rep=0;rep<80;rep++){let m=2+rnd(8),S=Array.from({length:m},(_,i)=>i).filter(()=>rnd(4)>0);S.push(m);let n=S.length,X=S.map(s=>q===1n?BigInt(s):q**BigInt(s)),raw=S.map(()=>1+rnd(15)),sum=raw.reduce((a,b)=>a+b,0),pi=raw.map(a=>R(a,sum));
let E=f=>X.reduce((u,x,i)=>add(u,mul(pi[i],f(x))),zero);
for(let t=0;t<=m;t++){stats.fixtures++;if(t>=n){stats.largeT++;continue}
let best=null,sol=null,wins=[];
for(let B of choices(n,t+1)){stats.primalSupports++;let w=B.map(i=>E(x=>B.filter(j=>j!==i).reduce((a,j)=>mul(a,R(x-X[j],X[i]-X[j])),one)));if(w.some(x=>x[0]<0n))continue;stats.feasible++;let z=Array(n).fill(zero);B.forEach((i,j)=>z[i]=w[j]);let obj=z[n-1];if(!best||cmp(obj,best)>0n){best=obj;sol=z;wins=[z]}else if(cmp(obj,best)===0n)wins.push(z)}
if(!best||best[0]<=0n)throw Error("primal");
for(let z of wins){for(let i=0;i<n;i++){if(cmp(z[i],sol[i]))throw Error("unique");stats.uniqueness++}}
let dual=null;for(let B of choices(n-1,t)){let f=x=>B.reduce((a,j)=>mul(a,R(x-X[j],X[n-1]-X[j])),one);if(X.some(x=>f(x)[0]<0n))continue;stats.dualRoots++;let d=E(f);if(!dual||cmp(d,dual)<0n)dual=d}
if(!dual||cmp(dual,best))throw Error("duality");
for(let r=t+1;r<=m;r++){let d=S.reduce((a,s,i)=>add(a,mul(sol[i],R(nu(s,r,q)))),zero),e=S.reduce((a,s,i)=>add(a,mul(pi[i],R(nu(s,r,q)))),zero);if(cmp(d,e)<0n)throw Error("upper");stats.upper++}
}}
console.log(stats);
