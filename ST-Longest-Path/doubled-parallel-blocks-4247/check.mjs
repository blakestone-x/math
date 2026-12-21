// Node: exact deterministic replay of the structural splice choices.
function* perms(a){
 if(!a.length){yield [];return}
 for(let i=0;i<a.length;i++)for(const b of perms(a.filter((_,j)=>j!==i)))yield [a[i],...b];
}
function checkConnected(cuts){
 const n=cuts.length, end=new Map;
 for(let i=0;i<n;i++)for(let j=0;j<2;j++){
  const label=cuts[i][j], z=(i+j+n-1)%n;
  if(!end.has(label))end.set(label,[]);
  end.get(label).push(z);
 }
 if([...end.values()].some(x=>x.length!==2))return false;
 const p=Array.from({length:n},(_,i)=>i), root=i=>p[i]===i?i:p[i]=root(p[i]);
 for(const [x,y] of end.values())p[root(x)]=root(y);
 return p.every((_,i)=>root(i)===root(0));
}
function getCuts(paths, entities, pair, forward, mode, missing){
 const flat=entities.flatMap(({i,rev,back})=>{
  let p=paths[i];
  if(rev)p=[...p].reverse();
  if(back){p=p.slice(0,2).concat(p[0]);}
  return p.slice(1).map((v,j)=>[p[j],v]);
 });
 const key=(a,b)=>a+':'+b;
 const targets=new Set;
 if(mode==='polygon'){
  let p=paths[pair[0]].concat(paths[pair[1]].slice(1,-1).reverse());
  // Shift cyclic list until its outgoing trip along pair[0] begins at the unique reversal.
  const arcs=flat.filter(e=>p.includes(e[0])&&p.includes(e[1])&&p.some((v,i)=>v===e[0]&&(p[(i+1)%p.length]===e[1]||p[(i+p.length-1)%p.length]===e[1])));
  const j=arcs.findIndex((e,i)=>e[0]===arcs[(i+1)%arcs.length][1]&&e[1]===arcs[(i+1)%arcs.length][0]);
  if(j<0)throw Error("no reversal in projected polygon");
  const order=arcs.slice(j+1).concat(arcs.slice(0,j+1));
  for(let i=0;i<p.length;i++){
   const a=order[i], b=[a[1],a[0]], pick=((i&1)===forward)?a:b;
   targets.add(key(...pick));
  }
 }else{
  const a=paths[pair[0]],b=paths[pair[1]], ends=forward?[[a[0],a[1]],[b.at(-2),b.at(-1)]]:[[a.at(-2),a.at(-1)],[b[0],b[1]]];
  for(const [x,y] of ends){targets.add(key(x,y));targets.add(key(y,x));}
 }
 if(missing&&targets.has(key(...missing)))return false;
 return checkConnected(flat.filter(e=>targets.has(key(...e))));
}
let tours=0, variants=0, returning=0;
for(let k=3;k<=6;k++)for(const direct of [false,true]){
 const paths=Array.from({length:k},(_,i)=>direct&&i===0?[0,1]:[0,i+2,1]);
 for(const perm of perms(Array.from({length:k},(_,i)=>i))){
  const order=Array.from({length:2*k},(_,j)=>j%2?{i:perm[j>>1],rev:true}:{i:j>>1,rev:false});
  let pair,mode;
  for(let j=0;j<2*k&&!pair;j++){
   const a=order[j], b=order[(j+1)%(2*k)];
   if(a.i===b.i){pair=[a.i,order[(j+2)%(2*k)].i];mode='polygon';}
  }
  if(!pair)for(let i=0;i<k&&!pair;i++)for(let j=i+1;j<k&&!pair;j++){
   if(paths[i].length<3||paths[j].length<3)continue;
   const zz=order.filter(e=>e.i===i||e.i===j);
   if(zz[0].i===zz[2].i){pair=[i,j];mode='digons';}
  }
  if(!pair)throw Error("missing chord choice");
  const omissions=[undefined,...order.flatMap(({i,rev})=>(rev?[...paths[i]].reverse():paths[i]).slice(1).map((v,j)=>[(rev?[...paths[i]].reverse():paths[i])[j],v]))];
  for(const om of omissions){
   if(![0,1].some(z=>getCuts(paths,order,pair,z,mode,om)))throw Error(JSON.stringify({paths,order,pair,mode,om}));
   variants++;
  }
  tours++;
 }
 // Exact returning-route representative: insert one length-two route's two return excursions around one through route.
 const b=1, a=2, st=[{i:a,rev:false,back:true},{i:b,rev:false},{i:a,rev:true,back:true},{i:b,rev:true}];
 for(let i=0;i<k;i++)if(i!==a&&i!==b)st.push({i,rev:false},{i,rev:true});
 for(const missing of [undefined,[0,a+2],[a+2,0],[1,a+2],[a+2,1],[0,b+2],[b+2,1]]){
  if(![0,1].some(z=>getCuts(paths,st,[a,b],z,'polygon',missing)))throw Error("returning case");
  returning++;
 }
}
console.log({tours,variants,returning});
