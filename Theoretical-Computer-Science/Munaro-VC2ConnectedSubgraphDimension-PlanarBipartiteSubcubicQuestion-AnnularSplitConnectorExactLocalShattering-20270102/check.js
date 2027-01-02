const n=12, q=12, adj=Array(13).fill(0);
function edge(u,v){adj[u]|=1<<v;adj[v]|=1<<u;}
for(let i=0;i<3;i++){
  edge(3+i,6+i); edge(q,i);
  for(let j=0;j<3;j++)if(j!==i){
    edge(3+i,j);edge(6+i,9+j);
  }
}
function pop(M){let c=0;for(;M;M&=M-1)c++;return c;}
function connected(M){
  if(!M)return true;
  let reached=M&-M, pending=reached;
  while(pending){
    const b=pending&-pending; pending^=b;
    const v=31-Math.clz32(b);
    const add=adj[v]&M&~reached;
    reached|=add; pending|=add;
  }
  return reached===M;
}
const F=[0];
for(let M=1;M<(1<<n);M++){
  if(pop(M)<2)continue;
  const Z=M|(1<<q);let ok=true;
  for(let B=Z;B;B&=B-1)
    if(!connected(Z^(B&-B))){ok=false;break;}
  if(ok)F.push(M);
}
const table=Array.from({length:n+1},()=>Array(4).fill(0));
for(let A=0;A<(1<<n);A++){
  const k=pop(A), traces=new Set(F.map(M=>A&M));
  if(traces.size===(1<<k))table[k][pop(A&7)]++;
}
const expected=[[1,0,0,0],[9,3,0,0],[30,27,3,0],
 [11,81,0,0],[0,24,0,0],
 ...Array.from({length:8},()=>[0,0,0,0])];
if(F.length!==66||JSON.stringify(table)!==JSON.stringify(expected))
  throw Error("local certificate failed");
console.log("PASS",F.length,table);
