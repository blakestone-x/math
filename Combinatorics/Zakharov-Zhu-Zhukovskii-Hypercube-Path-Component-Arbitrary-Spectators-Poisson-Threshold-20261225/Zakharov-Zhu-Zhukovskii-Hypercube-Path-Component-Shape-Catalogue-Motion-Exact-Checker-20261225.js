// Independent finite catalogue and path-motion checks.
// Node.js: node checker.js (no dependencies).
const assert = (condition,message)=>{if(!condition)throw new Error(message)};
const pow2=n=>1<<n;
const popcount=x=>{let c=0;while(x){c+=x&1;x>>>=1}return c};
const edgeKey=(a,b)=>a<b?a+":"+b:b+":"+a;
const edgeSetKey=E=>E.map(([a,b])=>edgeKey(a,b)).sort().join(",");
function perms(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>perms([...a.slice(0,i),...a.slice(i+1)]).map(p=>[x,...p]))}
function shape(E,n){
  if(E.length===0)return {key:"empty",d:0,b:1,m:0};
  let V=[...new Set(E.flat())],vary=V.reduce((a,v)=>a|(v^V[0]),0),dims=[];
  for(let i=0;i<n;i++)if(vary&(1<<i))dims.push(i);
  let d=dims.length,compress=x=>dims.reduce((y,j,i)=>y|(((x>>j)&1)<<i),0),F=E.map(([a,b])=>[compress(a),compress(b)]),base=edgeSetKey(F),best=null,b=0;
  for(let perm of perms(Array.from({length:d},(_,i)=>i))){
    let f=x=>perm.reduce((y,j,i)=>y|(((x>>i)&1)<<j),0);
    for(let t=0;t<pow2(d);t++){
      let k=edgeSetKey(F.map(([u,v])=>[f(u)^t,f(v)^t]));
      if(best===null||k<best)best=k;
      if(k===base)b++;
    }
  }
  return {key:d+"|"+best,d,b,m:E.length};
}
function embeds(edges,n,callback,allStarts=false){
  let v=Math.max(...edges.flat())+1;
  let adj=Array.from({length:v},()=>[]);
  for(let [a,b] of edges){adj[a].push(b);adj[b].push(a)}
  let order=[0],used=new Set([0]);
  for(let i=0;i<order.length;i++)for(let j of adj[order[i]])if(!used.has(j)){used.add(j);order.push(j)}
  assert(order.length===v,"not connected");
  let f=Array(v).fill(-1),placed=new Set();
  function rec(idx){
    if(idx===v){callback(edges.map(([a,b])=>[f[a],f[b]]));return}
    let x=order[idx],q=adj[x].find(y=>f[y]>=0),neigh=adj[x].filter(y=>f[y]>=0);
    for(let j=0;j<n;j++){
      let y=f[q]^(1<<j);
      if(placed.has(y)||!neigh.every(k=>popcount(y^f[k])===1))continue;
      f[x]=y;placed.add(y);rec(idx+1);placed.delete(y);f[x]=-1;
    }
  }
  for(let s=0;s<(allStarts?pow2(n):1);s++){f[0]=s;placed.add(s);rec(1);placed.delete(s);f[0]=-1}
}
function catalog(edges){
  let result=[new Map(),new Map()];
  embeds(edges,edges.length,E=>{
    let F=shape(E,edges.length);result[0].set(F.key,F);
    for(let i=0;i<E.length;i++){let H=shape(E.filter((_,j)=>i!==j),edges.length);result[1].set(H.key,H)}
  });
  return result.map(x=>[...x.values()]);
}
function leaders(R){let d=Math.max(...R.map(x=>x.d));return R.filter(x=>x.d===d)}
function coefficient(R){return leaders(R).reduce((a,x)=>a+1/x.b,0)}
const path=r=>Array.from({length:r},(_,i)=>[i,i+1]);
for(let r=1;r<=5;r++){
  let [F,A]=catalog(path(r));
  assert(leaders(F)[0].d===r&&coefficient(F)===.5,"full path");
  if(r>=3)assert(leaders(A)[0].d===r&&coefficient(A)===(r-2)/2,"almost path");
  if(r===2)assert(leaders(A)[0].d===1&&coefficient(A)===.5,"almost 2-path");
  if(r===1)assert(A[0].m===0,"empty");
  console.log("path",r,leaders(F).map(({d,b,m})=>({d,b,m})),leaders(A).map(({d,b,m})=>({d,b,m})));
}
let C4=[[0,1],[1,2],[2,3],[3,0]];
let [F,A]=catalog(C4);
assert(leaders(F).length===1&&leaders(F)[0].d===2&&leaders(F)[0].b===8,"full square");
assert(leaders(A).length===1&&leaders(A)[0].d===2&&leaders(A)[0].b===2,"almost square");
console.log("square",leaders(F),leaders(A));
function falling(n,d){let z=1;for(let i=0;i<d;i++)z*=n-i;return z}
for(let [name,E,n] of [["path3",path(3),4],["path4",path(4),5],["square",C4,4],["star3",[[0,1],[0,2],[0,3]],4]]){
 let counts=[new Map(),new Map()],seen=[new Set(),new Set()];
 embeds(E,n,P=>{
  let key=edgeSetKey(P);
  if(!seen[0].has(key)){seen[0].add(key);let s=shape(P,n);let q=counts[0].get(s.key)||{count:0,...s};q.count++;counts[0].set(s.key,q)}
  for(let i=0;i<P.length;i++){
   let A=P.filter((_,j)=>j!==i),k=edgeSetKey(A);
   if(!seen[1].has(k)){seen[1].add(k);let s=shape(A,n),q=counts[1].get(s.key)||{count:0,...s};q.count++;counts[1].set(s.key,q)}
  }
 },true);
 for(let role of counts)for(let s of role.values())assert(s.count===pow2(n)*falling(n,s.d)/s.b,"orbit count "+name);
 console.log(name,n,"distinct sets",seen.map(x=>x.size),"orbit types",counts.map(x=>x.size));
}
let tests=0;
for(let r=2;r<=4;r++){
 let d=2*r+1;
 for(let i=0;i<d;i++)for(let target=0;target<pow2(d);target++){
  let mem=Array.from({length:r-1},(_,j)=>j),v=0;
  function step(j){assert(!mem.includes(j),"repeat");mem=[...mem.slice(1),j];v^=1<<j}
  function gadget(j){
   let avoid=new Set([...mem,i,j]),B=Array.from({length:d},(_,z)=>z).filter(z=>!avoid.has(z)).slice(0,r);
   assert(B.length===r,"buffer");
   for(let z of [...B,...(j<0?[]:[j]),...B])step(z);
  }
  if(target===0)gadget(-1);
  else for(let j=0;j<d;j++)if(target&(1<<j))gadget(j);
  assert(v===target,"bad parity");step(i);assert(v===(target^(1<<i)),"bad target edge");
  tests++;
 }
}
console.log("motion tests",tests,"PASS");

function allocate(roles,counts){
  if(roles.length===0)return true;
  const [first,...rest]=roles;
  for(let s of first)if((counts[s]||0)>0){
    let next={...counts,[s]:counts[s]-1};
    if(allocate(rest,next))return true;
  }
  return false;
}
assert(!allocate([["edge"],["edge"]],{edge:1}),"repeated occurrence reused");
assert(allocate([["edge"],["edge"]],{edge:2}),"repeated valid allocation rejected");
assert(allocate([["A","B"],["A"]],{A:1,B:1}),"non-greedy allocation required");
assert(!allocate([["A","B"],["A"]],{A:1,B:0}),"one occurrence assigned twice");
assert(allocate([[],["A"]].slice(1),{A:1}),"free role must be omitted");
console.log("allocation tests 5 PASS");
