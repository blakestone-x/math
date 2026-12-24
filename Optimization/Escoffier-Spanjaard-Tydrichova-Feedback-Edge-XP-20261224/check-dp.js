// Supplementary exact cross-check of the monotone-path assignment DP.
// Per trial: fixed directed skeleton and guessed nonempty boundary vertices;
// enumerate all assignments independently, construct the graph and test all prefixes.
// Compare with the two-most-recent-vertices DP. Not an exhaustive theorem test.
let seed=0x42c0ffee;function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/2**32}
function perm(n){let a=Array.from({length:n},(_,i)=>i);for(let i=n-1;i>0;i--){let j=Math.floor(rand()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a}
function positions(a){let r=[];a.forEach((v,i)=>r[v]=i);return r}
function local(v,N,P){return P.every(R=>R[v]===0||N.some(u=>R[u]<R[v]))}
let tests=0,positive=0,fail=[];
for(let t=0;t<1500;t++){
 let n=5+Math.floor(rand()*4),S=[0,n-1],O=[];for(let i=1;i<n-1;i++)if(rand()<.3)S.push(i);else O.push(i);S.sort((a,b)=>a-b);
 let paths=[];for(let i=0;i<S.length-1;i++)paths.push({a:S[i],c:S[i+1],F:-1,L:-1});
 if(rand()<.7){let a=S[Math.floor(rand()*(S.length-1))],c=S[S.length-1];paths.push({a,c,F:-1,L:-1})}
 let witness=paths.map(()=>[]);for(let v of O){let can=paths.map((p,j)=>p.a<v&&v<p.c?j:-1).filter(x=>x>=0);witness[can[Math.floor(rand()*can.length)]].push(v)}
 for(let j=0;j<paths.length;j++){let q=witness[j];if(q.length){paths[j].F=q[0];paths[j].L=q[q.length-1]}}
 // Avoid parallel direct edges.
 let direct=new Set();if(paths.some(p=>{if(p.F>=0)return false;let e=p.a+","+p.c;if(direct.has(e))return true;direct.add(e);return false}))continue;
 let P=[positions(Array.from({length:n},(_,i)=>i))],r=1+Math.floor(rand()*5);
 let E=Array.from({length:n},()=>[]);for(let j=0;j<paths.length;j++){let q=[paths[j].a,...witness[j],paths[j].c];for(let i=1;i<q.length;i++){E[q[i-1]].push(q[i]);E[q[i]].push(q[i-1])}}
 for(let i=0;i<r;i++){if(t%3===0){let R=perm(n);P.push(positions(R))}else{let R=[Math.floor(rand()*n)];while(R.length<n){let can=Array.from({length:n},(_,i)=>i).filter(v=>!R.includes(v)&&E[v].some(u=>R.includes(u)));R.push(can[Math.floor(rand()*can.length)])}P.push(positions(R))}}
 let fixed=new Map();for(let j=0;j<paths.length;j++)if(paths[j].F>=0){fixed.set(paths[j].F,j);fixed.set(paths[j].L,j)}
 let allowed=(v,j)=>{let p=paths[j];return p.F>=0&&p.a<v&&v<p.c&&p.F<=v&&v<=p.L&&(!fixed.has(v)||fixed.get(v)===j)}
 // Full brute candidates independently checked via reconstructed graph.
 let assign=paths.map(()=>[]);function brute(i){if(i===O.length){
  let A=Array.from({length:n},()=>[]);for(let j=0;j<paths.length;j++){let p=paths[j],a=assign[j];if(p.F>=0&&(a[0]!==p.F||a[a.length-1]!==p.L))return false;let q=[p.a,...a,p.c];for(let k=1;k<q.length;k++){A[q[k-1]].push(q[k]);A[q[k]].push(q[k-1])}}
  return P.every(R=>{for(let sz=1;sz<=n;sz++){let W=Array.from({length:n},(_,v)=>v).filter(v=>R[v]<sz),seen=[W[0]];for(let i=0;i<seen.length;i++)for(let u of A[seen[i]])if(W.includes(u)&&!seen.includes(u))seen.push(u);if(seen.length!==sz)return false}return true})
 }let v=O[i];for(let j=0;j<paths.length;j++)if(allowed(v,j)){assign[j].push(v);let ok=brute(i+1);assign[j].pop();if(ok)return true}return false}
 let actual=brute(0);
 // DP validates all special neighbours and checks each regular on append.
 let special=S.every(v=>local(v,paths.flatMap(p=>p.a===v?[p.F<0?p.c:p.F]:p.c===v?[p.L<0?p.a:p.L]:[]),P));
 let init=paths.map(p=>[p.a,-1]),states=new Map([[JSON.stringify(init),init]]);
 if(!special)states.clear();
 for(let v of O){let next=new Map();for(let st of states.values())for(let j=0;j<paths.length;j++)if(allowed(v,j)){let [y,x]=st[j],p=paths[j];if(x<0&&v!==p.F)continue;if(x>=0&&!local(y,[x,v],P))continue;let z=st.map(a=>a.slice());z[j]=[v,y];next.set(JSON.stringify(z),z)}states=next}
 let predicted=[...states.values()].some(st=>paths.every((p,j)=>p.F<0||st[j][0]===p.L&&st[j][1]>=0&&local(st[j][0],[st[j][1],p.c],P)));
 tests++;if(actual)positive++;if(actual!==predicted)fail.push({n,S,paths,P,actual,predicted})
}
console.log(JSON.stringify({tests,positive,failures:fail.slice(0,2),totalFailures:fail.length,seed},null,2));if(fail.length)process.exitCode=1;
