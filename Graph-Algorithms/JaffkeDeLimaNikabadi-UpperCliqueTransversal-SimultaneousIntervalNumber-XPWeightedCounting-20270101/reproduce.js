// Exact finite diagnostic for the simultaneous-interval UCT reduction.
// Node.js or V8. Geometry and maximal cliques use reduced multiplicities
// solely to check the representation; threshold algebra is checked separately.
function assert(ok,msg){if(!ok)throw Error(msg);}
function relationFeasible(R,a,b){
 const L=R.filter(([x,y])=>x>=a&&y<=b);
 return L.some(([x,y])=>x===a)&&L.some(([x,y])=>y===b);
}
function build(p,edgeLists){
 const anchors=[],relations=[];
 const A=(name,N)=>{const o={name,N,group:-1};anchors.push(o);return o;};
 const E=[];
 for(let i=0;i<p;i++)for(let j=i+1;j<p;j++){let e=edgeLists[E.length].slice();if(e.length===1)e.push(e[0]);E.push({i,j,e,a:A('E'+i+j,e.length-1)});}
 const X=Array.from({length:p},(_,i)=>A('X'+i,1)),Y=Array.from({length:p},(_,i)=>A('Y'+i,1));
 const R=(a,b,pairs)=>relations.push({a,b,pairs,group:-1});
 for(const {i,j,e,a} of E){R(a,X[i],e.map((x,k)=>[k,x[0]]));R(a,Y[i],e.map((x,k)=>[k,1-x[0]]));R(a,X[j],e.map((x,k)=>[k,x[1]]));R(a,Y[j],e.map((x,k)=>[k,1-x[1]]));}
 for(let i=0;i<p;i++)R(X[i],Y[i],[[0,1],[1,0]]);
 return {anchors,relations,E,X,Y};
}
// actual graph adjacency from open intervals & label intersection; expected
// maximal cliques independently generated using explicit group/side metadata.
function checkGraph(p,edgeLists){
 const M=2,P=2,{anchors,relations}=build(p,edgeLists);
 let base=0,lab=0;const W=[],expected=[];
 const label=()=>++lab, newV=(l,r,L)=>{assert(l<r,'interval');W.push({l,r,L:new Set(L)});return W.length-1;};
 const groups=[];
 function group(pairs,ls,rs){let o={G:label(),ids:[]};for(let [a,b] of pairs)o.ids.push(newV(ls+1000*a+500,rs+1000*b+500,[o.G]));groups.push(o);return o;}
 for(const a of anchors){a.L=base;base+=1000*(a.N+3);a.R=base;base+=1000*(a.N+3);a.g=group(Array.from({length:a.N+1},(_,i)=>[i,i]),a.L,a.R);}
 for(const r of relations)r.g=group(r.pairs,r.a.R,r.b.L);
 function addLabel(g,L){for(const id of g.ids)W[id].L.add(L);}
 const clique=(ids)=>expected.push(ids.slice().sort((a,b)=>a-b).join(','));
 const active=(g,x)=>g.ids.filter(i=>W[i].l<x&&x<W[i].r);
 function reward(g,loc,N){
  const a=label();addLabel(g,a);
  for(let p=1;p<=N;p++)for(let m=0;m<M;m++){
   const x=loc+1000*p, id=newV(x-100+30*m,x-80+30*m,[a]);
   clique([id,...active(g,x)]);
  }
 }
 function compare(pre,suf,loc,N){
  const c=label(),f=label();addLabel(pre,c);addLabel(suf,c);
  for(let p=1;p<=N;p++){
   const x=loc+1000*p, id=newV(x-120,x+120,[c,f]);
   const ns=[...active(pre,x),...active(suf,x)];assert(ns.length>0,'empty constraint');
   clique([id,...ns]);
   for(let j=0;j<P;j++){const k=newV(x-80+30*j,x-70+30*j,[f]);clique([id,k]);}
  }
  reward(pre,loc,N);reward(suf,loc,N);
 }
 for(const a of anchors){reward(a.g,a.L,a.N);reward(a.g,a.R,a.N);}
 for(const r of relations){compare(r.a.g,r.g,r.a.R,r.a.N);compare(r.g,r.b.g,r.b.L,r.b.N);}
 for(const g of groups){
  const x=(Math.max(...g.ids.map(i=>W[i].l))+Math.min(...g.ids.map(i=>W[i].r)))/2;
  assert(g.ids.every(i=>W[i].l<x-3&&W[i].r>x+3),'group interior');
  const f=label(),z=newV(x-3,x+3,[g.G,f]);clique([z,...g.ids]);
  for(let j=0;j<P;j++){const v=newV(x-2+j,x-1.5+j,[f]);clique([z,v]);}
 }
 // Bron-Kerbosch with pivot, independent of expected list.
 const N=W.length, adj=Array.from({length:N},()=>new Set());
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){
  const a=W[i],b=W[j];
  if(a.l<b.r&&b.l<a.r&&[...a.L].some(x=>b.L.has(x))){adj[i].add(j);adj[j].add(i);}
 }
 const actual=[];
 function bk(R,P,X){
  if(!P.size&&!X.size){actual.push(R.slice().sort((a,b)=>a-b).join(','));return;}
  let u=-1,score=-1;for(const v of [...P,...X]){let s=0;for(const x of P)if(adj[v].has(x))s++;if(s>score){u=v;score=s;}}
  for(const v of [...P])if(u<0||!adj[u].has(v)){
   bk([...R,v],new Set([...P].filter(x=>adj[v].has(x))),new Set([...X].filter(x=>adj[v].has(x))));
   P.delete(v);X.add(v);
  }
 }
 bk([],new Set(W.map((_,i)=>i)),new Set());
 assert(new Set(expected).size===expected.length,'duplicate expected clique');
 assert(actual.sort().join(';')===expected.sort().join(';'),'maximal clique mismatch');
 return [N,actual.length,lab];
}
let graphCount=0,cliqueCount=0,vertices=0,maxLabels=0;
const all=[[0,0],[0,1],[1,0],[1,1]];
for(let mask=1;mask<16;mask++){const e=all.filter((_,i)=>mask>>i&1),[n,m,l]=checkGraph(2,[e]);graphCount++;vertices+=n;cliqueCount+=m;maxLabels=Math.max(maxLabels,l);}
for(const masks of [[1,2,4],[15,15,15],[3,6,9],[5,10,12]]){
 const [n,m,l]=checkGraph(3,masks.map(mask=>all.filter((_,i)=>mask>>i&1)));graphCount++;vertices+=n;cliqueCount+=m;maxLabels=Math.max(maxLabels,l);
}
// Exact abstract reverse: all 2x2 nonempty pair graphs on three colors.
// Each independently checked using relation feasibility, not equality of a
// single selected edge. Complement relation forces Y=1-X by its extrema.
let instances=0,states=0,yesCount=0,splitFalsePositives=0;
for(let m1=1;m1<16;m1++)for(let m2=1;m2<16;m2++)for(let m3=1;m3<16;m3++){
 const lists=[m1,m2,m3].map(m=>all.filter((_,i)=>m>>i&1)),B=build(3,lists);
 let expected=false,got=false;
 for(let bits=0;bits<8;bits++){
  const x=[bits&1,(bits>>1)&1,(bits>>2)&1];
  if(B.E.every(e=>e.e.some(([a,b])=>a===x[e.i]&&b===x[e.j])))expected=true;
  for(let i=0;i<2;i++)assert(relationFeasible([[0,1],[1,0]],i,1-i)&&!relationFeasible([[0,1],[1,0]],i,i),'complement');
  let possible=true;
  for(const e of B.E){
   let good=false;
   for(let a=0;a<e.e.length;a++){
    states++;
    const relevant=B.relations.filter(r=>r.a===e.a),values=new Map([...B.X.map((o,j)=>[o,x[j]]),...B.Y.map((o,j)=>[o,1-x[j]])]);
    const ok=relevant.every(r=>relationFeasible(r.pairs,a,values.get(r.b)));
    assert(ok===(e.e[a][0]===x[e.i]&&e.e[a][1]===x[e.j]),'functional complement mismatch');
    good ||= ok;
   }
   possible &&=good;
  }
  got ||=possible;
 }
 assert(got===expected,'source clique mismatch');instances++;yesCount+=+got;
}
for(let m=1;m<16;m++){
 const R=all.filter((_,i)=>m>>i&1);
 for(const [a,b] of all)if(relationFeasible(R,a,b)&&!R.some(x=>x[0]===a&&x[1]===b))splitFalsePositives++;
}
assert(splitFalsePositives>0,'diagnostic did not exercise split barrier');
console.log(JSON.stringify({PASS:true,actualRepresentationGraphs:graphCount,vertices,cliques:cliqueCount,maxLabels,threeColorInstances:instances,edgeAnchorChecks:states,yesCount,splitFalsePositives}));
