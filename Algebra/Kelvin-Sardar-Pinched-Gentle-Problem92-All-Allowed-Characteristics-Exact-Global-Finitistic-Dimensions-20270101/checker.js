// Exact finite relation-state diagnostic for the two pinched-loop examples.
// Heights are infinity iff a directed cycle is reachable; otherwise longest walk.
function example(hasA,char2){
 const arrows=[{n:'c',s:'v',t:'v',out:-1,inc:1},{n:'b',s:'v',t:'w',out:1,inc:0}];
 if(hasA)arrows.push({n:'a',s:'u',t:'v',out:0,inc:-1});
 const rel=new Set(hasA?['cc','ab']:['cc']);
 const name=s=>char2?'z':s===1?'p':'m';
 const graph={};for(const a of arrows)graph[a.n]=[];
 for(const s of char2?[1]:[1,-1])graph[name(s)]=[];
 for(const a of arrows)if(a.t==='v')graph[a.n].push(name(a.inc));
 for(const b of arrows)if(b.s==='v')graph[name(b.out)].push(b.n);
 function height(v,active){
  if(active.has(v))return Infinity;
  let next=new Set(active);next.add(v);
  let h=0;for(const w of graph[v])h=Math.max(h,1+height(w,next));return h;
 }
 const h=Object.fromEntries(Object.keys(graph).map(v=>[v,height(v,new Set())]));
 const H=Math.max(0,...Object.values(h).filter(Number.isFinite));
 const E=char2&&arrows.some(b=>b.s==='v'&&h[b.n]===H&&arrows.some(a=>a.t==='v'&&rel.has(a.n+b.n)));
 const global=Object.values(h).some(x=>x===Infinity)?'infinite':H+1;
 const fin=H+1+(E?1:0);
 return {hasA,char2,graph,heights:Object.fromEntries(Object.entries(h).map(([k,v])=>[k,v===Infinity?'infinite':v])),H,E,global,fin};
}
for(const [a,c,g,f] of [[true,true,'infinite',2],[false,true,'infinite',1],[true,false,5,5],[false,false,4,4]]){
 const x=example(a,c);if(x.global!==g||x.fin!==f)throw Error(JSON.stringify(x));console.log(JSON.stringify(x));
}
console.log('PASS four exact graph examples');
