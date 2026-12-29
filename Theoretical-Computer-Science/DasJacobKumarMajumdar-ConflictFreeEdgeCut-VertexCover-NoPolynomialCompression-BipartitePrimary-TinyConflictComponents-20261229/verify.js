// Exact finite sanity. All primary edges and all conflict pairs are explicit.
function build(n,F){
 let N=n+2,s=n,t=n+1,es=[],cs=[];
 function E(u,v){es.push([u,v]);return es.length-1}
 function C(a,b){cs.push([a,b])}
 function helper(x){let w=N++,a=E(s,w),b=E(t,w);C(a,b);return {a,b,c:x===undefined?null:E(x,w)}}
 for(let x=0;x<n;x++){let a=helper(x),b=helper(x);C(a.c,b.c)}
 for(const clause of F){
  let y=Array.from({length:clause.length+1},()=>helper());
  for(let j=0;j<clause.length;j++){let L=clause[j],z=helper(Math.abs(L)-1);C(y[j].a,z.c);C(y[j+1].b,L>0?z.b:z.a)}
  let h=helper(),k=helper();C(y[0].b,h.a);C(y[0].b,h.b);C(y[y.length-1].a,k.a);C(y[y.length-1].a,k.b)
 }
 return {N,s,t,es,cs}}
function sat(n,F){for(let mask=0;mask<1<<n;mask++)if(F.every(cl=>cl.some(L=>Boolean(mask&(1<<(Math.abs(L)-1)))===(L>0))))return true;return false}
let cases=0,cuts=0,types={};
for(let n of [1,2]){
 let L=Array.from({length:n},(_,i)=>i+1).flatMap(x=>[x,-x]);
 let clauses=L.map(v=>[v]);for(const a of L)for(const b of L)clauses.push([a,b]);
 const forms=clauses.map(c=>[c]);for(const a of L)for(const b of L)forms.push([[a],[b]]);
 for(const F of forms){
  let {N,s,es,cs}=build(n,F),adj=Array.from({length:es.length},()=>[]);
  for(const [a,b]of cs){adj[a].push(b);adj[b].push(a)}
  let seen=new Set();for(let q=0;q<es.length;q++)if(!seen.has(q)){
   let list=[q];seen.add(q);for(let i=0;i<list.length;i++)for(const b of adj[list[i]])if(!seen.has(b)){seen.add(b);list.push(b)}
   let sig=list.map(v=>adj[v].length).sort().join(",");
   if(!["1,1","1,1,2,2,2","1,2,2,2,3","1,2,2,2,2,3"].includes(sig))throw Error("component "+sig);
   types[sig]=(types[sig]||0)+1;
  }
  let found=false;for(let mask=1;mask<1<<N;mask++){
   if(mask>>s&1)continue;
   let cross=es.map(([u,v])=>((mask>>u)^(mask>>v))&1);
   if(cs.every(([a,b])=>!cross[a]||!cross[b]))found=true;cuts++
  }
  if(found!==sat(n,F))throw Error("equivalence");cases++;
 }
}
console.log(JSON.stringify({cases,cuts,types}));

