/* Local rank-36 O30 dense v12 exterior certificates only; no ambient seed search. */
function simplekernels(n){
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<3){let k=adj[u];if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];adj[u]|=1<<v;adj[v]|=1<<u;D[u]++}fill(i+1,k-j)}for(let j=0;j<Math.min(k,L.length);j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,3-D[v])}
rec(0);return reps}

function multis(n){
let ret=[],seen=new Set(),deg=Array(n).fill(0),E=[];
function filler(v){if(v===n){let G=E.map(x=>x.slice());let key=a=>a.map(([x,y])=>x*n+y).sort((a,b)=>a-b).join(',');if(seen.has(key(G)))return;ret.push(G);let p=[];function perms(){if(p.length===n){seen.add(key(G.map(([x,y])=>[Math.min(p[x],p[y]),Math.max(p[x],p[y])])));return}for(let u=0;u<n;u++)if(!p.includes(u)){p.push(u);perms();p.pop()}}perms();return}
function ns(u,k){if(!k){filler(v+1);return}for(let w=u;w<n;w++)if(deg[w]<3){E.push([v,w]);deg[w]++;ns(w,k-1);deg[w]--;E.pop()}}
ns(v+1,3-deg[v]);if(deg[v]<=1){E.push([v,v]);ns(v+1,1-deg[v]);E.pop()}}
filler(0);return ret}

function sweep(kernels,n,low,limit,want,omit){
 const ans=[];for(let E0 of kernels){let num=0,ok=0,L=[];
 function rec(i,u){if(i===E0.length){if(u)return;let E=[],p=n;
  for(let j=0;j<E0.length;j++){let[x,b]=E0[j];for(let k=0;k<L[j];k++){E.push([x,p]);x=p++;}E.push([x,b]);}
  let N=n+low,A=Array.from({length:N},()=>[]),seen=new Set();
  for(let[x,y]of E){let key=100*Math.min(x,y)+Math.max(x,y);if(x===y||seen.has(key))return;seen.add(key);A[x].push(y);A[y].push(x);}
  function short(x,src,prev,d){if(d===5)return false;return A[x].some(y=>y!==prev&&(y===src||short(y,src,x,d+1)))}
  if(A.some((_,a)=>short(a,a,-1,0)))return;
  num++;
  function forest(S){let par=Array.from({length:N},(_,i)=>i);function r(x){while(par[x]!==x)x=par[x];return x}for(let[a,b]of E)if((S>>a&1)&&(S>>b&1)){let x=r(a),y=r(b);if(x===y)return false;par[x]=y;}return true}
  function find(i,S,j){if(!forest(S))return false;if(j===want)return !omit||Math.floor(S/(1<<n))!==((1<<low)-1);
    for(let k=i;k<E.length;k++){let[a,b]=E[k],m=(1<<a)|(1<<b);if(!(S&m)&&find(k+1,S|m,j+1))return true}return false}
  if(find(0,0,0))ok++;else ans.push({bad:E});
  return;}
 for(let z=0;z<=Math.min(u,limit);z++){L.push(z);rec(i+1,u-z);L.pop()}}
 rec(0,low);ans.push([num,ok]);}
 return ans
}
function ports16(T){let n=T.length;
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<T[u]){let k=adj[u]+(T[u]<<n);if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function would(v,u){let reached=1<<v,front=reached;for(let j=0;j<4;j++){let next=0;for(let x=0;x<n;x++)if(front>>x&1)next|=adj[x];if(next>>u&1)return true;front=next&~reached;if(!front)return false;reached|=front}return false}
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];let added=0;for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];if(would(v,u))break;adj[u]|=1<<v;adj[v]|=1<<u;D[u]++;added++}fill(i+1,k-j)}for(let j=0;j<added;j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,T[v]-D[v])}
rec(0);return reps}


function trial(G,n,want,hub=-1,attachments=[]){let all=G.concat(attachments.map(x=>[x,hub])),cache=new Map();
function F(S){if(cache.has(S))return cache.get(S);let p=Array.from({length:n+(hub>=0?1:0)},(_,i)=>i);function r(x){while(p[x]!==x)x=p[x];return x}for(let[a,b]of all)if((S>>a&1)&&(S>>b&1)){let x=r(a),y=r(b);if(x===y){cache.set(S,false);return false}p[x]=y}cache.set(S,true);return true}
function sr(i,S,k){if(!F(S))return false;if(k===want)return true;for(let j=i;j<G.length;j++){let[a,b]=G[j],m=(1<<a)|(1<<b);if(!(S&m)&&sr(j+1,S|m,k+1))return true}return false}
return sr(0,hub<0?0:1<<hub,0)}
function assert(t){if(!t)throw new Error('local certificate failure')}
const C=multis(6);
for(let [low,limit,omit,expect] of [[7,7,false,936],[8,2,true,2216]]){
 const rows=sweep(C,6,low,limit,5,omit);
 assert(rows.every(Array.isArray));
 const counts=rows.reduce((x,y)=>[x[0]+y[0],x[1]+y[1]],[0,0]);
 assert(counts[0]===expect&&counts[1]===expect);
 console.log('degree-two count',low,'admissible exterior profiles and matches',counts);
}
const Ncases=ports16([2,2,...Array(14).fill(3)]);
assert(Ncases.length===7);
for(const N of Ncases){
 assert(N.length===23);
 let count=0;
 for(let i=0;i<N.length;i++)for(let j=i+1;j<N.length;j++){
   const E=[];
   for(let k=0;k<N.length;k++){
     const [a,b]=N[k];
     if(k===i||k===j){let z=k===i?16:17;E.push([a,z],[z,b]);}else E.push([a,b]);
   }
   assert(trial(E,18,6));count++;
 }
 assert(count===253);
}
console.log('two-port ordinary order 16:',Ncases.length,'types, 253 possible pairs of marked links each, all pass');
