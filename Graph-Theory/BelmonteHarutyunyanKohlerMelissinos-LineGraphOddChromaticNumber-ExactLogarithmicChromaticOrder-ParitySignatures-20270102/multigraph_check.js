// Exact finite diagnostic for the multigraph construction. LPS itself is imported.
const assert=(x,m)=>{if(!x)throw Error(m)};
function comps(n,es){let c=Array(n).fill(-1),k=0;for(let v=0;v<n;v++)if(c[v]<0){c[v]=k;let q=[v];for(let j=0;j<q.length;j++)for(const [a,b] of es){let w=a===q[j]?b:b===q[j]?a:-1;if(w>=0&&c[w]<0){c[w]=k;q.push(w)}}k++}return [c,k]}
function chrom(n,es){for(let r=1;r<=n;r++){let f=Array(n).fill(-1);function go(v){if(v===n)return f.slice();for(let x=0;x<r;x++){if(es.some(([a,b])=>a===v&&f[b]===x||b===v&&f[a]===x))continue;f[v]=x;let z=go(v+1);if(z)return z;f[v]=-1}return null}let z=go(0);if(z)return [r,z]}}
let total=0,eligible=0,auxGroups=0;
for(let code=0;code<4096;code++){
 const n=4,E=[],O=[],B=[];let w=code;
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){let m=w%4;w=Math.floor(w/4);let ids=[];for(let i=0;i<m;i++){ids.push(E.length);E.push([a,b])}if(m%2)O.push([a,b,ids[0]]);else if(m)B.push([a,b,ids]);}
 total++;if(!E.length)continue;
 const [orig,norig]=comps(n,E),cnt=Array(norig).fill(0);for(const [a] of E)cnt[orig[a]]++;if(cnt.some(x=>x%2))continue;eligible++;
 const [co,k]=comps(n,O),marks=Array(k).fill(0);for(const [a] of O)marks[co[a]]^=1;
 let tree=[],par=Array(k).fill(-1),seen=Array(k).fill(false),order=[];
 for(let t=0;t<k;t++)if(!seen[t]){seen[t]=true;let q=[t];for(let i=0;i<q.length;i++){let v=q[i];order.push(v);for(const [a,b,ids] of B){let x=co[a],y=co[b],s=x===v?y:y===v?x:-1;if(s>=0&&!seen[s]){seen[s]=true;par[s]=v;tree[s]=[a,b,ids];q.push(s)}}}}
 let forced=[],H=O.map(([a,b])=>[a,b]),used=new Set(O.map(x=>x[2]));
 for(let i=order.length-1;i>=0;i--){let v=order[i];if(par[v]<0){assert(marks[v]===0,'T-join root');continue}if(marks[v]){let [a,b,ids]=tree[v];forced.push([a,b,ids[0]],[b,a,ids[1]]);used.add(ids[0]);used.add(ids[1]);H.push([a,b]);marks[par[v]]^=1;}}
 let count=Array(n).fill(0);for(const [a] of forced)count[a]^=1;
 let orient=null;for(let mask=0;mask<(1<<O.length);mask++){let z=count.slice(),D=forced.slice();for(let i=0;i<O.length;i++){let [a,b,id]=O[i];if(mask>>i&1)[a,b]=[b,a];z[a]^=1;D.push([a,b,id])}if(z.every(x=>x===0)){orient=D;break}}assert(orient,'even orientation');
 let [r,f]=chrom(n,H),[ro]=chrom(n,O);assert(r<=Math.max(2,ro),'odd support chromatic');
 let groups=Array.from({length:r},()=>[]);for(let v=0;v<n;v++){let out=orient.filter(x=>x[0]===v);assert(out.length%2===0,'out parity');for(let i=0;i<out.length;i+=2){let [a,b,e]=out[i],[c,d,h]=out[i+1];assert(a===c&&b!==d,'paired distinct leaves');groups[f[a]].push([b,d,e,h]);}}
 let colors=[];for(const G of groups){if(!G.length)continue;auxGroups++;let es=new Set;for(const [b,d,e,h] of G){for(const id of [e,h]){let key=E[id].join(',');assert(!es.has(key),'group has parallel pair');es.add(key)}}
 let g=G.length,full=(1<<g)-1,dp=Array(full+1).fill(99),pick=[];dp[0]=0;
 for(let S=1;S<=full;S++){for(let T=S;T;T=(T-1)&S){if(!(T&(S&-S)))continue;let deg=Array(n).fill(0);for(let i=0;i<g;i++)if(T>>i&1){deg[G[i][0]]++;deg[G[i][1]]++}if(deg.some(d=>d&&d%2===0))continue;if(dp[S^T]+1<dp[S]){dp[S]=dp[S^T]+1;pick[S]=T}}}
 assert(dp[full]<=6,'LPS finite auxiliary');for(let S=full;S;S^=pick[S]){let F=[];for(let i=0;i<g;i++)if(pick[S]>>i&1)F.push(G[i][2],G[i][3]);colors.push(F)}}
 const left=E.map((_,i)=>i).filter(i=>!used.has(i));if(left.length)colors.push(left);
 assert(colors.flat().length===E.length&&new Set(colors.flat()).size===E.length,'partition');
 let sig=Array(n).fill(0);for(let i=0;i<colors.length;i++){let F=colors[i],deg=Array(n).fill(0);for(let id of F){let [a,b]=E[id];deg[a]++;deg[b]++;let d=F.filter(j=>j!==id&&E[j].some(v=>v===a||v===b)).length;assert(d%2===1,'actual simple line odd degree')};for(let v=0;v<n;v++)if(deg[v]%2)sig[v]|=1<<i}
 for(const [a,b] of O)assert(sig[a]!==sig[b],'odd support signature');
}
console.log({total,eligible,auxGroups});
