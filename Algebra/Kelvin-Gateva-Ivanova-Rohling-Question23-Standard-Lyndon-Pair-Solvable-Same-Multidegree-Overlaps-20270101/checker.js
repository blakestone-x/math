// Exact characteristic-free integer certificate for two Lyndon pairs.
const lex=(a,b)=>a<b?-1:a>b?1:0;
const assert=(x,m)=>{if(!x)throw Error(m)};
const ly=w=>{for(let i=1;i<w.length;i++)if(w>=w.slice(i)+w.slice(0,i))return false;return true};
const proper=w=>{let s=new Set();for(let i=0;i<w.length;i++)for(let j=i+1;j<=w.length;j++){let z=w.slice(i,j);if(z!=w&&ly(z))s.add(z)}return s};
function add(P,w,c){let x=(P.get(w)||0n)+c;if(x)P.set(w,x);else P.delete(w)}
function br(P,Q){let R=new Map();for(let[u,c]of P)for(let[v,d]of Q){add(R,u+v,c*d);add(R,v+u,-c*d)}return R}
let cache=new Map();
function bracket(w){if(cache.has(w))return cache.get(w);let P;if(w.length==1)P=new Map([[w,1n]]);else{let j=1;while(!ly(w.slice(j)))j++;assert(ly(w.slice(0,j)),"Lyndon factor");P=br(bracket(w.slice(0,j)),bracket(w.slice(j)))}assert([...P.keys()].sort()[0]==w&&P.get(w)==1n,"monic leading");cache.set(w,P);return P}
function reduce(P,W){let n=0;while(P.size){let w=[...P.keys()].sort()[0],u=W.find(v=>w.includes(v));assert(u,"nonzero normal leading "+w);let j=w.indexOf(u),c=P.get(w);for(let [v,d]of bracket(u))add(P,w.slice(0,j)+v+w.slice(j+u.length),-c*d);n++}return n}
function vec(n,i=-1,c=1n){return Array.from({length:n},(_,j)=>j==i?c:0n)}
function model(N,entries,W){let n=N.length,T=Array.from({length:n},()=>Array.from({length:n},()=>vec(n)));
for(let [a,b,c,s]of entries){let i=N.indexOf(a),j=N.indexOf(b),k=N.indexOf(c);assert(i>=0&&j>=0&&k>=0&&i!=j,"entry");T[i][j][k]=BigInt(s);T[j][i][k]=-BigInt(s)}
function op(u,v){let z=vec(n);for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(u[i]&&v[j])for(let k=0;k<n;k++)z[k]+=u[i]*v[j]*T[i][j][k];return z}
function val(w){if(w.length==1)return vec(n,N.indexOf(w));let j=1;while(!ly(w.slice(j)))j++;return op(val(w.slice(0,j)),val(w.slice(j)))}
let checks=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++){let x=vec(n,i),y=vec(n,j),z=vec(n,k),p=op(op(x,y),z),q=op(op(y,z),x),r=op(op(z,x),y);assert(p.every((v,l)=>v+q[l]+r[l]==0n),"Jacobi");checks++}
for(let w of N)assert(val(w).every((v,j)=>v==(N[j]==w?1n:0n)),"atom "+w);
for(let w of W)assert(val(w).every(v=>v==0n),"relation "+w);
return checks}
function check(N,expect,entries,u0,v0,l0){
let S=new Set(N);for(let w of N){assert(ly(w),"atom not Lyndon");for(let z of proper(w))assert(S.has(z),"closure")}
let W=new Set(),pairTests=0;
for(let u of N)for(let v of N)if(u<v){pairTests++;let w=u+v;if(!S.has(w)&&[...proper(w)].every(z=>S.has(z)))W.add(w)}
W=[...W].sort();assert(W.join(",")==expect,"W mismatch");
let overlaps=0,steps=0,exampleSteps=-1,exampleOmega="";
for(let u of W)for(let v of W)for(let j=1;j<Math.min(u.length,v.length);j++)if(u.slice(-j)==v.slice(0,j)){
let w=u+v.slice(j),P=new Map();
for(let[z,c]of bracket(u))add(P,z+v.slice(j),c);
for(let[z,c]of bracket(v))add(P,u.slice(0,-j)+z,-c);
let n=reduce(P,W);overlaps++;steps+=n;
if(u==u0&&v==v0){assert(w.split("").sort().join("")==l0.split("").sort().join(""),"multidegree");exampleSteps=n;exampleOmega=w;let hits=[];for(let v of W)for(let j=0;j+v.length<=w.length;j++)if(w.slice(j,j+v.length)==v)hits.push([j,v]);assert(hits.length==2&&hits.some(([j,z])=>j==0&&z==u0)&&hits.some(([j,z])=>j+z.length==w.length&&z==v0),"2-chain")}
}
assert(exampleSteps>=0,"missing example");
let jac=model(N,entries,W);
console.log(JSON.stringify({atoms:N.length,W:W.length,pairTests,overlaps,integerReductionSteps:steps,JacobiOrderedTriples:jac,atomImageChecks:N.length,relationImageChecks:W.length,exampleOmega,exampleAtom:l0,exampleSteps,atomLowerInDeglex:l0>exampleOmega}));
}
check(["a","b","c","ab","ac","bc","aab","abc","aabc"],"aaab,aabaabc,aabab,aabcab,aac,ababc,abac,abb,abcac,abcb,acb,acc,bbc,bcc",[
["a","b","ab",1],["a","c","ac",1],["b","c","bc",1],["a","ab","aab",1],["a","bc","abc",1],["ab","c","abc",1],["a","abc","aabc",1],["aab","c","aabc",1]
],"aac","acb","aabc");
check(["a","b","c","ac","bc","acb","bbc","bcc","acbb","acbbc"],"aac,ab,acacb,acbacbb,acbbacbbc,acbbb,acbbcb,acbc,acc,bbbc,bbcbc,bbcc,bcbcc,bccc",[
["a","c","ac",1],["b","c","bc",1],["ac","b","acb",1],["b","bc","bbc",1],["bc","c","bcc",1],["acb","b","acbb",1],["ac","bbc","acbbc",1],["acb","bc","acbbc",1],["acbb","c","acbbc",1],["a","bc","acb",-1],["a","bbc","acbb",1]
],"ab","bbcc","acbbc");
console.log("PASS: all overlaps and Lie tables exact over the integers.");