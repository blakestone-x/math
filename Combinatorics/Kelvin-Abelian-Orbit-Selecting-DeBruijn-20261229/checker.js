let count=0,edgeCount=0,windowCount=0,defects=0;
const assert=x=>{if(!x)throw Error("assert")};
const combos=(size,n)=>{let arr=[[]];for(let i=0;i<n;i++)arr=arr.flatMap(a=>Array.from({length:size},(_,j)=>[...a,j]));return arr};
const key=a=>a.join(",");
for(let dims of [[2],[3],[4],[5],[6],[2,2],[2,4],[3,3]]){
 const H=combos(0,0); // replaced by group vectors
 let G=[[]];for(let d of dims)G=G.flatMap(a=>Array.from({length:d},(_,j)=>[...a,j]));
 const lookup=new Map(G.map((v,i)=>[key(v),i]));const add=(a,b)=>lookup.get(key(G[a].map((v,j)=>(v+G[b][j])%dims[j])));
 const all=G.map((_,i)=>i);
 function span(xs){let A=new Set([0]);for(let x of xs){let old=[...A],k=x;while(k){for(let y of old)A.add(add(y,k));k=add(k,x)}}return [...A].sort((a,b)=>a-b)}
 let sub=new Map();for(let x of all)for(let y of all){let a=span([x,y]);sub.set(key(a),a)}let subgroups=[...sub.values()];
 for(let extra of [[],[[0]],...subgroups.map(K=>[K]),...subgroups.slice(0,4).flatMap(K=>subgroups.slice(0,4).map(J=>[K,J]))]){
  const Klist=[[0],...extra];let A=[],acts=G.map(()=>[]);
  for(let K of Klist){
   let reps=[],cl=new Map();for(let x of all)if(!cl.has(x)){let c=A.length+reps.length;reps.push(x);for(let h of K)cl.set(add(x,h),c)}
   for(let x of reps){A.push({K,x});for(let g of all)acts[g].push(cl.get(add(g,x)))}
  }
  for(let n=2;n<=4;n++){
   if(A.length**n>35000)continue;
   const S=span(Klist.flat()),Qsize=G.length/S.length;let Qcl=new Map();let Qrep=[];for(let g of all)if(!Qcl.has(g)){let c=Qrep.length;Qrep.push(g);for(let h of S)Qcl.set(add(g,h),c)}
   const shift=(w,g)=>w.map(x=>acts[g][x]);const cmp=(a,b)=>{for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0};
   const canon=w=>all.map(g=>shift(w,g)).sort(cmp)[0];
   const vKey=w=>key(canon(w));let edges=[], seen=new Set(), volt=0;
   for(let w of combos(A.length,n)){if(all.slice(1).some(g=>cmp(shift(w,g),w)===0))continue;let id=key(canon(w));if(seen.has(id))continue;seen.add(id);
    const x=A[w[0]].x,y=A[w[1]].x;let minusx=all.find(g=>add(x,g)===0);let v=add(y,minusx);volt=add(volt,v);edges.push({w,from:vKey(w.slice(0,-1)),to:vKey(w.slice(1)),v});
   }
   assert(edges.length%Qsize**(n-1)===0);
   let hist=Array(Qsize).fill(0);for(let e of edges)hist[Qcl.get(e.v)]++;assert(hist.every(x=>x===hist[0]));
   // The actual obstruction is exact aggregate voltage in Q.
   let bad=Qcl.get(volt)!==0; if(n>=3)assert(!bad);
   let total=edges.length;if(bad){let i=edges.findIndex(e=>e.from===e.to&&Qcl.get(e.v)===Qcl.get(volt)&&A[e.w[0]].K.length===1);assert(i>=0);edges.splice(i,1);defects++}
   let out=new Map();for(let [i,e] of edges.entries()){if(!out.has(e.from))out.set(e.from,[]);out.get(e.from).push(i)}
   const start=vKey(Array(n-1).fill(0)),stack=[[start,-1]],route=[];
   while(stack.length){let [v,e]=stack[stack.length-1],a=out.get(v);if(a?.length){let i=a.pop();stack.push([edges[i].to,i])}else{stack.pop();if(e>=0)route.push(e)}}route.reverse();assert(route.length===edges.length);
   // DP of possible actual lifted prefix states. On each step retain predecessor.
   const initial=Array(n-1).fill(0);let states=new Map([[key(initial),initial]]),records=[];
   for(let i of route){let e=edges[i],next=new Map(),record=new Map();for(let g of all){let w=shift(e.w,g),u=key(w.slice(0,-1)),v=key(w.slice(1));if(states.has(u)&&!next.has(v)){next.set(v,w.slice(1));record.set(v,[u,w[0]])}}assert(next.size>0);records.push(record);states=next}
   assert(states.has(key(initial)));let at=key(initial),word=[];
   for(let i=records.length-1;i>=0;i--){let [prev,letter]=records[i].get(at);word.push(letter);at=prev}word.reverse();assert(at===key(initial));
   let W=new Set();for(let i=0;i<word.length;i++){let w=Array.from({length:n},(_,j)=>word[(i+j)%word.length]);assert(!all.slice(1).some(g=>cmp(shift(w,g),w)===0));let id=key(canon(w));assert(!W.has(id));W.add(id)}assert(W.size===total-(bad?1:0));
   count++;edgeCount+=total;windowCount+=word.length;
  }
 }
}
console.log({count,edgeCount,windowCount,defects});
