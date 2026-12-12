/* Rank46 O26: integer token replay only, no graph census. */
const T=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4],[8,16,4]];
function partitions(n,r,first=0){
 if(!r)return [[]];
 const out=[];
 for(let i=first;i<T.length;i++){
  const [k,v]=T[i];
  if(k<=r&&v<=n)for(const tail of partitions(n-v,r-k,i))out.push([T[i],...tail]);
 }
 return out;
}
const rows=[
 [26,8,4,[[0,0,6],[0,1,5],[0,2,5],[0,7],[1,3,3],[3,5]]],
 [17,6,3,[]],
 [18,6,3,[[0,5]]],
 [19,6,3,[[0,5]]],
 [20,6,3,[[0,5],[3,3]]],
];
for(const [n,r,b,expected] of rows){
 const bad=partitions(n,r).filter(p=>p.reduce((c,x)=>c+x[2],0)>b);
 if(JSON.stringify(bad)!==JSON.stringify(expected.map(p=>p.map(i=>T[i]))))
  throw Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,b,bad}));
}
