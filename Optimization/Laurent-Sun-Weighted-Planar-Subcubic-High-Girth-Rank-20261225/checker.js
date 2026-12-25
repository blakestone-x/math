// Exact regression of cycle/port weighted planar independent-set encoding for small integer QUBOs.
function build(n,linear,edgeArray){
 let d=linear.slice(),edges=[],deg=Array(n).fill(0);
 for(let [u,v,c]of edgeArray)if(c){deg[u]++;deg[v]++;if(c>0){d[u]+=c;edges.push([u,v,c,1,0])}else edges.push([u,v,-c,1,1])}
 let incident=Array(n).fill(0);for(let [u,v,c]of edges){incident[u]+=c;incident[v]+=c}
 let M=1+Math.max(...d.map((x,i)=>Math.abs(x)+incident[i])),W=[],E=[],ports=Array.from({length:n},()=>[]),base=0,cycles=[],gadget=[];
 for(let v=0;v<n;v++){let m=Math.max(2,deg[v]),ids=[];for(let j=0;j<2*m;j++){ids.push(W.length);W.push(M+(j===(d[v]>=0?1:0)?Math.abs(d[v]):0))}
  cycles.push(ids);base+=M*m-Math.min(0,d[v]);for(let j=0;j<2*m;j++)E.push([ids[j],ids[(j+1)%(2*m)]]);
  for(let j=0;j<m;j++)ports[v].push([ids[2*j],ids[2*j+1]])
 }
 let idx=Array(n).fill(0);for(let [u,v,c,a,b]of edges){let su=ports[u][idx[u]++][a],sv=ports[v][idx[v]++][b],y=W.length,z=y+1;W.push(c,c);base+=c;E.push([su,y],[y,z],[z,sv]);gadget.push({u,v,c,a,b,y,z})}
 return {W,E,base,cycles,gadget};
}
function lift(x,G){let bits=Array(G.W.length).fill(0);for(let v=0;v<x.length;v++)for(let j=x[v];j<G.cycles[v].length;j+=2)bits[G.cycles[v][j]]=1;
 for(let g of G.gadget){let u=x[g.u]===g.a,v=x[g.v]===g.b;if(!u)bits[g.y]=1;else if(!v)bits[g.z]=1}
 return bits
}
function value(x,linear,edges){return linear.reduce((s,a,i)=>s+a*x[i],0)+edges.reduce((s,[i,j,a])=>s+a*x[i]*x[j],0)}
let seed=97863;function rand(){seed=(1664525*seed+1013904223)>>>0;return seed>>>8}
let tests=0,lifts=0;
for(let n=1;n<=3;n++)for(let r=0;r<15;r++){
 let linear=Array.from({length:n},()=>rand()%7-3),edgeArray=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edgeArray.push([i,j,rand()%7-3]);
 let G=build(n,linear,edgeArray),a=Array(G.W.length).fill(0),m=G.W.length;
 for(let [u,v]of G.E){a[u]|=1<<v;a[v]|=1<<u}
 let best=-Infinity,trueQ=-Infinity;
 for(let s=0;s<1<<n;s++){let x=Array.from({length:n},(_,i)=>s>>i&1),b=lift(x,G),w=b.reduce((s,z,i)=>s+z*G.W[i],0),v=value(x,linear,edgeArray);
  if(G.E.some(([i,j])=>b[i]&&b[j])||w!==G.base+v)throw Error("canonical");trueQ=Math.max(trueQ,v);lifts++}
 for(let s=0;s<1<<m;s++){let ok=true,w=0;for(let i=0;i<m;i++)if(s>>i&1){if(s&a[i]){ok=false;break}w+=G.W[i]}if(ok)best=Math.max(best,w)}
 if(best!==G.base+trueQ)throw Error("optimum");if(a.some(x=>{let k=0;while(x){x&=x-1;k++}return k>3}))throw Error("degree");
 tests++
}
console.log("PASS",tests,"full weighted independent-set enumerations;",lifts,"all canonical assignments; maximum degree3");
