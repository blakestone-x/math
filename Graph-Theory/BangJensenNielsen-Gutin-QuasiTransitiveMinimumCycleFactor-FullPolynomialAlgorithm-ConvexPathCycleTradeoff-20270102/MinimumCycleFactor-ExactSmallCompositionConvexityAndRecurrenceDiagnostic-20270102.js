"use strict";
const assert=require("node:assert/strict");
const INF=1e6; let seed=739271;const rng=(n)=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
function graph(adj){return {n:adj.length,adj}}
function compose(R,C){let n=C.reduce((s,g)=>s+g.n,0),a=Array.from({length:n},()=>Array(n).fill(0)),o=0,idx=[];for(let i=0;i<C.length;i++){idx[i]=o;for(let u=0;u<C[i].n;u++)for(let v=0;v<C[i].n;v++)a[o+u][o+v]=C[i].adj[u][v];o+=C[i].n}for(let i=0;i<C.length;i++)for(let j=0;j<C.length;j++)if(R[i][j])for(let u=0;u<C[i].n;u++)for(let v=0;v<C[j].n;v++)a[idx[i]+u][idx[j]+v]=1;return graph(a)}
const arcless=n=>graph(Array.from({length:n},()=>Array(n).fill(0)));
function flags(g){const n=g.n,M=1<<n,p=Array(M).fill(false),c=Array(M).fill(false);
for(let s=0;s<n;s++){const end=Array(M).fill(0);end[1<<s]=1<<s;for(let mask=1;mask<M;mask++)if(end[mask]){p[mask]=true;for(let u=0;u<n;u++)if(end[mask]>>u&1){if(g.adj[u][s]&&u!==s)c[mask]=true;for(let v=0;v<n;v++)if(!(mask>>v&1)&&g.adj[u][v])end[mask|1<<v]|=1<<v;}}}return [p,c]}
function exact(g){const [p,c]=flags(g),n=g.n,M=1<<n,dp=Array.from({length:M},()=>Array(n+1).fill(INF));dp[0][0]=0;for(let mask=1;mask<M;mask++){const bit=mask&-mask;for(let s=mask;s;s=(s-1)&mask)if(s&bit){let r=mask^s;for(let j=0;j<=n;j++){if(c[s])dp[mask][j]=Math.min(dp[mask][j],dp[r][j]+1);if(p[s]&&j)dp[mask][j]=Math.min(dp[mask][j],dp[r][j-1]);}}}return dp[M-1].map(x=>Math.min(INF,x))}
function strong(R){let n=R.length;for(let s=0;s<n;s++){let v=1<<s;for(let i=0;i<n;i++)for(let u=0;u<n;u++)if(v>>u&1)for(let w=0;w<n;w++)if(R[u][w])v|=1<<w;if(v!==((1<<n)-1))return false}return true}
function strongR(s){for(;;){const R=Array.from({length:s},()=>Array(s).fill(0));for(let i=0;i<s;i++)for(let j=i+1;j<s;j++){const z=rng(3);if(z!==1)R[i][j]=1;if(z!==0)R[j][i]=1}if(strong(R))return R}}
function dagR(s){const R=Array.from({length:s},()=>Array(s).fill(0));for(let i=0;i<s;i++)for(let j=i+1;j<s;j++)R[i][j]=rng(2);return R}
function random(n){if(n===1)return {g:arcless(1),leaf:true};let s=2+rng(Math.min(4,n)-1),sizes=Array(s).fill(1);for(let k=s;k<n;k++)sizes[rng(s)]++;let ch=sizes.map(random),st=!!rng(2),R=st?strongR(s):dagR(s);return {g:compose(R,ch.map(t=>t.g)),ch,st,R}}
function maxMatch(R,a){let ids=[];for(let i=0;i<a.length;i++)for(let j=0;j<a[i];j++)ids.push(i);let n=ids.length,matched=Array(n).fill(-1);function aug(u,seen){for(let v=0;v<n;v++)if(!seen[v]&&R[ids[u]][ids[v]]){seen[v]=true;if(matched[v]<0||aug(matched[v],seen)){matched[v]=u;return true}}return false}let m=0;for(let u=0;u<n;u++)if(aug(u,Array(n).fill(false)))m++;return m}
let nodes=0,strongNodes=0,dagNodes=0,curv=0,mcurv=0;
function check(t){nodes++;let ex=exact(t.g);for(let j=0;j<ex.length;j++){if(j&&ex[j-1]<INF)assert(ex[j]<=ex[j-1]);if(j>0&&j+1<ex.length&&ex[j-1]<INF){assert(2*ex[j]<=ex[j-1]+ex[j+1]);curv++}}
if(t.leaf)return ex;
let gs=t.ch.map(check),sizes=t.ch.map(x=>x.g.n),n=t.g.n,s=sizes.length,res=Array(n+1).fill(INF);
if(t.st){strongNodes++;let ms=[];for(let p=0;p<=n;p++){let R=t.R.map(x=>x.slice()),a=sizes.slice();if(p){for(let i=0;i<s;i++)R[i].push(1);R.push(Array(s).fill(1).concat(0));a.push(p)}let E=compose(R,a.map(arcless));let [_,cy]=flags(E),M=1<<E.n,cover=Array(M).fill(false);cover[0]=true;for(let mask=1;mask<M;mask++){let bit=mask&-mask;for(let w=mask;w;w=(w-1)&mask)if((w&bit)&&cy[w]&&cover[mask^w]){cover[mask]=true;break}}
let masks=[],z=0;for(let q of a){masks.push(((1<<q)-1)<<z);z+=q}function pop(v){let k=0;while(v){k++;v&=v-1}return k}
let m=a.map(()=>0);for(let mask=1;mask<M;mask++)if(cover[mask])for(let j=0;j<a.length;j++)m[j]=Math.max(m[j],pop(mask&masks[j]));
let maxsum=m.reduce((u,v)=>u+v,0);assert(cy.some((ok,mask)=>ok&&pop(mask)===maxsum&&m.every((v,j)=>pop(mask&masks[j])===v)));if(p)assert.equal(m[s],p);ms.push(m.slice(0,s));let g=(p?0:1)+gs.reduce((v,x,i)=>v+x[m[i]],0);res[p]=Math.min(g,INF)}
for(let p=1;p<n;p++)for(let i=0;i<s;i++){assert(2*ms[p][i]>=ms[p-1][i]+ms[p+1][i]);mcurv++}
}else{dagNodes++;const walk=(i,a,c)=>{if(i===s){let pmin=a.reduce((u,v)=>u+v,0)-maxMatch(t.R,a);for(let p=pmin;p<=n;p++)res[p]=Math.min(res[p],c);return}for(let p=0;p<=sizes[i];p++)if(gs[i][p]<INF)walk(i+1,a.concat(p),c+gs[i][p])};walk(0,[],0)}
assert.deepEqual(res,ex);return ex}
for(let k=0;k<200;k++)check(random(2+rng(5)));
console.log(JSON.stringify({status:"PASS",nodes,strongNodes,dagNodes,finiteConvexTriples:curv,partConcavityChecks:mcurv}));
// Independent partial-factor enumeration: each anchored vertex is either omitted (if optional)
// or belongs to an exact path/cycle component. Compare both strong p=0 branches.
function exactWeighted(g,weights,required,c){const [pa,cy]=flags(g),n=g.n,M=1<<n,dp=Array.from({length:M},()=>Array(n+1).fill(INF));dp[0][0]=0;for(let mask=1;mask<M;mask++){let bit=mask&-mask,v=31-Math.clz32(bit);if(!required[v])for(let j=0;j<=n;j++)dp[mask][j]=Math.min(dp[mask][j],dp[mask^bit][j]+weights[v]);for(let b=mask;b;b=(b-1)&mask)if(b&bit){let r=mask^b;for(let j=0;j<=n;j++){if(cy[b])dp[mask][j]=Math.min(dp[mask][j],dp[r][j]+c);if(pa[b]&&j)dp[mask][j]=Math.min(dp[mask][j],dp[r][j-1]);}}}return dp[M-1].map(x=>Math.min(INF,x))}
let wn=0,wst=0,wdag=0,wconv=0,winternal=0,wexternal=0;
function checkWeighted(t,w,r,c){wn++;let n=t.g.n,ex=exactWeighted(t.g,w,r,c);for(let j=1;j<=n;j++){assert(ex[j]<=ex[j-1]);if(j<n&&ex[j-1]<INF){assert(2*ex[j]<=ex[j-1]+ex[j+1]);wconv++}}
if(t.leaf)return ex;
let gs=[],sizes=t.ch.map(x=>x.g.n),offset=0,s=sizes.length,res=Array(n+1).fill(INF);
for(let i=0;i<s;i++){let h=sizes[i];gs.push(checkWeighted(t.ch[i],w.slice(offset,offset+h),r.slice(offset,offset+h),c));offset+=h}
if(t.st){wst++;for(let p=0;p<=n;p++){let R=t.R.map(x=>x.slice()),a=sizes.slice();if(p){for(let i=0;i<s;i++)R[i].push(1);R.push(Array(s).fill(1).concat(0));a.push(p)}let E=compose(R,a.map(arcless));let [_,cy]=flags(E),m=a.map(()=>0),z=0,masks=[];for(let q of a){masks.push(((1<<q)-1)<<z);z+=q}
function pop(v){let k=0;while(v){k++;v&=v-1}return k}
// Use longest cycle directly, not the enumeration of all cycle subgraphs in first test.
let best=0,bm=0;for(let mask=1;mask<cy.length;mask++)if(cy[mask]&&pop(mask)>best){best=pop(mask);bm=mask}for(let i=0;i<a.length;i++)m[i]=pop(bm&masks[i]);
let ext=Math.min(INF,(p?0:c)+gs.reduce((u,v,i)=>u+v[m[i]],0));if(p)res[p]=ext;else{let internal=Math.min(INF,gs.reduce((u,v)=>u+v[0],0));res[p]=Math.min(ext,internal);if(internal<ext)winternal++;if(ext<internal)wexternal++}}
}else{wdag++;const walk=(i,a,cost)=>{if(i===s){let pmin=a.reduce((u,v)=>u+v,0)-maxMatch(t.R,a);for(let p=pmin;p<=n;p++)res[p]=Math.min(res[p],cost);return}for(let p=0;p<=sizes[i];p++)if(gs[i][p]<INF)walk(i+1,a.concat(p),cost+gs[i][p])};walk(0,[],0)}
assert.deepEqual(res,ex);return ex}
for(let k=0;k<200;k++){let t=random(2+rng(5));let w=Array.from({length:t.g.n},()=>rng(17)),r=Array.from({length:t.g.n},()=>!!rng(3)),c=rng(11);checkWeighted(t,w,r,c)}
// Exercise strict all-internal p=0 optimum, including the empty optional factor.
for(let k=0;k<40;k++){let t=random(2+rng(5));let w=Array.from({length:t.g.n},()=>rng(3)),r=Array(t.g.n).fill(false);checkWeighted(t,w,r,20)}
assert(winternal>0&&wexternal>0);
console.log(JSON.stringify({status:"PASS weighted",nodes:wn,strongNodes:wst,dagNodes:wdag,finiteConvexTriples:wconv,p0StrictInternalWins:winternal,p0StrictExternalWins:wexternal}));