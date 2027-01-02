// Standalone Node.js exact diagnostic for the explicit anchor and 4-port reduction.
const assert=require('node:assert/strict');
const tri=[[0,1,2],[2,3,4],[4,5,6],[6,7,8],[0,4,7],[2,5,7],[3,5,8],[1,3,6]];
const key=(a,b)=>[Math.min(a,b),Math.max(a,b)].join(',');
const edges=tri.flatMap(t=>[[t[0],t[1]],[t[0],t[2]],[t[1],t[2]]].map(e=>key(...e)));
assert.equal(new Set(edges).size,24);
const em=new Map(edges.map((e,i)=>[e,1<<i])), ts=[];
for(let a=0;a<9;a++)for(let b=a+1;b<9;b++)for(let c=b+1;c<9;c++){
 const ks=[key(a,b),key(a,c),key(b,c)];
 if(ks.every(k=>em.has(k)))ts.push({v:[a,b,c],m:ks.reduce((x,k)=>x|em.get(k),0)});
}
assert.equal(ts.length,23);
let covers=0,cover;
function rec(mask, chosen){
 if(!mask){covers++;cover=chosen;return}
 let bit=mask&-mask;
 for(let t of ts)if((t.m&bit)&&(mask&t.m)===t.m)rec(mask^t.m,[...chosen,t.v]);
}
rec((1<<24)-1,[]);assert.equal(covers,1);
function cycleChain(tlist){
 const p=Array.from({length:9},(_,i)=>i);
 function f(a){while(p[a]!==a)a=p[a];return a}
 for(let t of tlist){
  const roots=t.map(f);if(new Set(roots).size!==3)return false;
  p[roots[0]]=p[roots[2]];p[roots[1]]=p[roots[2]];
 }
 return p.every((_,i)=>f(i)===f(0));
}
let count=0;
for(let m=0;m<256;m++){
 const a=cover.filter((_,i)=>(m>>i)&1), b=cover.filter((_,i)=>!((m>>i)&1));
 if(a.length===4&&cycleChain(a)&&cycleChain(b))count++;
}
assert.equal(count,2);
let patterns=0, graphChecks=0;
function construct(n,clauses){
 const cent=[], anc=[], occ=Array.from({length:n+1},()=>[[],[]]);
 function center(kind){cent.push({kind,inc:[]});return cent.length-1}
 function anchor(c,d,j,k){const a=anc.length;anc.push({c,d,j,k});cent[c].inc.push([a,0]);cent[d].inc.push([a,1]);}
 for(let dup=0;dup<2;dup++)for(let neg=0;neg<2;neg++)for(let clause of clauses){
  const c=center('clause');
  for(let v of [...clause,n])occ[v][neg].push(c);
 }
 for(let v=0;v<=n;v++){
  const d=occ[v][0].length;
  assert(d>=2&&occ[v][1].length===d);
  const C=Array.from({length:2*d},()=>center('variable'));
  for(let i=0;i<2*d;i++)anchor(C[i],C[(i+1)%(2*d)],0,1);
  for(let i=0;i<d;i++){
   anchor(C[i],C[i+d],1,0);
   anchor(C[i],occ[v][0][i],0,null);
   anchor(C[i+d],occ[v][1][i],1,null);
  }
 }
 const sym=(c,j)=>cent[c].kind==='clause'?'R':c+':'+j;
 for(let a of anc)a.labels=[sym(a.c,a.j),sym(a.d,a.k)];
 const con=new Map();
 for(let c of cent){
  assert.equal(c.inc.length,4);
  const S=[...new Set(c.inc.flatMap(([a])=>anc[a].labels))];
  for(let x of S)if(x!=='R'){
   if(!con.has(x))con.set(x,new Set());
   for(let y of S)if(y!==x&&y!=='R')con.get(x).add(y);
  }
 }
 let col=new Map([['R',22]]);
 for(let [x,N] of con){
  assert(N.size<=21);
  let j=0;const used=new Set([...N].map(y=>col.get(y)));
  while(used.has(j))j++;assert(j<22);col.set(x,j);
 }
 for(let a of anc){
  a.roots=a.labels.map(x=>col.get(x));assert.notEqual(a.roots[0],a.roots[1]);
 }
 for(let c of cent){
  let accepted=[];
  for(let mask=0;mask<16;mask++){
   if(c.kind==='variable'){
    const pat=c.inc.reduce((a,[ind,e],i)=>a|((e?anc[ind].k:anc[ind].j)<<i),0);
    if(mask===pat||mask===(pat^15))accepted.push(mask);
   }else if(mask.toString(2).replace(/0/g,'').length===2)accepted.push(mask);
  }
  // Independently enumerate both selected roots and all edge colors.
  let got=new Set();
  for(let mask=0;mask<16;mask++)for(let choices=0;choices<16;choices++){
   let P=[[],[]];
   for(let i=0;i<4;i++)P[(mask>>i)&1].push(anc[c.inc[i][0]].roots[(choices>>i)&1]);
   if(P.every(l=>l.length===2&&l[0]===l[1]))got.add(mask);
   patterns++;
  }
  assert.deepEqual([...got].sort((a,b)=>a-b),accepted.sort((a,b)=>a-b));
 }
 // Independently recover all internal variable components and their template flip.
 const varAdj=cent.map(()=>[]);
 for(let a of anc)if(cent[a.c].kind==='variable'&&cent[a.d].kind==='variable'){
  assert.notEqual(a.j,a.k);varAdj[a.c].push(a.d);varAdj[a.d].push(a.c);
 }
 let comp=new Map(), nv=0;
 for(let i=0;i<cent.length;i++)if(cent[i].kind==='variable'&&!comp.has(i)){
  const Q=[i];comp.set(i,nv++);
  while(Q.length)for(let u of varAdj[Q.pop()])if(!comp.has(u)){comp.set(u,comp.size?nv-1:0);Q.push(u)}
 }
 assert.equal(nv,n+1);
 let incoming=0,expected=0;
 for(let m=0;m<(1<<n);m++)if(clauses.every(c=>c.reduce((z,v)=>z+((m>>v)&1),0)===1))expected++;
 for(let m=0;m<(1<<nv);m++){
  let vals=anc.map(a=>{
   const x=((m>>comp.get(a.c))&1)^a.j;
   const y=1-x;
   if(cent[a.d].kind==='variable')assert.equal(y,((m>>comp.get(a.d))&1)^a.k);
   return [x,y];
  });
  if(cent.some(c=>c.kind==='clause'&&c.inc.reduce((z,[a,e])=>z+vals[a][e],0)!==2))continue;
  incoming++;
  // Every color is a disjoint external set of four-cycles attached at roots.
  const rootColor=anc.map((a,i)=>vals[i][0]);
  for(let j=0;j<2;j++){
   let seen=new Set();
   for(let c of cent){
    const pair=c.inc.filter(([a,e])=>vals[a][e]===j);
    assert.equal(pair.length,2);
    for(let [a] of pair){assert(!seen.has(a));seen.add(a)}
    const R=pair.map(([a,e])=>anc[a].roots[e]);assert.equal(R[0],R[1]);
   }
   assert.equal(seen.size,anc.length);
  }
  graphChecks++;
 }
 assert.equal(incoming,2*expected);
 return [cent.length,anc.length,incoming,expected];
}
const all=[];
all.push(construct(3,[[0,1,2]]));
all.push(construct(4,[[0,1,2],[0,1,3]]));
all.push(construct(4,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]]));
all.push(construct(5,[[0,1,2],[1,3,4],[0,2,4]]));
all.push(construct(6,[[0,1,2],[3,4,5],[0,3,4],[1,4,5]]));
console.log('PASS H0 triangles=23, unique exact cover, labeled partitions=2; local patterns='+patterns+'; external color decompositions='+graphChecks+'; [centers,anchors,lifts,source]='+JSON.stringify(all));
