// Exact labeled-graph count and transversal-state regression; run with Node.js.
function assert(b,s){if(!b)throw Error(s)}
function edges(n){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);return E}
function pop(x){let c=0;while(x){x&=x-1;c++}return c}
function bit(x){return 1n<<BigInt(x)}
function update(F,B,p){let G=F;for(let s=0;s<(1<<p);s++)if(F&bit(s))for(let a=B&~s;a;a&=a-1)G|=bit(s|(a&-a));return G}
function matchings(V){if(!V.length)return [[]];let out=[];for(let j=1;j<V.length;j++)for(let M of matchings(V.filter((x,i)=>i!==0&&i!==j)))out.push([[V[0],V[j]],...M]);return out}
function lex(e,f){return e[0]-f[0]||e[1]-f[1]}
function pair(i,j){return i<j?[i,j]:[j,i]}
function add(D,key,c){D.set(key,(D.get(key)||0n)+c)}
function rank(F,s){let r=0;for(let t=s;;t=(t-1)&s){if(F&bit(t))r=Math.max(r,pop(t));if(!t)break}return r}
function count(n,k){let ans=new Map();for(let r=0;r<=Math.min(k,n>>1);r++){let p=2*r,E=edges(p);
for(let M of matchings(Array.from({length:p},(_,i)=>i))){let me=[];for(let e of M)for(let x of e)me[x]=e;
let extra=E.filter(e=>lex(e,me[e[0]])!==0&&(lex(me[e[0]],e)<0||lex(me[e[1]],e)<0));
let A=Array.from({length:p+1},(_,j)=>{let B=0;for(let i=0;i<p;i++)if(lex(me[i],pair(i,j-.5))<0)B|=1<<i;return B});
let D=new Map([["0,1,0",1n]]);
for(let l=0;l<n;l++){let N=new Map();for(let [key,c]of D){let [j,f,m]=key.split(","),F=BigInt(f);j=+j;m=+m;if(j<p)add(N,[j+1,F,m].join(","),c);for(let B=A[j];;B=(B-1)&A[j]){add(N,[j,update(F,B,p),m+pop(B)].join(","),c);if(!B)break}}D=N}
for(let h=0;h<(1<<extra.length);h++){let H=M.concat(extra.filter((e,i)=>h>>i&1));let ind=[];for(let s=0;s<(1<<p);s++)if(H.every(([a,b])=>!((s>>a&1)&&(s>>b&1))))ind.push(s);
for(let [key,c]of D){let [j,f,m]=key.split(",");if(+j!==p)continue;let F=BigInt(f);let t=p-Math.max(...ind.map(s=>pop(s)-rank(F,s)));if(t<=k)add(ans,[t,+m+H.length].join(","),c)}}}}
return ans}
function brute(n){let E=edges(n),ans=new Map();for(let h=0;h<(1<<E.length);h++){let H=E.filter((e,i)=>h>>i&1),t=n;for(let s=0;s<(1<<n);s++)if(pop(s)<t&&H.every(([a,b])=>(s>>a&1)||(s>>b&1)))t=pop(s);add(ans,[t,H.length].join(","),1n)}return ans}
let g=0, comparisons=0;
for(let n=0;n<=6;n++){let B=brute(n);g+=2**edges(n).length;for(let k=0;k<=n;k++){let D=count(n,k);for(let[key,v]of B){let t=+key.split(",")[0];assert((D.get(key)||0n)===(t<=k?v:0n),"mismatch "+n+" "+k+" "+key);comparisons++}for(let[key,v]of D)assert(v===(B.get(key)||0n),"spurious "+key)}}
let families=0;for(let p=0;p<=3;p++)for(let q=0;q<=4;q++){for(let code=0;code<2**(p*q);code++){let A=Array.from({length:q},(_,i)=>code>>(i*p)&((1<<p)-1));let F=1n;for(let B of A)F=update(F,B,p);let ok=false;for(let z=0;z<(1<<q);z++)if(pop(z)<=p){let G=1n;for(let j=0;j<q;j++)if(z>>j&1)G=update(G,A[j],p);if(G===F){ok=true;break}}assert(ok,"compression");families++}}
console.log("PASS",g,"labeled graph masks,",comparisons,"histogram comparisons,",families,"bipartite compression cases");
