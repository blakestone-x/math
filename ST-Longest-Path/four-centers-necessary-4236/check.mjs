const w=[..."012340513204531024350"].map(Number);
const e=w.slice(1).map((b,i)=>[w[i],b]), found=[0,0,0,0,0];
function test(ix){
  const k=ix.length, ends=new Map();
  for(let i=0;i<k;i++) for(let j=0;j<2;j++){
    const label=e[ix[i]][j], segment=(i+j+k-1)%k;
    if(!ends.has(label))ends.set(label,[]);
    ends.get(label).push(segment);
  }
  if([...ends.values()].some(a=>a.length!==2))return false;
  const p=Array.from({length:k},(_,i)=>i);
  const root=i=>p[i]===i?i:root(p[i]);
  for(const [a,b] of ends.values())p[root(a)]=root(b);
  return new Set(p.map((_,i)=>root(i))).size===1;
}
function search(ix){
  if(ix.length && test(ix))found[ix.length]++;
  if(ix.length<4)for(let i=(ix.at(-1)??-1)+1;i<e.length;i++)search([...ix,i]);
}
search([]);
if(JSON.stringify(found)!=="[0,0,0,0,44]"||!test([0,2,7,15]))throw Error(found);
console.log(found);