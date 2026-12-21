const labels=["AB","BA","BC","CB","CA","AC"];
function* permutations(a){if(!a.length) yield [];else for(let i=0;i<a.length;i++) for(const b of permutations(a.filter((_,j)=>i!==j)))yield [a[i],...b];}
const hits=Array(9).fill(0);
for(const order of permutations(labels)){let k=0;for(let a=0;a<2;a++)for(let b=0;b<2;b++)for(let c=0;c<2;c++){
const v=order.filter(z=>[labels[a],labels[2+b],labels[4+c]].includes(z));if(v.every((z,i)=>z[1]!==v[(i+1)%3][0])) k++;}hits[k]++;}
if(JSON.stringify(hits)!=="[0,0,180,0,360,0,180,0,0]")throw Error(hits);
function sizes(limit){let row=[[0]], tree=[1];while(row.length){let next=[];for(const w of row)for(let x=0;x<=Math.min(limit-1,Math.max(...w)+1);x++){
const v=[...w,x], e=v.slice(1).map((b,i)=>[v[i],b]), q=e.at(-1);if(q[0]===q[1]||e.slice(0,-1).some(a=>a[0]===q[0]&&a[1]===q[1]))continue;
let ok=true;for(let i=0;i<e.length-2&&ok;i++)for(let j=i+1;j<e.length-1&&ok;j++){const s=[e[i],e[j],q], z=s.flat(), u=new Set(z);if(u.size===3&&[...u].every(k=>z.filter(i=>i===k).length===2)&&s.every((a,i)=>a[1]!==s[(i+1)%3][0]))ok=false;}
if(ok)next.push(v);}row=next;tree.push(row.length);}return tree;}
const all=[1,2,3,4,5].map(sizes);if(JSON.stringify(all.map(x=>x.length-1))!=="[1,3,5,9,13]"||JSON.stringify(all[4])!=="[1,1,2,4,11,29,85,203,410,514,604,330,119,0]")throw Error(all);
console.log(hits,all);