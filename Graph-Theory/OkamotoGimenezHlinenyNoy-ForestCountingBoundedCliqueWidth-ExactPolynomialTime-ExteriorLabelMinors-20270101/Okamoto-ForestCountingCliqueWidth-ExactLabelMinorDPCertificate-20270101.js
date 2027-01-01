// Independent real integer implementation of the label-minor forest DP.
// Transformations here use complementary Laplace minors (shift) and permutation signs (relabel).
// The comparison uses the direct signed determinant–matching formula, not a second DP.
function det(a){let n=a.length;if(!n)return 1n;let b=a.map(x=>x.map(BigInt)),p=1n,s=1n;for(let i=0;i<n-1;i++){let j=i;while(j<n&&b[j][i]===0n)j++;if(j===n)return 0n;if(j!==i){[b[i],b[j]]=[b[j],b[i]];s=-s}for(let k=i+1;k<n;k++)for(let l=i+1;l<n;l++){let z=b[k][l]*b[i][i]-b[k][i]*b[i][l];if(z%p)throw Error("Bareiss");b[k][l]=z/p}for(let k=i+1;k<n;k++)b[k][i]=0n;p=b[i][i]}return s*b[n-1][n-1]}
function match(adj,S,w,y,cache){if(!S)return 1n;if(cache.has(S))return cache.get(S);let b=S&-S,i=31-Math.clz32(b),r=S^b,v=w[i]*match(adj,r,w,y,cache);for(let t=adj[i]&r;t;t&=t-1)v-=y*match(adj,r^(t&-t),w,y,cache);cache.set(S,v);return v}
function formula(adj,y){let n=adj.length,all=(1<<n)-1,w=adj.map(a=>BigInt(a.toString(2).replace(/0/g,"").length)+y),cache=new Map(),s=0n;for(let S=0;S<=all;S++){let v=[];for(let t=S;t;t&=t-1)v.push(31-Math.clz32(t&-t));let d=det(v.map(i=>v.map(j=>adj[i]>>j&1)));s+=(v.length&1?-1n:1n)*d*match(adj,all^S,w,y,cache)}return s}
const k=3,all=(1<<k)-1,els=Array.from({length:all+1},(_,a)=>Array.from({length:k},(_,i)=>i).filter(i=>a>>i&1)),minor=[],idx=new Map();
for(let i=0;i<=all;i++)for(let j=0;j<=all;j++)if(els[i].length===els[j].length){idx.set(i+","+j,minor.length);minor.push([i,j])}const D=minor.length,zero=()=>Array(D).fill(0n),id=(i,j)=>idx.get(i+","+j);
function sign(i,p){let s=0;for(let a=0;a<els[i].length;a++)if(p>>els[i][a]&1)s+=a+1;return s&1?-1n:1n}
const comb=minor.map(([i,j])=>{let a=[];for(let p=i;;p=(p-1)&i){for(let q=j;;q=(q-1)&j){if(els[p].length===els[q].length)a.push([id(p,q),id(i^p,j^q),sign(i,p)*sign(j,q)]);if(!q)break}if(!p)break}return a;});
function unite(a,b){return comb.map(L=>L.reduce((s,[i,j,sg])=>s+sg*a[i]*b[j],0n))}
function shift(v,a,b){let K=Array.from({length:k},(_,i)=>Array.from({length:k},(_,j)=>Number(i===a&&j===b||i===b&&j===a))),r=zero();for(let c=0;c<D;c++)if(v[c]){let[i,j]=minor[c];for(let p=i;;p=(p-1)&i){for(let q=j;;q=(q-1)&j){if(els[p].length===els[q].length){let f=det(els[i^p].map(x=>els[j^q].map(z=>K[x][z])));r[id(p,q)]+=v[c]*f*sign(i,p)*sign(j,q)}if(!q)break}if(!p)break}}return r}
function remap(i,a,b){let l=els[i].map(x=>x===a?b:x);if(new Set(l).size!==l.length)return null;let s=1n,m=0;for(let x=0;x<l.length;x++){m|=1<<l[x];for(let y=x+1;y<l.length;y++)if(l[x]>l[y])s=-s}return [m,s]}
function relabel(v,a,b){let r=zero();for(let c=0;c<D;c++)if(v[c]){let[i,j]=minor[c],u=remap(i,a,b),w=remap(j,a,b);if(u&&w)r[id(u[0],w[0])]+=v[c]*u[1]*w[1]}return r}
function add(T,p,a,m=1n){let key=p.join(","),v=T.get(key);if(!v){v=zero();T.set(key,v)}for(let i=0;i<D;i++)v[i]+=m*a[i]}
const counts=s=>s.split(",").map(Number);
function dp(e,adj,y){let [op,a,b]=e,T=new Map(),z=Array(k).fill(0);
 if(op==="leaf"){let deg=adj[a].toString(2).replace(/0/g,"").length,v=zero();v[id(0,0)]=y+BigInt(deg);v[id(1<<b,1<<b)]=-1n;add(T,z,v);z[b]=1;v=zero();v[id(0,0)]=1n;add(T,z,v);return T}
 if(op==="union"){for(let [s,v] of dp(a,adj,y))for(let [t,w] of dp(b,adj,y)){let p=counts(s),q=counts(t);add(T,p.map((x,i)=>x+q[i]),unite(v,w))}return T}
 let [x,j]=b;for(let[s,v]of dp(a,adj,y)){let p=counts(s);
 if(op==="rel"){p[j]+=p[x];p[x]=0;add(T,p,relabel(v,x,j));}
 else{let r=shift(v,x,j),c=1n;for(let h=0;h<=Math.min(p[x],p[j]);h++){let q=p.slice();q[x]-=h;q[j]-=h;add(T,q,r,c);let v2=c*BigInt(p[x]-h)*BigInt(p[j]-h)*(-y);if(v2%BigInt(h+1))throw Error("matching division");c=v2/BigInt(h+1)}}
 }return T}
let seed=12981731;function rand(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)/4294967296}
function make(l,r,adj){if(r-l===1)return [["leaf",l,Math.floor(rand()*k)],[/* labels initialized below */]];throw Error("unused")}
function expr(l,r,adj,labels){let e;
 if(r-l===1){labels[l]=Math.floor(rand()*k);e=["leaf",l,labels[l]];}
 else{let m=l+1+Math.floor(rand()*(r-l-1));e=["union",expr(l,m,adj,labels),expr(m,r,adj,labels)]}
 for(let t=0;t<5;t++){let a=Math.floor(rand()*k),b=Math.floor(rand()*k);if(a===b)continue;if(rand()<.6){let I=[],J=[];for(let i=l;i<r;i++){if(labels[i]===a)I.push(i);if(labels[i]===b)J.push(i)}if(I.some(i=>J.some(j=>adj[i]>>j&1)))continue;for(let i of I)for(let j of J){adj[i]|=1<<j;adj[j]|=1<<i}e=["join",e,[a,b]]}else{for(let i=l;i<r;i++)if(labels[i]===a)labels[i]=b;e=["rel",e,[a,b]]}}
 return e;
}
let ntest=0;for(let n=1;n<=10;n++)for(let j=0;j<40;j++){let adj=Array(n).fill(0),labels=Array(n),e=expr(0,n,adj,labels),y=BigInt(j%4),d=dp(e,adj,y).get(Array(k).fill(0).join(","))[id(0,0)],f=formula(adj,y);if(d!==f)throw Error("DP differs "+n+","+j+","+y+","+d+","+f);ntest++}
console.log("PASS",ntest,"deterministically generated 3-expression values versus direct signed formula.");
