// Exact local-route diagnostics on finite mixed graph factors; no full control product needed.
const mod=(x,q)=>(x%q+q)%q, key=x=>x.join(",");
function graph(n,edges) {
 const a=Array.from({length:n},()=>[]);
 for(const [u,v] of edges){a[u].push(v);a[v].push(u);}
 const color=[];
 for(let v=0;v<n;v++){const bad=new Set(a[v].filter(u=>u<v).map(u=>color[u]));let k=0;while(bad.has(k))k++;color.push(k);}
 const paths=[];
 for(let s=0;s<n;s++){
  const p=Array(n).fill(-1),queue=[s];p[s]=s;
  for(let i=0;i<queue.length;i++)for(const v of a[queue[i]])if(p[v]===-1){p[v]=queue[i];queue.push(v);}
  paths.push(p.map((_,v)=>{const path=[];while(v!==s){path.unshift(v);v=p[v];}return path;}));
 }
 const parity=paths[0].map(path=>path.length%2);
 return {n,a,color,paths,parity};
}
const P4=graph(4,[[0,1],[1,2],[2,3]]), K3=graph(3,[[0,1],[1,2],[2,0]]), S4=graph(4,[[0,1],[0,2],[0,3]]), C5=graph(5,[[0,1],[1,2],[2,3],[3,4],[4,0]]);
const factors=[P4,K3,S4,C5], q=4, blocks=[[0,1],[2,3]];
function words(gs){let ans=[[]];for(const g of gs)ans=ans.flatMap(x=>Array.from({length:g.n},(_,i)=>[...x,i]));return ans;}
function p(x){return blocks.map(B=>mod(B.reduce((s,i)=>s+factors[i].color[x[i]],0),q))}
let cases=0,edgeChecks=0,degreeChecks=0,zeroBlocks=0;
for(const x of words(factors))for(const y of words(factors)){
 const initial=p(x), actual=x.slice(), finish=p(y), direct=[],zero=[];
 let distance=0;
 for(let b=0;b<blocks.length;b++){
  let edges=[];
  for(const i of blocks[b]){
   let v=x[i];for(const w of factors[i].paths[v][y[i]]){edges.push([i,v,w]);v=w;}
  }
  distance+=edges.length;
  if(!edges.length)continue;
  const net=mod(finish[b]-initial[b],q);
  if(net)direct.push({b,net,edges});
  else {
   const last=edges.pop(), [i,v,w]=last, d=mod(factors[i].color[w]-factors[i].color[v],q);
   if(!d||!edges.length)throw Error("incorrect reserve");
   zero.push({b,net:mod(-d,q),edges,last});zeroBlocks++;
  }
 }
 let pos=initial.slice(), incidence=new Map();
 for(const item of [...direct,...zero]){
  const line=new Set();
  for(let j=0;j<q;j++){let z=pos.slice();z[item.b]=j;const h=key(z);line.add(h);incidence.set(h,(incidence.get(h)||0)+1);}
  item.line=line;pos[item.b]=mod(pos[item.b]+item.net,q);
 }
 for(const v of incidence.values()){if(v>2)throw Error("line incidence >2");degreeChecks++;}
 let used=0;
 function step(item,edge){
  const [i,v,w]=edge,g=factors[i];
  if(actual[i]!==v||!g.a[v].includes(w)||g.color[v]===g.color[w]||!item.line.has(key(p(actual))))throw Error("bad source");
  actual[i]=w;used++;edgeChecks++;
  if(!item.line.has(key(p(actual))))throw Error("bad destination");
 }
 for(const item of [...direct,...zero])for(const edge of item.edges)step(item,edge);
 for(const item of zero.slice().reverse())step(item,item.last);
 if(key(actual)!==key(y)||used!==distance)throw Error("bad terminal");
 cases++;
}
let selectorChecks=0;
const control=[K3,P4,S4];
for(const u of words(control)){
 let old=u.reduce((s,v,i)=>s^(control[i].parity[v] ? i+1 : 0),0);
 for(let target=0;target<4;target++){
  let v=u.slice(), diff=target^old;
  if(diff){let i=diff-1,g=control[i];let w=g.a[v[i]].find(w=>g.parity[w]!==g.parity[v[i]]);if(w===undefined)throw Error("selector");v[i]=w;}
  let got=v.reduce((s,z,i)=>s^(control[i].parity[z] ? i+1 : 0),0);
  if(got!==target)throw Error("syndrome");
  if(diff){let i=diff-1;if(!control[i].a[v[i]].includes(u[i]))throw Error("reverse");v[i]=u[i];}
  if(key(u)!==key(v))throw Error("restore");selectorChecks++;
 }
}
console.log(JSON.stringify({status:"PASS",cases,edgeChecks,degreeChecks,zeroBlocks,selectorChecks}));

