// Supplementary finite-grid diagnostic only; the theorem is analytic.
const specs=[{w:[1,1,1],a:0},{w:[1,2,3],a:1},{w:[1,2,2,3],a:-1},{w:[0,1,3,4],a:2},{w:[2,3,5,7,11],a:3},{w:[1,1,2,2,3,3],a:-2}];
const outputs=[];
for(const {w,a} of specs){
 const W=w.reduce((p,q)=>p+q,0),L=Math.max(...w),N=w.length,den=12;
 const signs=Array.from({length:1<<N},(_,m)=>w.map((_,i)=>(m>>i&1)?1:-1));
 const pts=[];
 function rec(x,sum){
  if(x.length===N-1){const num=a*den-sum,last=w[N-1];if(num%last===0&&Math.abs(num)<=den*last)pts.push([...x,num/last]);return}
  for(let i=-den;i<=den;i+=3)rec([...x,i],sum+i*w[x.length]);
 }
 rec([],0);
 for(const r of [1,2,3]){ // omega=r/12; eta=(12-2*r)/12.
  const tauNum=Math.max(W*r,L*(12-r))+Math.abs(a)*r,tauDen=12-r;
  const allowed=signs.filter(u=>Math.abs(u.reduce((s,x,i)=>s+x*w[i],0)-a)*tauDen<=tauNum);
  for(const x of pts){
   if(!allowed.some(u=>u.every((v,i)=>v*x[i]>=-(12-2*r))))throw Error("sign completion failed");
  }
  outputs.push({w,a,r,grid:pts.length,allowed:allowed.length});
 }
}
console.log(JSON.stringify({cases:outputs.length,gridChecks:outputs.reduce((s,r)=>s+r.grid,0),status:"PASS"}));
