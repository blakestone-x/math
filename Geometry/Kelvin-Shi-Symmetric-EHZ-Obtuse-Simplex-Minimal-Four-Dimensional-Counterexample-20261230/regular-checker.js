// Exact diagnostic for regular simplex real EHZ capacities, no dependencies.
function check(m,D,ordinary=false){
 const n=m-1, pair=Array.from({length:2*m},(_,u)=>Array.from({length:2*m},(_,v)=>((v<m?1:-1)-(u<m?1:-1))*(u%m===v%m?n:-1)));
 const ps=[];
 function orders(prefix,used,nextLabel){
  if(prefix.length===2*m){ps.push(prefix);return}
  for(let u=0;u<2*m;u++)if(!(used>>u&1)&&u%m<=nextLabel){
   let i=u%m;
   orders(prefix.concat(u),used|(1<<u),nextLabel+(i===nextLabel?1:0));
  }
 }
 orders([],0,0);
 let max=-Infinity,count=0;
 function checkX(x){
  let w=x.concat(x.map(v=>D-v));
  for(let order of ps){let z=0;for(let i=1;i<2*m;i++)for(let j=0;j<i;j++)z+=w[order[i]]*w[order[j]]*pair[order[i]][order[j]];max=Math.max(max,z);count++}
 }
 if(ordinary)for(let x=0;x<=D;x++)checkX(Array(m).fill(x));else{function vectors(x){if(x.length===m){checkX(x);return}for(let t=0;t<=D;t++)vectors(x.concat(t))}vectors([])}
 // Objective here is n D^2 times Z. For ordinary D=2.
 let pred=ordinary?n*D*D*m/2:m*(2*m-1)*D*D/3;
 if(max!==pred)throw Error(JSON.stringify({m,D,ordinary,max,pred}));
 return {m,D,ordinary,orders:ps.length,count,max,pred};
}
for(let m=2;m<=4;m++){console.log(JSON.stringify(check(m,m-1)));console.log(JSON.stringify(check(m,2,true)))}
// Half-space witness exact pairing: scale unnormalized weights by two,
// and Gram products by n=2. For each triplet use q,p formal coefficients.
function dot2(a,b){let s=0;for(let i=0;i<3;i++)for(let j=0;j<3;j++)s+=a[i]*b[j]*(i===j?2:-1);return s}
function omega2(a,b){return dot2(a.q,b.p)-dot2(b.q,a.p)}
let e=[[1,0,0],[0,1,0],[0,0,1]],zero=[0,0,0];
const plus=[{q:e[0],p:e[0],w:2},{q:[-1,0,0],p:zero,w:2}];
const minus=[{q:e[1],p:e[1],w:1},{q:e[0],p:zero,w:1},{q:e[2],p:[0,0,-1],w:1}];
function cut(a){let balance=Array(3).fill(0);for(let v of a)for(let i=0;i<3;i++)balance[i]+=v.w*v.q[i];if(balance.some(x=>x!==balance[0]))throw Error('unbalanced');let v=0;for(let i=1;i<a.length;i++)for(let j=0;j<i;j++)v+=a[i].w*a[j].w*omega2(a[j],a[i]);return Math.abs(v)}
if(cut(plus)!==8||cut(minus)!==4)throw Error('cut');
console.log(JSON.stringify({plusScaled:8,minusScaled:4,scale:8}));