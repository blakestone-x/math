// Independent finite identity check by exhaustive permutations; no floating arithmetic.
const fact=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a};
function check(n,edges){
 const adj=Array.from({length:n},()=>[]);
 edges.forEach(([a,b])=>{adj[a].push(b);adj[b].push(a)});
 const rootedCount=(root,blockedA=-1,blockedB=-1)=>{
 let sizes=[],count=0;
 function dfs(a,p){let s=1;count++;for(const b of adj[a])if(b!==p&&!((a===blockedA&&b===blockedB)||(a===blockedB&&b===blockedA)))s+=dfs(b,a);sizes.push(s);return s}
 dfs(root,-1);return [count,fact(count)/sizes.reduce((p,x)=>p*BigInt(x),1n)];
 };
 const choose=(n,k)=>fact(n)/(fact(k)*fact(n-k));
 const predicted=Array.from({length:n},()=>Array(n).fill(0n));
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(a!==b){
 let total=-rootedCount(a)[1];
 for(const [u,v] of edges){let seen=new Set();function dfs(x,p){seen.add(x);for(const z of adj[x])if(z!==p&&!((x===u&&z===v)||(x===v&&z===u)))dfs(z,x)}
 dfs(a,-1);if(seen.has(b))continue;
 let [A,fa]=rootedCount(a,u,v),[B,fb]=rootedCount(b,u,v);
 total+=choose(n-1,A-1)*fa*fb;
 }
 if(total<0n||total%2n)throw Error('noninteger')
 predicted[a][b]=total/2n;
 }
 let observed=Array.from({length:n},()=>Array(n).fill(0n));
 let lab=Array(n).fill(0),runs=0;
 function perm(i){if(i===n){runs++;let peaks=[];for(let a=0;a<n;a++)if(adj[a].every(b=>lab[a]>lab[b]))peaks.push(a);if(peaks.length===2){peaks.sort((a,b)=>lab[b]-lab[a]);observed[peaks[0]][peaks[1]]++}return};for(let z=1;z<=n;z++)if(!lab.includes(z)){lab[i]=z;perm(i+1);lab[i]=0}}
 perm(0);
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(observed[a][b]!==predicted[a][b])throw Error('mismatch '+n+' '+a+' '+b);
 return [runs,predicted.flat().reduce((a,b)=>a+b,0n).toString()]
}
let total=0,trees=0;
for(let n=2;n<=8;n++){let ed=Array.from({length:n-1},(_,i)=>[i,i+1]);let [r,p]=check(n,ed);console.log('path',n,r,p);total+=r;trees++}
for(let n=3;n<=8;n++){let ed=Array.from({length:n-1},(_,i)=>[0,i+1]);let [r,p]=check(n,ed);console.log('star',n,r,p);total+=r;trees++}
for(const ed of [[[0,1],[0,2],[0,3],[1,4],[1,5],[2,6]],[[0,1],[0,2],[1,3],[1,4],[3,5],[3,6],[6,7]],[[0,1],[1,2],[1,3],[3,4],[3,5],[5,6],[5,7]]]){
 let n=ed.length+1,[r,p]=check(n,ed);console.log('mixed',n,r,p);total+=r;trees++;
}
console.log('PASS',trees,total,'exhaustive labelings; all ordered pairs exact');
