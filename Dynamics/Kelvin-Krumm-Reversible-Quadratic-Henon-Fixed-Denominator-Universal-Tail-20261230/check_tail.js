// Exact universal six-symbol tail checker: δ=-1,+1
const labels=[];for (const s of [-1,1]) for(let h=0;h<=2;h++) labels.push([s,h]);
function canonical(word){return word.map((_,j)=>word.slice(j).concat(word.slice(0,j)).join(",")).sort()[0]}
let triples=0,groups=0,cycles=0;const result=[];
for(const delta of [-1,1]){
 const grouped=new Map();
 for(let i=0;i<6;i++)for(let j=0;j<6;j++)for(let k=0;k<6;k++){
  const [s0,h0]=labels[i],[s1,h1]=labels[j],[s2,h2]=labels[k];
  const c=2*h1+s2+delta*s0,d=h1*h1+s2*h2+delta*s0*h0,key=c+","+d;
  if(!grouped.has(key))grouped.set(key,new Map());const f=grouped.get(key),a=6*i+j,b=6*j+k;
  if(f.has(a)&&f.get(a)!==b)throw Error("nonfunctional graph");
  f.set(a,b);triples++;
 }
 groups+=grouped.size;
 const rows=new Map();
 for(const [cd,f] of grouped)for(const start of f.keys()){
  let z=start,walk=[],visited=new Set();
  while(f.has(z)&&!visited.has(z)){visited.add(z);walk.push(z);z=f.get(z)}
  if(z!==start)continue;
  const word=walk.map(x=>Math.floor(x/6));
  if(!word.some(i=>labels[i][1]===0))continue;
  const key=cd+";"+canonical(word);
  if(!rows.has(key))rows.set(key,{cd,word:canonical(word).split(",").map(i=>labels[+i])});
 }
 cycles+=rows.size;result.push({delta,rows:[...rows.values()].sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)))});
}
const expected=[
 {delta:-1,rows:[{cd:"0,0",word:[[-1,0]]},{cd:"0,0",word:[[-1,0],[1,0]]},{cd:"0,0",word:[[1,0]]},{cd:"2,2",word:[[-1,0],[1,0],[1,2],[-1,2]]}]},
 {delta:1,rows:[{cd:"-2,0",word:[[-1,0]]},{cd:"0,0",word:[[-1,0],[-1,0],[1,0],[1,0]]},{cd:"0,1",word:[[-1,0],[-1,0],[1,1]]},{cd:"2,0",word:[[1,0]]},{cd:"2,2",word:[[-1,0],[1,1],[1,1]]},{cd:"2,4",word:[[-1,0],[1,2]]}]}
];
let canonrows=r=>r.rows.map(x=>JSON.stringify(x)).sort().join("|");
for(let i=0;i<2;i++)if(canonrows(result[i])!==canonrows(expected[i]))throw Error("cycle table");
const report={triples,groups,cycles,result};console.log(JSON.stringify(report,null,2));
