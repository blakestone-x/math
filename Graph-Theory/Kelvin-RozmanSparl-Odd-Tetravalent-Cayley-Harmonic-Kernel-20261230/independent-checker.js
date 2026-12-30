const N=15, phi=[1,-1,0,1,-1,1,0,-1,1];
const mon=k=>{let a=Array(N).fill(0);a[(k%N+N)%N]=1;return a};
const add=(...xs)=>Array.from({length:N},(_,i)=>xs.reduce((a,x)=>a+x[i],0));
const neg=x=>x.map(v=>-v);
function mul(a,b){let c=Array(N).fill(0);for(let i=0;i<N;i++)for(let j=0;j<N;j++)c[(i+j)%N]+=a[i]*b[j];return c}
function reduce(a){a=a.slice();for(let i=N-1;i>=8;i--){let c=a[i];for(let j=0;j<=8;j++)a[i-8+j]-=c*phi[j]}return a.slice(0,8)}
const d=Array.from({length:N},(_,i)=>add(mon(i),mon(-i)));
const zero=a=>reduce(a).every(v=>v===0);let roots=[],checks=0,minorChecks=0;
for(let u=0;u<N;u++)for(let v=0;v<N;v++)for(let w=0;w<N;w++){
 const actual=zero(add(mul(mul(d[u],d[v]),d[w]),neg(d[u]),neg(d[v]),neg(d[w]),mon(3*(u+v+w)),mon(-3*(u+v+w))));
 const a=[u,v,w],expected=[3,6,9,12].some(r=>a.filter(x=>x===r).length===2&&a.filter(x=>x===5||x===10).length===1);
 if(actual!==expected)throw Error(a); checks++;
 if(actual){roots.push(a);let r=[3,6,9,12].find(r=>a.filter(x=>x===r).length===2);if(zero(add(mul(d[r],d[r]),neg(mon(0)))))throw Error('minor');minorChecks++}
}
// character separation directly all elements
let separated=0;for(let u=0;u<N;u++)for(let v=0;v<N;v++)for(let w=0;w<N;w++){
 if(!u&&!v&&!w)continue;
 if(!roots.some(([a,b,c])=>(a*u+b*v+c*w)%N!==0))throw Error('unseparated');
 separated++;
}
console.log({checks,roots:roots.length,minorChecks,nonzeroFrequencySeparation:separated});