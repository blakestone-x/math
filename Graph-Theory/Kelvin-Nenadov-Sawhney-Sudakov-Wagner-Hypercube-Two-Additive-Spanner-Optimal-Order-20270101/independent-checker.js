let checks=0, edges=0;
function test(b){
 for(let p=0;p<(1<<b);p++)for(let enc=0;enc<4**b;enc++){
  let d=Array.from({length:b},(_,i)=>(enc>>(2*i))&3),odd=[],even=[];
  d.forEach((x,i)=>{if(x%2)odd.push(i);else if(x)even.push(i)});
  let order=odd.concat(even),v=p,adj=new Map();
  const add=(a,c)=>{if(!adj.has(a))adj.set(a,new Set());adj.get(a).add(c);};
  for(let i of order){let w=v^(1<<i);add(v,w);add(w,v);v=w;}
  if([...adj.values()].some(s=>s.size>2))throw Error("deg");
  let cur=p,flipped=Array(b).fill(0);
  const step=i=>{let w=cur^(1<<i);if(!adj.get(cur)?.has(w))throw Error("edge");cur=w;flipped[i]++;edges++;};
  for(let i of order)for(let j=0;j<d[i]-(d[i]%2===0);j++)step(i);
  for(let i of even.reverse())step(i);
  let end=p;for(let i of odd)end^=1<<i;
  if(cur!==end||d.some((x,i)=>x!==flipped[i]))throw Error("route");
  checks++;
 }
}
for(let b=1;b<=5;b++)test(b);
console.log(JSON.stringify({checks,edges}));
