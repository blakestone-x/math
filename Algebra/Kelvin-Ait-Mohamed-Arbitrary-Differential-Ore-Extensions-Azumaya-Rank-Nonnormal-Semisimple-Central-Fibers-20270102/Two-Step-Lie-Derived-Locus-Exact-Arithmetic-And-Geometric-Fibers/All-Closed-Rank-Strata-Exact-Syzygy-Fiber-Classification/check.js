// Exact finite coefficient-syzygy image diagnostic; not a proof.
// All row operations modulo p, using sparse maps.
function monomials(m, maxExp, maxTotal) {
 const result=[];
 function go(a,left) {
  if(a.length===m) {result.push(a);return}
  for(let j=0;j<=Math.min(left,maxExp);j++)go([...a,j],left-j)
 }
 go([],maxTotal);return result
}
function add(row,j,c,p) {
 const t=((row.get(j)||0)+c)%p;
 if(t)row.set(j,(t+p)%p);else row.delete(j)
}
function smallest(row) {let z=Infinity;for(const i of row.keys())if(i<z)z=i;return z}
function inverse(x,p){for(let y=1;y<p;y++)if(x*y%p===1)return y;throw Error("nonunit")}
function insert(row,piv,p) {
 while(row.size) {
  const j=smallest(row),a=row.get(j);
  if(!piv.has(j)) {
   const z=inverse(a,p); for(const [i,c]of row)row.set(i,c*z%p);
   piv.set(j,row);return 1
  }
  for(const [i,c]of piv.get(j))add(row,i,-a*c,p)
 }
 return 0
}
let checks=0,columns=0,equations=0,totalRanks=0;
const edges=[[0,1,0],[2,3,1],[2,4,2]], points=[[1,0,0],[0,1,0]];
for(const p of [2,3,5])for(const D of [1,2]){
 const Z=monomials(3,D,D),X=monomials(5,p-1,5*(p-1));
 const byDegrees=Array.from({length:5*(p-1)+1},()=>[]);
 for(const x of X)byDegrees[x.reduce((a,b)=>a+b,0)].push(x);
 const A=Array.from({length:5},()=>[]);
 for(const [i,j,k]of edges){A[i].push([j,k,1]);A[j].push([i,k,-1])}
 for(let deg=0;deg<byDegrees.length;deg++){
  const xs=byDegrees[deg],M=new Map(),E=points.map(()=>new Map());
  let col=0;
  for(const z of Z)for(const x of xs){
   const xkey=x.join(",");
   for(let i=0;i<5;i++)for(const [j,k,s]of A[i])if(x[j]){
    const xx=[...x],zz=[...z];xx[j]--;zz[k]++;
    const key=i+"|"+xx.join(",")+"|"+zz.join(",");
    if(!M.has(key))M.set(key,new Map());
    add(M.get(key),col,s*x[j],p)
   }
   for(let h=0;h<points.length;h++) {
    let a=1;for(let j=0;j<3;j++)for(let k=0;k<z[j];k++)a=a*points[h][j]%p;
    if(a){if(!E[h].has(xkey))E[h].set(xkey,new Map());add(E[h].get(xkey),col,a,p)}
   }
   col++;
  }
  let pivot=new Map();for(const row of M.values())insert(row,pivot,p);
  columns+=col;equations+=M.size;totalRanks+=pivot.size;
  for(let h=0;h<points.length;h++){
   const copy=new Map(pivot);let rank=0;for(const row of E[h].values())rank+=insert(row,copy,p);
   const want=h===0?Number(deg===0):Number(deg<p && deg<=D);
   if(rank!==want)throw Error(JSON.stringify({p,D,deg,h,rank,want}));
   checks++;
  }
 }
}
console.log(JSON.stringify({checks,columns,equations,totalRanks,status:"PASS"}));
