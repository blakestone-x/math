// Exact denominator-eight face-path diagnostic for the square example.
const faces=[
{name:"bottom-left",v:[0],dim:2},{name:"bottom-right",v:[1],dim:2},
{name:"top-left",v:[2],dim:2},{name:"top-right",v:[3],dim:2},
{name:"left",v:[0,2],dim:1},{name:"right",v:[1,3],dim:1},
{name:"bottom",v:[0,1],dim:1},{name:"top",v:[2,3],dim:1},
{name:"A",v:[0,1,2,3],dim:0}];
const verts=[[0,0],[1,0],[0,1],[1,1]];
const maps=[];
for(let a=0;a<2;a++)for(let b=0;b<2;b++)
  maps.push({name:"q"+a+b,mat:[[4,0],[0,4]],b:[4*a,4*b]});
maps.push({name:"g",mat:[[0,-6],[6,0]],b:[6,1]});
function contains(F,x,y){
  const z=F.v.map(j=>verts[j]);
  return x>=8*Math.min(...z.map(w=>w[0]))&&x<=8*Math.max(...z.map(w=>w[0]))&&
         y>=8*Math.min(...z.map(w=>w[1]))&&y<=8*Math.max(...z.map(w=>w[1]));
}
const edges=[];
for(let i=0;i<faces.length;i++)for(let m=0;m<maps.length;m++){
  let a=maps[m];
  const hits=verts.map(([x,y],j)=>
    contains(faces[i],a.mat[0][0]*x+a.mat[0][1]*y+a.b[0],
      a.mat[1][0]*x+a.mat[1][1]*y+a.b[1])?j:-1).filter(j=>j>=0);
  if(!hits.length)continue;
  let j=faces.findIndex(f=>f.v.join(",")===hits.join(","));
  if(j<0)throw new Error("preimage is not a face");
  edges.push([i,j,m]);
}
// Each nonzero edge is a similarity with numerator 4 or 6, denominator 8.
// Zero-dimensional source or target contributes zero to the radius.
let dp=faces.map(f=>f.dim?1n:0n),maxes=[];
for(let k=1;k<=12;k++){
  let next=faces.map(()=>0n);
  for(let [i,j,m] of edges){
    if(!faces[i].dim||!faces[j].dim)continue;
    let d=dp[i]*BigInt(m===4?6:4);
    if(next[j]<d)next[j]=d;
  }
  dp=next;
  const v=dp.reduce((x,y)=>x>y?x:y);
  if(v!==6n*4n**BigInt(k-1))throw new Error("wrong path maximum");
  maxes.push(String(v));
}
console.log(JSON.stringify({edges:edges.map(([i,j,m])=>[faces[i].name,faces[j].name,maps[m].name]),maxes}));
