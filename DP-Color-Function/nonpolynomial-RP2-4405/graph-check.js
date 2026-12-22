// Exact graph and parity certificate for the antipodal octahedron face graph.
// An integer vector in {-1,0,1}^3 is a nonempty signed-coordinate face.
const fs=[];
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
 const v=[a,b,c],first=v.find(x=>x!==0);if(first===1)fs.push(v);
}
function sub(a,b){return a.every((x,i)=>x===0||x===b[i]);}
function cmp(a,b){return sub(a,b)||sub(b,a);}
const n=fs.length, adj=Array.from({length:n},()=>Array(n).fill(-1));
const edges=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
 const same=cmp(fs[i],fs[j]),opp=cmp(fs[i],fs[j].map(x=>-x));
 if(same&&opp)throw Error("ambiguous lift");
 if(same||opp){adj[i][j]=adj[j][i]=Number(opp); edges.push([i,j,Number(opp)])}
}
let triangles=0, essential3=0, cycles4=0, essential4=0,chordedEssential4=0;
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)
 if(adj[i][j]>=0&&adj[j][k]>=0&&adj[k][i]>=0){
  triangles++; essential3+=adj[i][j]^adj[j][k]^adj[k][i];
 }
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++)
 for(let h=i+1;h<n;h++)if(new Set([i,j,k,h]).size===4&&j<h&&adj[i][j]>=0&&adj[j][k]>=0&&adj[k][h]>=0&&adj[h][i]>=0){
  cycles4++;if(adj[i][j]^adj[j][k]^adj[k][h]^adj[h][i]){
   essential4++;if(adj[i][k]>=0||adj[j][h]>=0)chordedEssential4++;
  }
 }
if(n!==13||edges.length!==36||triangles!==24||essential3!==0||essential4<=0||chordedEssential4!==0)throw Error("certificate failed");
console.log(JSON.stringify({faces:fs,edges,triangles,essential3,cycles4,essential4,chordedEssential4}));
