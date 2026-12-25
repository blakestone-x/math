// Exact small-order checks of planted-orientation power moments and labeled component generating functions.
// Counts use numerator under common denominator (n!)^(1+t), t=-1,0,1,2.
const assert=(x,m)=>{if(!x)throw Error(m)};
const fact=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a};
const choose=(n,s)=>fact(n)/(fact(s)*fact(n-s));
function perms(n,f){let a=[],used=Array(n).fill(false);function go(){if(a.length===n){f(a);return}for(let i=0;i<n;i++)if(!used[i]){a.push(i);used[i]=true;go();used[i]=false;a.pop()}}go()}
const ts=[-1,0,1,2],M=5,conn=Array.from({length:M+1},()=>Array(4).fill(0n)),polys=Array.from({length:M+1},()=>Array.from({length:4},()=>Array(15).fill(0n))),forests=Array.from({length:M+1},()=>Array.from({length:4},()=>Array(15).fill(0n))),pseudoforests=Array.from({length:M+1},()=>Array.from({length:4},()=>Array(15).fill(0n))),tree=Array.from({length:M+1},()=>Array(4).fill(0n)),unicyc=Array.from({length:M+1},()=>Array(4).fill(0n));
let refinements=0,components=0,coeffs=0;
for(let n=1;n<=M;n++){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 let orientations=[];perms(n,a=>{let pos=[];a.forEach((v,i)=>pos[v]=i);let mask=0;E.forEach(([i,j],k)=>{if(pos[i]>pos[j])mask|=1<<k});orientations.push(mask)});
 let all=[];
 for(let h=0;h<(1<<E.length);h++){
  let counts=new Map();for(let o of orientations){let s=o&h;counts.set(s,(counts.get(s)||0n)+1n)}
  let nums=ts.map(t=>Array.from(counts.values()).reduce((a,x)=>a+x**BigInt(t+1),0n));all[h]=nums;
  let adj=Array.from({length:n},()=>[]),e=0;E.forEach(([i,j],k)=>{if(h&(1<<k)){adj[i].push(j);adj[j].push(i);e++}});
  let used=Array(n).fill(false),cc=[];for(let i=0;i<n;i++)if(!used[i]){let q=[i];used[i]=true;let edges=0;for(let x of q){edges+=adj[x].length;for(let y of adj[x])if(!used[y]){q.push(y);used[y]=true}}cc.push([q.length,edges/2]);}
  if(cc.length===1){if(e===n-1)nums.forEach((q,t)=>tree[n][t]+=q);if(e===n)nums.forEach((q,t)=>unicyc[n][t]+=q)}
  if(cc.every(([s,m])=>m===s-1))nums.forEach((q,t)=>forests[n][t][e]+=q);
  if(cc.every(([s,m])=>m<=s))nums.forEach((q,t)=>pseudoforests[n][t][e]+=q);
  components++;
 }
 for(let h=0;h<all.length;h++)for(let i=0;i<E.length;i++)if(!(h&(1<<i)))ts.forEach((t,j)=>{
  let a=all[h][j],b=all[h+1*2**i][j];if(t>=0)assert(b<=a&&b*2n**BigInt(t)>=a,'positive split');else assert(b>=a&&b<=2n*a,'negative split');refinements++
 });
}
function species(allowCycles){
 let dp=Array.from({length:M+1},()=>Array.from({length:4},()=>Array(15).fill(0n)));for(let t=0;t<4;t++)dp[0][t][0]=1n;
 for(let n=1;n<=M;n++)for(let s=1;s<=n;s++)for(let t=0;t<4;t++){
  let c=choose(n-1,s-1)*choose(n,s)**BigInt(ts[t]+1);
  for(let e=0;e<15;e++)if(dp[n-s][t][e]){
   if(e+s-1<15)dp[n][t][e+s-1]+=c*tree[s][t]*dp[n-s][t][e];
   if(allowCycles&&e+s<15)dp[n][t][e+s]+=c*unicyc[s][t]*dp[n-s][t][e]
  }
 }
 return dp
}
for(let c of [false,true]){let a=species(c),b=c?pseudoforests:forests;for(let n=1;n<=M;n++)for(let t=0;t<4;t++)for(let e=0;e<15;e++){assert(a[n][t][e]===b[n][t][e],'labeled species mismatch');coeffs++}}
console.log('PASS',components,'labeled graph orientation inventories;',refinements,'exact edge-refinement inequalities;',coeffs,'forest/unicyclic moment coefficients');
