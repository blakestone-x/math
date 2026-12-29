// Exact finite certificate. The deductive proof establishes generality.
console.log('32-sheet cover');
{
const Fsq=[[0,1,3,2],[0,4,5,1],[0,2,6,4],[1,5,7,3],[2,3,7,6],[4,6,7,5]];
const Fhex=[[0,1,3,7,6,4],[0,2,6,7,5,1],[0,4,5,7,3,2],[1,5,4,6,2,3]];
const tree=[[0,1],[0,2],[0,4],[1,3],[1,5],[2,6],[3,7]];
const edgeKey=(u,v)=>[Math.min(u,v),Math.max(u,v)].join(",");
const nonTree=[[2,3],[4,5],[4,6],[5,7],[6,7]], volt=new Map(nonTree.map(([u,v],i)=>[edgeKey(u,v),1<<i]));
const V=(u,a)=>32*u+a;
const E=new Set;for(let u=0;u<8;u++)for(let b of [1,2,4]){let v=u^b;if(u<v)for(let a=0;a<32;a++)E.add(edgeKey(V(u,a),V(v,a^(volt.get(edgeKey(u,v))||0))))}
function construct(F){let cycles=[];for(let f of F){let z=0;for(let i=0;i<f.length;i++)z^=volt.get(edgeKey(f[i],f[(i+1)%f.length]))||0;if(z===0)throw "zero face voltage";for(let a=0;a<32;a++)if(a<(a^z)){let aa=a,L=[];for(let q=0;q<2;q++)for(let i=0;i<f.length;i++){L.push(V(f[i],aa));aa^=volt.get(edgeKey(f[i],f[(i+1)%f.length]))||0}if(aa!==a||new Set(L).size!==L.length)throw "non-simple face";cycles.push(L)}}
let facets=Array.from({length:256},()=>[]),edgeFaces=new Map();for(let p=0;p<cycles.length;p++){let L=cycles[p];for(let i=0;i<L.length;i++){let u=L[i],v=L[(i+1)%L.length],e=edgeKey(u,v);if(!E.has(e))throw "false edge";facets[u].push(p);if(!edgeFaces.has(e))edgeFaces.set(e,[]);edgeFaces.get(e).push(p)}}
if(edgeFaces.size!==E.size||facets.some(f=>f.length!==3||new Set(f).size!==3))throw "bad incidence";
let dual=new Map();for(let [e,p] of edgeFaces){if(p.length!==2||p[0]===p[1])throw "bad edge";let q=edgeKey(...p);if(dual.has(q))throw "repeated primal edge";dual.set(q,e)}
let seen=new Set(facets.map(f=>f.join(",")));if(seen.size!==256)throw "duplicate triangle";for(let i=0;i<256;i++)for(let j=i+1;j<256;j++){let share=facets[i].filter(v=>facets[j].includes(v)).length;if((share===2)!==E.has(edgeKey(i,j))||share>2)throw ["bad dual",i,j,share]}
for(let p=0;p<cycles.length;p++){let L=new Map();for(let f of facets)if(f.includes(p)){let [u,v]=f.filter(x=>x!==p);if(!L.has(u))L.set(u,[]);if(!L.has(v))L.set(v,[]);L.get(u).push(v);L.get(v).push(u)}if([...L.values()].some(q=>q.length!==2||q[0]===q[1]))throw "bad link degrees";let Q=[[...L.keys()][0]],S=new Set(Q);for(let u of Q)for(let v of L.get(u))if(!S.has(v)){S.add(v);Q.push(v)}if(S.size!==L.size)throw "disconnected link"}
return {V:cycles.length,E:dual.size,F:facets.length,chi:cycles.length-dual.size+facets.length,links:cycles.map(x=>x.length).reduce((o,x)=>(o[x]=(o[x]||0)+1,o),{})}}
console.log(construct(Fsq),construct(Fhex));
}
console.log('16-sheet cover');
{
const Fsq=[[0,1,3,2],[0,4,5,1],[0,2,6,4],[1,5,7,3],[2,3,7,6],[4,6,7,5]];
const Fhex=[[0,1,3,7,6,4],[0,2,6,7,5,1],[0,4,5,7,3,2],[1,5,4,6,2,3]];
const tree=[[0,1],[0,2],[0,4],[1,3],[1,5],[2,6],[3,7]];
const edgeKey=(u,v)=>[Math.min(u,v),Math.max(u,v)].join(",");
const nonTree=[[2,3],[4,5],[4,6],[5,7],[6,7]], volt=new Map(nonTree.map(([u,v],i)=>[edgeKey(u,v),[6,1,2,4,8][i]]));
const V=(u,a)=>16*u+a;
const E=new Set;for(let u=0;u<8;u++)for(let b of [1,2,4]){let v=u^b;if(u<v)for(let a=0;a<16;a++)E.add(edgeKey(V(u,a),V(v,a^(volt.get(edgeKey(u,v))||0))))}
function construct(F){let cycles=[];for(let f of F){let z=0;for(let i=0;i<f.length;i++)z^=volt.get(edgeKey(f[i],f[(i+1)%f.length]))||0;if(z===0)throw "zero face voltage";for(let a=0;a<16;a++)if(a<(a^z)){let aa=a,L=[];for(let q=0;q<2;q++)for(let i=0;i<f.length;i++){L.push(V(f[i],aa));aa^=volt.get(edgeKey(f[i],f[(i+1)%f.length]))||0}if(aa!==a||new Set(L).size!==L.length)throw "non-simple face";cycles.push(L)}}
let facets=Array.from({length:128},()=>[]),edgeFaces=new Map();for(let p=0;p<cycles.length;p++){let L=cycles[p];for(let i=0;i<L.length;i++){let u=L[i],v=L[(i+1)%L.length],e=edgeKey(u,v);if(!E.has(e))throw "false edge";facets[u].push(p);if(!edgeFaces.has(e))edgeFaces.set(e,[]);edgeFaces.get(e).push(p)}}
if(edgeFaces.size!==E.size||facets.some(f=>f.length!==3||new Set(f).size!==3))throw "bad incidence";
let dual=new Map();for(let [e,p] of edgeFaces){if(p.length!==2||p[0]===p[1])throw "bad edge";let q=edgeKey(...p);if(dual.has(q))throw "repeated primal edge";dual.set(q,e)}
let seen=new Set(facets.map(f=>f.join(",")));if(seen.size!==128)throw "duplicate triangle";for(let i=0;i<128;i++)for(let j=i+1;j<128;j++){let share=facets[i].filter(v=>facets[j].includes(v)).length;if((share===2)!==E.has(edgeKey(i,j))||share>2)throw ["bad dual",i,j,share]}
for(let p=0;p<cycles.length;p++){let L=new Map();for(let f of facets)if(f.includes(p)){let [u,v]=f.filter(x=>x!==p);if(!L.has(u))L.set(u,[]);if(!L.has(v))L.set(v,[]);L.get(u).push(v);L.get(v).push(u)}if([...L.values()].some(q=>q.length!==2||q[0]===q[1]))throw "bad link degrees";let Q=[[...L.keys()][0]],S=new Set(Q);for(let u of Q)for(let v of L.get(u))if(!S.has(v)){S.add(v);Q.push(v)}if(S.size!==L.size)throw "disconnected link"}
return {V:cycles.length,E:dual.size,F:facets.length,chi:cycles.length-dual.size+facets.length,links:cycles.map(x=>x.length).reduce((o,x)=>(o[x]=(o[x]||0)+1,o),{})}}
console.log(construct(Fsq),construct(Fhex));
}
