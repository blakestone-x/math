
function assert(x,m){if(!x)throw Error(m)}
let out=[];
for(let k=2;k<=14;k++){
let r=3*k+1, palette=[Array.from({length:k},(_,i)=>i),Array.from({length:k},(_,i)=>k+i),Array.from({length:k+1},(_,i)=>2*k+i)],triples=[[0,0,0],[0,1,1],[1,0,1],[1,1,0]];
let colors=[],edges=[],blocks=[];
function block(mask){let b=mask.map(c=>{colors.push(c);edges.push(new Set());return colors.length-1});blocks.push(b);for(let a of b)for(let z of b)if(a!==z)edges[a].add(z);return b}
function join(a,b){for(let x of a)for(let y of b){assert(colors[x]!==colors[y],"not partite");edges[x].add(y);edges[y].add(x)}}
let privateBlocks=triples.map(e=>palette.map(mask=>block(mask))),hubs=palette.map(mask=>[0,1].map(()=>block(Array.from({length:r},(_,i)=>i).filter(c=>!mask.includes(c)))));
for(let e=0;e<4;e++){let b=privateBlocks[e];for(let i=0;i<3;i++){for(let j=i+1;j<3;j++)join(b[i],b[j]);join(b[i],hubs[i][triples[e][i]])}}
let expected=new Map();
function canon(a){return a.slice().sort((x,y)=>x-y).join(",")}
for(let e=0;e<4;e++){expected.set(canon(privateBlocks[e].flat()),"x"+e);for(let i=0;i<3;i++)expected.set(canon([...privateBlocks[e][i],...hubs[i][triples[e][i]]]),"y"+e)}
let counts=Array(r).fill(0);for(let c of colors)counts[c]++;assert(counts.every(x=>x===counts[0]),"balance");
let max=Math.max(...edges.map(n=>n.size));assert(max===5*k+1,"degree");
let queue=[0],seen=new Set(queue);for(let i=0;i<queue.length;i++)for(let j of edges[queue[i]])if(!seen.has(j)){seen.add(j);queue.push(j)}assert(seen.size===colors.length,"connected");
let parts=Array.from({length:r},(_,i)=>colors.flatMap((c,j)=>c===i?[j]:[])),found=[],steps=0;
function dfs(a){steps++;if(a.length===r){found.push(canon(a));return}for(let v of parts[a.length])if(a.every(u=>edges[u].has(v)))dfs([...a,v])}
dfs([]);assert(found.length===16&&found.every(c=>expected.has(c)),"cliques");
let degrees=Array(colors.length).fill(0);for(let c of found)for(let v of c.split(",").map(Number))degrees[v]++;assert(degrees.every(d=>d===2),"uniform support");
let tests=0,feasible=[];
for(let t=0;t<=8;t++){let sols=0;for(let a=0;a<=t;a++)for(let b=0;b<=t;b++)for(let c=0;c<=t;c++)for(let d=0;d<=t;d++){let y=[a,b,c,d],ok=true;tests++;for(let i=0;i<3;i++)for(let v=0;v<2;v++)if(triples.reduce((s,e,j)=>s+(e[i]===v?y[j]:0),0)!==t)ok=false;if(ok)sols++}assert(sols===(t%2===0?1:0),"parity spectrum");feasible.push(sols)}
out.push({k,n:colors.length,r,max,cliques:found.length,dfs:steps,tests,rows:degrees.length,feasible})
}
console.log(out)
