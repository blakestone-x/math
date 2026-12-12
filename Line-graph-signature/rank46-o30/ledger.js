/* Rank46 O30: exact integer feedback token arithmetic, no graph enumeration. */
const T=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4],[8,16,4],[9,18,5],[10,20,6],[11,22,6]];
function subsets(n,r,first=0){
 if(!r)return [[]];
 let z=[];
 for(let i=first;i<T.length;i++){
  const [a,b]=T[i];
  if(a<=r&&b<=n)for(const t of subsets(n-b,r-a,i))z.push([i,...t]);
 }
 return z;
}
const rows=[
 [22,9,5,[]],
 [17,4,2,[[0,3]]],
 [28,6,4,[[0,0,0,3]]],
 [29,7,4,[[0,0,0,4],[0,0,1,3],[0,0,5],[0,3,3]]],
 [26,7,4,[[0,0,5],[0,3,3]]],
 [28,11,6,[[0,10]]],
];
for(const [n,r,b,expected] of rows){
 const bad=subsets(n,r).filter(t=>t.reduce((a,i)=>a+T[i][2],0)>b);
 if(JSON.stringify(bad)!==JSON.stringify(expected))throw Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,b,bad:bad.map(t=>t.map(i=>T[i]))}));
}
