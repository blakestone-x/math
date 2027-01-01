/* Exact macroline diagnostics. Every actual coordinate may change by any nonzero residue. */
const assert=(ok,msg)=>{if(!ok)throw Error(msg||"assert")};
function tuples(q,t){let a=[];for(let j=0;j<q**t;j++){let x=j,z=[];for(let i=0;i<t;i++){z.push(x%q);x=Math.floor(x/q)}a.push(z)}return a}
let total=[];
for(let q of [3,4,6]){
 const mod=x=>((x%q)+q)%q, key=a=>a.join(",");
 let cases=0, lineTests=0, moves=0, selectorTests=0;
 for(let t=1;t<=(q===6?2:3);t++){
 const vectors=tuples(q,t), options=tuples(q,2);
 for(let p of vectors)for(let raw of tuples(options.length,t)){
  let list=raw.map(i=>options[i]),sum=list.map(v=>mod(v[0]+v[1])),nonzero=[],cancel=[],reserve=new Map();
  for(let i=0;i<t;i++)if(sum[i])nonzero.push(i);else if(list[i].some(Boolean)){cancel.push(i);let j=list[i].findLastIndex(Boolean);reserve.set(i,j);assert(list[i].filter(Boolean).length===2)}
  let cur=p.slice(), lines=new Map(), order=[...nonzero,...cancel];
  for(let i of order){
   for(let a=0;a<q;a++){let v=cur.slice();v[i]=a;let k=key(v);if(!lines.has(k))lines.set(k,new Set());lines.get(k).add(i);lineTests++}
   cur[i]=mod(cur[i]+(sum[i]||-list[i][reserve.get(i)]));
  }
  assert([...lines.values()].every(s=>s.size<=2),"overlap");
  cur=p.slice();let actual=Array.from({length:t},()=>[0,0]);
  function flip(i,j){let inc=list[i][j];assert(inc&&!actual[i][j],"actual once");let a=key(cur);cur[i]=mod(cur[i]+inc);assert(lines.get(a)?.has(i)&&lines.get(key(cur))?.has(i),"edge");actual[i][j]=inc;moves++}
  for(let i of order)for(let j=0;j<2;j++)if(list[i][j]&&reserve.get(i)!==j)flip(i,j);
  for(let i of cancel.reverse())flip(i,reserve.get(i));
  assert(key(cur)===key(p.map((x,i)=>mod(x+sum[i]))),"endpoint");
  assert(actual.every((v,i)=>key(v)===key(list[i])),"actual target");cases++;
 }
 }
 for(let r=1;r<=3;r++){
  let syn=tuples(q,r), columns=new Set(syn.slice(1).map(key));
  for(let a of syn)for(let b of syn){let c=b.map((x,i)=>mod(x-a[i]));if(c.some(Boolean))assert(columns.has(key(c))&&key(a.map((x,i)=>mod(x+c[i])))===key(b),"syndrome");selectorTests++}
 }
 total.push({q,cases,lineTests,moves,selectorTests});
}
console.log(JSON.stringify(total));
