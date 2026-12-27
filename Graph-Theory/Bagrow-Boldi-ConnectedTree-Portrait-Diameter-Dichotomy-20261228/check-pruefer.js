// Independently enumerate every labeled tree through n=8 using Prufer sequences.
// Compare diameter-five portrait and row-multiset fiber counts to the formula
// n!/[aut(side0)aut(side1)] over each ordered pair of branch type multisets, /2.
// Author-side sanity check only, not a proof or independent human audit.
const N=8;
function key(g){const n=g.length;const rows=[];for(let v=0;v<n;v++){const ds=Array(n).fill(-1);ds[v]=0;let stack=[v];for(let i=0;i<stack.length;i++)for(let w of g[stack[i]])if(ds[w]<0){ds[w]=ds[stack[i]]+1;stack.push(w)}const row=Array(n).fill(0);for(let d of ds)row[d]++;rows.push(row)}let m=Array.from({length:n},()=>Array(n).fill(0));for(let r of rows)for(let j=0;j<n;j++)m[j][r[j]]++;return [m.map(r=>r.join(',')).join(';'),rows.map(r=>r.join(',')).sort().join(';'),m.findLastIndex(r=>r[0]!==n)]}
function graphSeq(a,b){let n=2+a.length+b.length+a.reduce((s,x)=>s+x,0)+b.reduce((s,x)=>s+x,0);let g=Array.from({length:n},()=>[]);let v=2;function edge(i,j){g[i].push(j);g[j].push(i)}edge(0,1);for(const [s,seq] of [a,b].entries())for(let t of seq){let j=v++;edge(s,j);for(let i=0;i<t;i++)edge(j,v++)}return g}
function* partitions(n,min=1){if(n===0){yield [];return}for(let k=min;k<=n;k++)for(let rest of partitions(n-k,k))yield [k,...rest]}
function fact(n){let z=1;for(let i=2;i<=n;i++)z*=i;return z}
function autside(a){let m=new Map(),r=1;for(let t of a){m.set(t,(m.get(t)||0)+1);r*=fact(t)}for(let c of m.values())r*=fact(c);return r}
function prufer(n,k){let seq=Array(n-2);for(let i=0;i<n-2;i++){seq[i]=k%n;k=Math.floor(k/n)}let d=Array(n).fill(1),g=Array.from({length:n},()=>[]);for(let x of seq)d[x]++;function edge(i,j){g[i].push(j);g[j].push(i)}for(let x of seq){let v=d.findIndex(y=>y===1);edge(v,x);d[v]--;d[x]--}let rem=[];for(let i=0;i<n;i++)if(d[i]===1)rem.push(i);edge(...rem);return g}
for(let n=6;n<=N;n++){let P=new Map(),D=new Map(),cnt=0;for(let k=0;k<n**(n-2);k++){let [p,d,diam]=key(prufer(n,k));if(diam!==5)continue;P.set(p,(P.get(p)||0)+1);D.set(d,(D.get(d)||0)+1);cnt++}let pp=new Map(),dd=new Map(),sh=0;for(let i=2;i<=n-4;i++){let j=n-2-i;for(let a0 of partitions(i))for(let b0 of partitions(j)){let a=a0.map(x=>x-1),b=b0.map(x=>x-1);if(!a.some(x=>x>0)||!b.some(x=>x>0))continue;let [p,d,diam]=key(graphSeq(a,b));if(diam!==5)throw Error("diam");let w=fact(n)/autside(a)/autside(b)/2;pp.set(p,(pp.get(p)||0)+w);dd.set(d,(dd.get(d)||0)+w);sh++}}for(let [k,v] of P)if(pp.get(k)!==v)throw Error("P mismatch "+n);for(let [k,v] of D)if(dd.get(k)!==v)throw Error("D mismatch "+n);if(P.size!==pp.size||D.size!==dd.size)throw Error("keys");console.log({n,cnt,P:P.size,D:D.size,orderedShapes:sh})}
// Observed exact outputs on V8, 6,7,8 respectively:
// {n:6,cnt:360,P:1,D:1,orderedShapes:1}
// {n:7,cnt:7560,P:2,D:2,orderedShapes:4}
// {n:8,cnt:112560,P:7,D:7,orderedShapes:12}
// Integers here <2^53; half-counts exact dyadic. No claim arbitrary large n precision.
