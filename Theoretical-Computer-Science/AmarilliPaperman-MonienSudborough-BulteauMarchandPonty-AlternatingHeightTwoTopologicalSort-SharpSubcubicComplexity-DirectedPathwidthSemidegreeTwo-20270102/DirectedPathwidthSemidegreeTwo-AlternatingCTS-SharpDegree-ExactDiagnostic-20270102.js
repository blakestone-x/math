// Exact finite regression for oriented degree-two separation and pure height-two CTS.
function assert(x,m){if(!x) throw Error(m)}
function width(g,order){const used=new Set();let w=0;for(const v of order){used.add(v);let b=0;for(const u of used)if(g[u].some(x=>!used.has(x)))b++;w=Math.max(w,b)}return w}
function perms(n){let a=[];function f(s,x){if(!x.length){a.push(s);return}for(let i=0;i<x.length;i++)f([...s,x[i]],x.filter((_,j)=>j!==i))}f([],Array.from({length:n},(_,i)=>i));return a}
function graph(n,mask){let g=Array.from({length:n},()=>[]),k=0;for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){if(mask&(1<<k))g[i].push(j);k++}return g}
function split(g){let m=g.map(()=>({a:[],b:[]})),h=[],owner=[],pairs=[];
const make=v=>{owner.push(v);h.push([]);return h.length-1};
for(let v=0;v<g.length;v++)for(let u of g[v]){let b=make(v),a=make(u);m[v].b.push([b,a]);m[u].a.push(a);pairs.push([b,a])}
for(let v=0;v<g.length;v++){m[v].a.push(make(v),make(v));m[v].b.push([make(v),null]);let cyc=[...m[v].a,...m[v].b.map(x=>x[0])];for(let j=0;j<cyc.length;j++)h[cyc[j]].push(cyc[(j+1)%cyc.length])}
for(let [b,a] of pairs)h[b].push(a);
for(let i=0;i<h.length;i++){assert(h[i].length<=2,'out');assert(h.reduce((s,row)=>s+row.includes(i),0)<=2,'in');for(let j of h[i])assert(!h[j].includes(i),'opposite')}
return {g:h,m,owner}}
function lifted(z,order){let seen=new Set(),out=[],p=z.m.map(()=>0);function put(v){assert(!seen.has(v),'repeat');seen.add(v);out.push(v)}for(let v of order){for(let a of z.m[v].a)put(a);for(let u of order){if(!z.m[u].a.every(a=>seen.has(a)))continue;while(p[u]<z.m[u].b.length){let [b,a]=z.m[u].b[p[u]];if(a!==null&&!seen.has(a))break;put(b);p[u]++}}}assert(out.length===z.g.length,'incomplete');return out}
function blow(g,r){let h=Array.from({length:g.length*r},()=>[]);for(let u=0;u<g.length;u++)for(let i=0;i<r;i++){let v=u*r+i;for(let j=0;j<r;j++)if(i!==j)h[v].push(u*r+j);for(let w of g[u])for(let j=0;j<r;j++)h[v].push(w*r+j)}return h}
function dp(g){const n=g.length,full=(1<<n)-1,adj=g.map(a=>a.reduce((s,v)=>s|(1<<v),0));let v=new Uint8Array(1<<n);v.fill(255);v[0]=0;for(let s=1;s<=full;s++){let b=0,best=255;for(let i=0;i<n;i++)if(s&(1<<i)){if(adj[i]&~s)b++;best=Math.min(best,v[s^(1<<i)])}v[s]=Math.max(b,best)}return v[full]}
let graphs=0,orderChecks=0,splitExact=0,blowExact=0,reverseChecks=0;
let seed=123456789;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let n=1;n<=4;n++){let pp=perms(n);for(let mask=0;mask<(1<<(n*(n-1)));mask++){let g=graph(n,mask),z=split(g),w=dp(g);graphs++;
for(let p of pp){assert(width(z.g,lifted(z,p))<=width(g,p)+1,'lifted upper');orderChecks++}
if(n<=2||(n===3&&g.reduce((s,a)=>s+a.length,0)<=3)){let d=dp(z.g);assert(w<=d&&d<=w+1,'exact split');splitExact++}
if(n<=3){assert(dp(blow(g,2))===2*w+1,'exact amplification');blowExact++}
for(let q=0;q<4;q++){let p=Array.from({length:z.g.length},(_,i)=>i);for(let i=p.length-1;i>0;i--){let j=rand(i+1);[p[i],p[j]]=[p[j],p[i]]}let seen=new Set(),orig=[];for(let u of p){let v=z.owner[u];if(!seen.has(v)){seen.add(v);orig.push(v)}}assert(width(g,orig)<=width(z.g,p),'extract lower');reverseChecks++}
}}
function exactCTS(rows,n){let a=Array(n).fill(0);for(let b=0;b<n;b++)for(let x=0;x<n;x++)if(rows[b]&(1<<x))a[x]|=1<<b;const f=(1<<n)-1,ok=new Uint8Array(f+1);ok[0]=1;for(let s=0;s<f;s++)if(ok[s]){let ready=a.filter(x=>(x&~s)===0).length,k=0;for(let i=0;i<n;i++)if(s&(1<<i))k++;if(ready>=k+1)for(let i=0;i<n;i++)if(!(s&(1<<i)))ok[s|(1<<i)]=1}return !!ok[f]}
function criterion(rows,n){if(!n)return true;let g=Array.from({length:2*n},()=>[]);for(let b=0;b<n;b++)for(let a=0;a<n;a++)if(rows[b]&(1<<a)){g[b].push(n+a);g[n+a].push(b)}if(g.some(x=>x.length>2))return null;let seen=new Set(),ia=0,ib=0,paa=0,need=false;for(let v=0;v<2*n;v++)if(!seen.has(v)){let comp=[],todo=[v];seen.add(v);while(todo.length){let u=todo.pop();comp.push(u);for(let x of g[u])if(!seen.has(x)){seen.add(x);todo.push(x)}}if(comp.length===1){if(v<n)ib++;else ia++;continue}let end=comp.filter(x=>g[x].length===1);if(!end.length)need=true;else if(end.every(x=>x<n))need=true;else if(end.every(x=>x>=n))paa++}return ia>0&&ib>0&&(!need||ia+paa>=2)}
let ctsChecks=0;for(let n=0;n<=4;n++)for(let mask=0;mask<(1<<(n*n));mask++){let rows=Array.from({length:n},(_,i)=>(mask>>(n*i))&((1<<n)-1)),c=criterion(rows,n);if(c===null)continue;assert(c===exactCTS(rows,n),'degree2 criterion '+n+','+mask);ctsChecks++}
console.log(JSON.stringify({PASS:true,graphs,orderChecks,splitExact,blowExact,reverseChecks,ctsChecks}));