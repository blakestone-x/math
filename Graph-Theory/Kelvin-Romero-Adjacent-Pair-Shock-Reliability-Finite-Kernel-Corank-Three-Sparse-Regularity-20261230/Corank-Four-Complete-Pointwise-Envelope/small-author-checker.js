// Exact all-labelled corank-four comparison for n=5,6.
// Every good shock union has at most four physical edges. For each deletion
// union U, enumerate every subset of shocks supported on U; retain exactly
// those with union U. Connectivity tests are integer bitmask reachability.
function run(n){
 const m=n+3,all=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)all.push([u,v]);
 function calc(E){
  const q=Array(7).fill(0),d=Array(n).fill(0);q[0]=1;
  for(const [u,v] of E){d[u]++;d[v]++}
  const N=d.reduce((s,x)=>s+x*(x-1)/2,0);
  const A=Array.from({length:m},()=>Array(m).fill(false));
  for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)A[i][j]=A[j][i]=E[i].some(z=>E[j].includes(z));
  function conn(U){let mask=1,old=-1;while(mask!==old){old=mask;for(let i=0;i<m;i++)if(!U.includes(i)){let [u,v]=E[i];if(mask&(1<<u|1<<v))mask|=1<<u|1<<v}}return mask===(1<<n)-1}
  if(!conn([]))return null;
  function test(U){
   if(!conn(U))return;
   const pairs=[],deg=Array(U.length).fill(0);
   for(let i=0;i<U.length;i++)for(let j=i+1;j<U.length;j++)if(A[U[i]][U[j]]){deg[i]++;deg[j]++;pairs.push(1<<i|1<<j)}
   if(deg.some(x=>!x))return;
   for(let b=1;b<(1<<pairs.length);b++){let mask=0,s=0;for(let i=0;i<pairs.length;i++)if(b>>i&1){mask|=pairs[i];s++}if(mask===(1<<U.length)-1)q[s]++}
  }
  function rec(U,j){if(U.length>=2)test(U);if(U.length===4)return;for(let i=j;i<m;i++)rec([...U,i],i+1)}rec([],0);
  while(q.at(-1)===0)q.pop();return {N,q,d};
 }
 const target=n===5?all.filter(([i,j])=>!(i===0&&j===1||i===2&&j===3)):all.filter(([i,j])=>i<3&&j>=3);
 const base=calc(target);let total=0,connected=0,eq=0,bad=0,types={};
 function visit(E){
  total++;const x=calc(E);if(!x)return;connected++;
  if(x.N<base.N)throw Error("unexpected exponent");
  let b=base.q.slice();for(let i=base.N;i<x.N;i++){const a=Array(b.length+1).fill(0);for(let j=0;j<b.length;j++){a[j]+=b[j];a[j+1]+=b[j]}b=a}
  if(x.q.some((a,i)=>a>(b[i]||0)))bad++;
  const equality=x.q.length===b.length&&x.q.every((z,i)=>z===b[i]);
  if(equality){eq++;const targetType=n===5?x.d.filter(z=>z===3).length===4&&x.d.filter(z=>z===4).length===1:(x.d.every(z=>z===3)&&(()=>{const color=Array(n).fill(-1);color[0]=0;const todo=[0];while(todo.length){const u=todo.pop();for(const [a,b] of E){if(a!==u&&b!==u)continue;const v=a===u?b:a;if(color[v]===color[u])return false;if(color[v]<0){color[v]=1-color[u];todo.push(v)}}}return true})());if(!targetType)throw Error("equality isomorphism defect")}
  const key=x.N+":"+x.q.join(",");types[key]=(types[key]||0)+1;
 }
 function rec(j,E){if(E.length===m){visit(E);return}for(let k=j;k<=all.length-m+E.length;k++)rec(k+1,[...E,all[k]])}rec(0,[]);
 if(bad||eq!==(n===5?15:10))throw Error("comparison failure");
 return {n,base,total,connected,eq,bad,types};
}
console.log(JSON.stringify([run(5),run(6)]));