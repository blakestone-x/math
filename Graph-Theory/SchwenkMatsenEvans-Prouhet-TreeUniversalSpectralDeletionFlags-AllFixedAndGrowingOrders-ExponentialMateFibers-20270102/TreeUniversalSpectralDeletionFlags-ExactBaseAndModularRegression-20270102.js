// Exact base polynomial + modular exact deletion-profile regression.
const shape=["((x((xx)(xx)))((x(x(xx)))(x(x((x(xx))(x(xx)))))))","(((x(xx))(x(xx)))(x((x(x(xx)))(x(x((xx)(xx)))))))"];
function assert(x,msg){if(!x)throw Error(msg)}
function parse(s){let i=0;function rec(){const c=s[i++];if(c==="x")return [];assert(c==="(","open");const u=rec(),v=rec();assert(s[i++]===")","close");return [u,v]}let t=rec();assert(i===s.length,"trailing");return t}
const L=shape.map(parse),leaves=t=>t.length?t.map(leaves).reduce((a,b)=>a+b,0):1;
assert(L.every(t=>leaves(t)===17),"leaf count");
assert(L[0].map(leaves).sort().join(",")==="12,5"&&L[1].map(leaves).sort().join(",")==="11,6","nonisomorphism");
// Key 10000*i+100*j+k encodes a^i b^j w^k; exponents <100.
const mon=k=>new Map([[k,1n]]);
function add(a,b,sign=1n){const c=new Map(a);for(const [k,v] of b){const t=(c.get(k)||0n)+sign*v;if(t)c.set(k,t);else c.delete(k)}return c}
function mul(a,b){const c=new Map;for(const [i,x] of a)for(const [j,y] of b)c.set(i+j,(c.get(i+j)||0n)+x*y);return c}
function poly(t){if(!t.length)return [mon(10000),mon(0)];const [fu,bu]=poly(t[0]),[fv,bv]=poly(t[1]),B=mul(fu,fv);
return [add(mul(mon(100),B),mul(mon(1),add(mul(bu,fv),mul(fu,bv))),-1n),B]}
const [f0,b0]=poly(L[0]),[f1,b1]=poly(L[1]);
assert(add(f0,f1,-1n).size===0&&add(b0,b1,-1n).size===0,"exact base identity");
assert(f0.size===73&&b0.size===64,"term counts");
function binom(n,k){let a=1;for(let i=1;i<=k;i++)a=a*(n+1-i)/i;return a}
// Use a separate actual graph/profile computation; exact arithmetic mod a prime.
// For every deletion set of order <=k, evaluate each of four polynomials.
function gadget(k,parity){const M=k+1;let kids=[];for(let s=parity;s<=M;s+=2){
const t=Array.from({length:M},(_,i)=>L[+(i<s)]);
for(let j=0;j<binom(M,s);j++)kids.push(t);
}return kids}
function flatten(t){let nodes=[];function rec(u){const child=u.map(rec);nodes.push(child);return nodes.length-1}rec(t);return nodes}
function freq(k,parity,seed){const V=flatten(gadget(k,parity)),N=V.length,P=1000003;
assert(N===1+2**k*(1+33*(k+1)),"order");
const xx=Array.from({length:N+2},(_,d)=>(seed*(d+1)**2+17*(d+1)+271)%P),w=(7919*seed+53)%P;
const eta=new Int8Array(N),F0=new Float64Array(N),F1=new Float64Array(N),B=new Float64Array(N);
const mark=new Uint8Array(N),tab=Array.from({length:k+1},()=>new Map);
function run(j){for(let i=0;i<N;i++){const C=V[i];if(mark[i]){eta[i]=0;let p=1;for(const c of C)p=p*F0[c]%P;F0[i]=F1[i]=p;B[i]=0;continue}
eta[i]=1;let p=1,h=0,r=0;
for(const c of C){h+=eta[c];r=(r*F1[c]+p*B[c])%P;p=p*F1[c]%P;}
B[i]=p;F0[i]=(xx[h]*p%P-w*r%P+P)%P;F1[i]=(xx[h+1]*p%P-w*r%P+P)%P;}
let i=N-1,key=[eta[i],F0[i],F1[i],B[i]].join(","),m=tab[j];m.set(key,(m.get(key)||0)+1);}
function enumerate(lo,j){run(j);if(j===k)return;for(let v=lo;v<N;v++){mark[v]=1;enumerate(v+1,j+1);mark[v]=0}}
enumerate(0,0);return tab}
for(let k=0;k<=2;k++)for(let seed of [1237,6989]){
const a=freq(k,0,seed),b=freq(k,1,seed);
for(let j=0;j<=k;j++){assert(a[j].size===b[j].size,"map size");for(const [u,v] of a[j])assert(v===b[j].get(u),"profile multiset")}}
console.log("PASS full integer-polynomial base (73,64 terms); k=0,1,2, two modular evaluations each, all entire deletion-profile multisets.");
