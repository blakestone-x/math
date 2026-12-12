"use strict";
const {createHash}=require("node:crypto");
function run() {
 const cube=[]; for(let i=0;i<4;i++) for(let j=0;j<4;j++) if(i!==j) cube.push([i,j+4]);
 const wag=[]; for(let i=0;i<8;i++) wag.push([i,(i+1)%8]); for(let i=0;i<4;i++) wag.push([i,i+4]);
 const setups=[["cube",cube,0],["W-ring",wag,0],["W-antipode",wag,8]];
 const pop=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
 function rings(adj){
  const out=[];
  for(let s=0;s<9;s++){
   const go=p=>{const t=p.at(-1);for(const v of adj[t]){
    if(v===s&&p.length>=3&&p[1]<t)out.push([...p]);
    else if(v>s&&!p.includes(v)&&p.length<6)go(p.concat(v));
   }};go([s]);
  }
  return out;
 }
 const keeps=[];
 for(let i=0;i<18;i++)for(let j=i+1;j<18;j++)for(let k=j+1;k<18;k++)for(let l=k+1;l<18;l++)
  keeps.push((1<<18)-1-((1<<i)|(1<<j)|(1<<k)|(1<<l)));
 function forestPerfect(edges,keep){
  const p=Array.from({length:18},(_,i)=>i), bits=new Uint32Array(18);
  const root=v=>{while(p[v]!==v)v=p[v];return v;};
  for(const[u,v]of edges){if(!(keep>>u&1)||!(keep>>v&1))continue;
   const a=root(u),b=root(v);if(a===b)return null;p[a]=b;bits[u]|=1<<v;bits[v]|=1<<u;
  }
  const m=[];
  while(keep){let leaf=-1,mate=-1;
   for(let i=0;i<18;i++)if(keep>>i&1){const b=bits[i]&keep;if(!b)return null;if(!(b&(b-1))){leaf=i;mate=31-Math.clz32(b);break;}}
   if(leaf<0)return null;keep&=~((1<<leaf)|(1<<mate));m.push([leaf,mate]);
  }
  return m;
 }
 function audit(edges,keep,m){
  if(pop(keep)!==14||m.length!==7)throw Error("size");
  let used=0;
  for(const[u,v]of m){
   if(u===v||(used>>u&1)||(used>>v&1)||!edges.some(([a,b])=>(a===u&&b===v)||(a===v&&b===u)))throw Error("matching");
   used|=(1<<u)|(1<<v);
  }
  if(used!==keep)throw Error("endpoints");
  const induced=edges.filter(([u,v])=>(keep>>u&1)&&(keep>>v&1));
  let seen=0,c=0;
  for(let u=0;u<18;u++)if((keep>>u&1)&&!(seen>>u&1)){
   c++;let todo=[u];seen|=1<<u;
   for(let i=0;i<todo.length;i++)for(const[x,y]of induced){
    const w=x===todo[i]?y:y===todo[i]?x:-1;
    if(w>=0&&!(seen>>w&1)){seen|=1<<w;todo.push(w);}
   }
  }
  if(seen!==keep||induced.length!==14-c)throw Error("cycle");
 }
 const summary=[],rows=[];
 for(const [name,base,which] of setups){
  const uv=base[which];
  const edges=base.filter((_,i)=>i!==which).concat([[uv[0],8],[uv[1],8]])
   .map(([u,v])=>u<v?[u,v]:[v,u]).sort(([a,b],[c,d])=>a-c||b-d);
  const adj=Array.from({length:9},(_,v)=>edges.filter(e=>e.includes(v)).map(e=>e.find(w=>w!==v)));
  const cs=rings(adj);
  const literals=a=>Array.from({length:9},(_,i)=>[2*i,2*i+1]).concat(edges.map(([u,v])=>
   [2*u+Number(adj[u][a[u]]===v),2*v+Number(adj[v][a[v]]===u)]));
  let examined=0,accepted=0;
  function one(split){
   examined++;
   const turns=cs.map(C=>C.reduce((b,v,i)=>b+Number((adj[v][split[v]]===C.at(i-1))!==(adj[v][split[v]]===C[(i+1)%C.length])),0));
   if(cs.some((C,i)=>C.length+turns[i]<7))return;
   accepted++;
   const e=literals(split);
   for(const keep of keeps){const matching=forestPerfect(e,keep);if(matching){
    audit(e,keep,matching);rows.push({name,split:[...split],keep,matching});return;
   }}
   throw Error("no witness: "+JSON.stringify({name,split}));
  }
  const generate=a=>{if(a.length===8){one(a.concat(0));one(a.concat(2));return;}for(let i=0;i<3;i++)generate(a.concat(i));};
  generate([]);
  summary.push({name,subdivided:uv,examined,accepted});
 }
 return {summary,rows};
}
module.exports={run};
if(require.main===module){
 const {summary,rows}=run();
 const transcript=rows.map(r=>JSON.stringify(r)).join("\n")+"\n";
 if(process.argv.includes("--rows"))process.stdout.write(transcript);
 else process.stdout.write(JSON.stringify({summary,rows:rows.length,sha256:createHash("sha256").update(transcript).digest("hex")})+"\n");
}
