/* Rank40 O26: exact feedback-token partitions, no graph/marking search.
 * Token [rank,min charged ordinary vertices,feedback upper bound].
 * r=2,v=6 is a doubled-pair peel; r=2,v=8 a theta block.
 */
const tokens=[
 [1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],
 [7,14,4],[8,16,4],[9,18,5]
];
function partitions(n,r,min=0){
 if(r===0)return [[]];
 const out=[];
 for(let i=min;i<tokens.length;i++){
  const [k,v]=tokens[i];
  if(k<=r&&v<=n)
   for(const tail of partitions(n-v,r-k,i))out.push([tokens[i],...tail]);
 }
 return out;
}
const expected=[
 [24,9,5,[]],
 [25,9,5,[]],
 [22,5,3,[[[1,6,1],[1,6,1],[3,10,2]]]],
 [25,7,4,[[[1,6,1],[1,6,1],[5,12,3]]]]
];
for(const [n,r,b,want] of expected){
 const all=partitions(n,r), score=xs=>xs.reduce((sum,x)=>sum+x[2],0), 
       bad=all.filter(xs=>score(xs)>b);
 if(JSON.stringify(bad)!==JSON.stringify(want))throw new Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,max:Math.max(...all.map(score)),bad}));
}
