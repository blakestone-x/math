// Independent exact series-class diagnostic; Node.js.
let seed=431;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}let nextV=0,nextE=0;function edge(x,y,c){return {x,y,c,id:nextE++}}
function K4(){let v=nextV;nextV+=4;return [[0,1,0],[2,3,0],[0,2,1],[1,3,1],[0,3,2],[1,2,2]].map(([x,y,c])=>edge(v+x,v+y,c))}
function join(parts){let c=rnd(3),ports=parts.map(p=>p.filter(e=>e.c===c)[rnd(p.filter(e=>e.c===c).length)]);return [...parts.flatMap((p,i)=>p.filter(e=>e.id!==ports[i].id)),...ports.map((e,i)=>edge(e.y,ports[(i+1)%ports.length].x,c))]}
function comps(E,V,skip){let adj=new Map(V.map(v=>[v,[]]));for(let e of E)if(!skip.has(e.id)){adj.get(e.x).push(e.y);adj.get(e.y).push(e.x)}let seen=new Set,R=[];for(let v of V)if(!seen.has(v)){let Q=[v];seen.add(v);for(let x of Q)for(let y of adj.get(x))if(!seen.has(y)){seen.add(y);Q.push(y)}R.push(Q)}return R}
function classOf(E,V){for(let i=0;i<E.length;i++){let C=[E[i]];for(let j=i+1;j<E.length;j++)if(comps(E,V,new Set([E[i].id,E[j].id])).length>1)C.push(E[j]);if(C.length>1)return C}return null}
let fixtures=0,splits=0,classEdges=0,marks=0,checks=0,allMatch=0,pieces=0;
function solve(E,old=new Set){let V=[...new Set(E.flatMap(e=>[e.x,e.y]))],C=classOf(E,V);
 for(let u of old)for(let e of E)if(e.id!==u){checks++;if(comps(E,V,new Set([u,e.id])).length!==1)throw Error("old not protected")}
 if(!C){pieces++;return 1}
 splits++;classEdges+=C.length;let cut=new Set(C.map(e=>e.id)),R=comps(E,V,cut);if(R.length!==C.length)throw Error("quotient length");let t=0;
 for(let Q of R){let U=new Set(Q),inc=C.filter(e=>U.has(e.x)!==U.has(e.y));if(inc.length!==2||inc[0].c!==inc[1].c)throw Error("incident");let [a,b]=inc.map(e=>U.has(e.x)?e.x:e.y);if(a===b)throw Error("same endpoint");let F=E.filter(e=>!cut.has(e.id)&&U.has(e.x)&&U.has(e.y)),g=edge(a,b,inc[0].c);F.push(g);let O=new Set(F.filter(e=>old.has(e.id)).map(e=>e.id));O.add(g.id);marks++;t+=solve(F,O)}
 return t;
}
for(let trial=0;trial<180;trial++){nextV=0;nextE=0;let pool=Array.from({length:2+rnd(7)},K4);while(pool.length>1){let k=Math.min(pool.length,2+rnd(3)),P=[];for(let i=0;i<k;i++)P.push(pool.splice(rnd(pool.length),1)[0]);pool.push(join(P))}let E=pool[0],t=solve(E);let V=[...new Set(E.flatMap(e=>[e.x,e.y]))],adj=new Map(V.map(v=>[v,[]]));E.forEach(e=>{adj.get(e.x).push([e.y,e.id]);adj.get(e.y).push([e.x,e.id])});let used=new Set,M=new Set,mu=0;function rec(){let v=V.find(v=>!used.has(v));if(v===undefined){allMatch++;mu=Math.max(mu,comps(E,V,M).length);return}used.add(v);for(let [w,id] of adj.get(v))if(!used.has(w)){used.add(w);M.add(id);rec();M.delete(id);used.delete(w)}used.delete(v)}rec();if(t-1>3*(mu-1))throw Error("t bound");fixtures++}
console.log({fixtures,splits,classEdges,marks,checks,allMatch,pieces})
