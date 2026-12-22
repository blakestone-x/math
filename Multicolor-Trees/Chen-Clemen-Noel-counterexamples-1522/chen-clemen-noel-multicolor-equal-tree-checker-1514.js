const text = console.log;
// Exact constructive verification of the multicolored tree counterexamples.
const assert=(v,m)=>{if(!v)throw Error(m)};
const equalCore=[[0,1,2],[0,2,1],[2,3,2],[1,4,0],[3,5,0],[5,6,2],[1,7,1],[0,8,0],[5,9,1]];
const unequalCore=[[0,1,2],[0,2,0],[2,3,2],[2,4,1],[0,5,1]];
function make(core,k,rootType){let edges=core.map(e=>e.slice()),n=k;let ports=Array.from({length:k},()=>Array(3).fill(null)),used=Array.from({length:k},()=>new Set);
for(let[u,v,c]of edges){assert(!used[u].has(c)&&!used[v].has(c),"core proper");used[u].add(c);used[v].add(c)}
for(let v=0;v<k;v++)for(let c=0;c<3;c++)if(!used[v].has(c)){ports[v][c]=n;edges.push([v,n++,c])}
let labels=Array(n).fill(-1);labels[0]=rootType;let q=[0];for(let u of q)for(let[a,b,c]of edges){if(u!==a&&u!==b)continue;let v=u===a?b:a,w=(c-labels[u]+3)%3;if(labels[v]<0){labels[v]=w;q.push(v)}else assert(labels[v]===w,"label consistency")}
return {edges,n,ports,labels}}
function check(edges,labels,removed=new Set){let deg=Array(labels.length).fill(0),colors=Array.from({length:labels.length},()=>new Set),ec=[0,0,0],vc=[0,0,0],adj=Array.from({length:labels.length},()=>[]);for(let[u,v,c]of edges){assert(!removed.has(u)&&!removed.has(v),"removed endpoint");assert((labels[u]+labels[v])%3===c,"host color");assert(!colors[u].has(c)&&!colors[v].has(c),"proper");colors[u].add(c);colors[v].add(c);deg[u]++;deg[v]++;ec[c]++;adj[u].push(v);adj[v].push(u)}
let verts=[];for(let i=0;i<labels.length;i++)if(!removed.has(i)){assert(deg[i]===1||deg[i]===3,"degree");vc[labels[i]]++;verts.push(i)}
assert(edges.length===verts.length-1,"edge count");let seen=new Set([verts[0]]),q=[verts[0]];for(let u of q)for(let v of adj[u])if(!seen.has(v)){seen.add(v);q.push(v)}assert(seen.size===verts.length,"tree connected");return {n:verts.length,ec,vc}}
let E=make(equalCore,10,1),U=make(unequalCore,6,0);
let e=check(E.edges,E.labels),u=check(U.edges,U.labels);assert(JSON.stringify(e.ec)==="[7,7,7]"&&JSON.stringify(e.vc)==="[9,4,9]","equal base");assert(JSON.stringify(u.ec)==="[5,4,4]"&&JSON.stringify(u.vc)==="[2,6,6]","unequal base");
assert(2n**18n*3n**21n>5n**22n,"equal base inequality");assert(3n**12n*13n**13n>7n**14n*5n**5n*4n**8n,"unequal base inequality");
text({equal:e,unequal:u});
for(let k of[1,4,7,10]){let edges=[],labels=[],removed=new Set;for(let i=0;i<k;i++){let off=i*E.n;edges.push(...E.edges.map(([u,v,c])=>[u+off,v+off,c]));labels.push(...E.labels)}
for(let i=0;i<k-1;i++){let c=i%3,left=c===0?2:c===1?3:4,right=c===0?2:c===1?3:7,lo=i*E.n,ro=(i+1)*E.n;let l=E.ports[left][c]+lo,r=E.ports[right][c]+ro;assert(!removed.has(l)&&!removed.has(r),"port reuse");removed.add(l);removed.add(r);edges.push([left+lo,right+ro,c])}
edges=edges.filter(([u,v])=>!removed.has(u)&&!removed.has(v));let v=check(edges,labels,removed);assert(v.n===20*k+2&&v.ec.every(x=>x===(20*k+1)/3)&&v.vc[0]===8*k+1&&v.vc[1]===4*k&&v.vc[2]===8*k+1,"family counts");assert(2n**BigInt(16*k+2)*3n**BigInt(20*k+1)>5n**BigInt(20*k+2),"family inequality");text({copies:k,...v})}
assert(2n**16n*3n**20n>5n**20n,"growth factor");