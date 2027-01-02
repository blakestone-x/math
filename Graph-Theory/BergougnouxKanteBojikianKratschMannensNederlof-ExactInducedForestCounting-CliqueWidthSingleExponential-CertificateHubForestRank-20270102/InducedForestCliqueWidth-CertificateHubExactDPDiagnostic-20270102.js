// Exact integer diagnostic for certificate-hub induced forest DP (uncompressed).
// Standard Node.js. The general rank compression is proved separately.
function assert(b,s){if(!b)throw Error(s)}
let seed=902103;function R(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
const K=4;
function leaf(i,id){return{op:"leaf",i,V:[id],lab:new Map([[id,i]]),E:[]}}
function un(a,b){return{op:"union",a,b,V:[...a.V,...b.V],lab:new Map([...a.lab,...b.lab]),E:[...a.E,...b.E]}}
function rel(a,i,j){let lab=new Map(a.lab);for(let v of a.V)if(lab.get(v)===i)lab.set(v,j);return{op:"rel",a,i,j,V:a.V,lab,E:a.E}}
function join(a,i,j){let X=a.V.filter(v=>a.lab.get(v)===i),Y=a.V.filter(v=>a.lab.get(v)===j);if(!X.length||!Y.length||a.E.some(([u,v])=>(X.includes(u)&&Y.includes(v))||(Y.includes(u)&&X.includes(v))))return a;return{op:"join",a,i,j,V:a.V,lab:a.lab,E:[...a.E,...X.flatMap(u=>Y.map(v=>[u,v]))]}}
function randomExpr(n){let nodes=Array.from({length:n},(_,id)=>leaf(R(K),id));while(nodes.length>1){let a=nodes.splice(R(nodes.length),1)[0],b=nodes.splice(R(nodes.length),1)[0];a=un(a,b);for(let q=0;q<4;q++){let i=R(K),j=(i+1+R(K-1))%K;a=R(3)?join(a,i,j):rel(a,i,j)}nodes.push(a)}return nodes[0]}
function add(D,s,p,b,c,w=1n){let key=JSON.stringify([s,p,b,c]);D.set(key,(D.get(key)||0n)+w)}
function part(B,find){let names=new Map();return B.map(x=>x<0?-1:(names.has(find(x))?names.get(find(x)):(names.set(find(x),names.size),names.size-1)))}
function forestDSU(N){let p=Array.from({length:N},(_,i)=>i);function f(x){while(p[x]!==x)x=p[x];return x}return{f,merge(x,y){x=f(x);y=f(y);if(x===y)return false;p[y]=x;return true}}}
function present(s){return s===1||s===2}
function size(s){return s===0?0:s===1?1:2}
function statesFor(a){let S=[];function go(i,s){if(i===K){S.push(s);return}let x=a[i];if(x>=2){go(i+1,[...s,2]);go(i+1,[...s,3])}else go(i+1,[...s,x])}go(0,[]);return S}
function mergeRule(par,arr,flags,addNode,connect){let v=arr.filter(z=>z.s!==0);if(!v.length)return -1;if(par===1)return v[0].id;if(par===3){if(v.some(z=>z.s===2))throw 0;return -1}
if(v.some(z=>z.s===3))throw 0;let h=v.find(z=>z.s===2)?.id??addNode();for(let z of v)if(z.id!==h)connect(h,z.id);return h}
function transition(T,aa,bb,par){
 let a=aa[0],ap=aa[1],b=bb?.[0],bp=bb?.[1],c=aa[3]+(bb?.[3]||0),N=2*K+K+2,ds=forestDSU(N),A=a.map((s,i)=>present(s)?i:-1),B=b?b.map((s,i)=>present(s)?K+i:-1):[],next=2*K;
 function load(P,X){let seen=new Map();for(let i=0;i<K;i++)if(X[i]>=0){let root=P[i];if(seen.has(root))ds.merge(X[i],seen.get(root));else seen.set(root,X[i])}}
 load(ap,A);if(b)load(bp,B);
 function addNode(){c++;return next++}
 function conn(i,j){if(!ds.merge(i,j))throw 0;c--}
 let Q=A.slice();
 try{
 if(T.op==="union"){for(let i=0;i<K;i++){if(size(par[i])!==Math.min(2,size(a[i])+size(b[i])))return null;Q[i]=mergeRule(par[i],[{s:a[i],id:A[i]},{s:b[i],id:B[i]}],null,addNode,conn)}}
 else if(T.op==="rel"){let {i,j}=T;if(par[i]!==0||size(par[j])!==Math.min(2,size(a[i])+size(a[j])))return null;for(let t=0;t<K;t++)if(t!==i&&t!==j&&par[t]!==a[t])return null;Q[i]=-1;Q[j]=mergeRule(par[j],[{s:a[i],id:A[i]},{s:a[j],id:A[j]}],null,addNode,conn)}
 else if(T.op==="join"){let{i,j}=T;if(a[i]===0||a[j]===0){if(par.some((s,t)=>s!==a[t]))return null}
 else{if(size(a[i])===2&&size(a[j])===2)return null;for(let t=0;t<K;t++)if(t!==i&&t!==j&&par[t]!==a[t])return null;
 if(a[i]===1&&a[j]===1){if(par[i]!==1||par[j]!==1)return null;conn(A[i],A[j])}
 else{if(a[i]===1)[i,j]=[j,i];if(a[i]!==2||par[i]!==3||par[j]!==1)return null;conn(A[i],A[j]);Q[i]=-1}}
 }
 else throw Error("op")
 }catch(e){if(e===0)return null;throw e}
 return[par,part(Q,ds.f),aa[2]+(bb?.[2]||0),c]
}
function brute(T){let D=new Map(),n=T.V.length;for(let mask=0;mask<(1<<n);mask++){let V=T.V.filter((v,i)=>mask>>i&1),arr=Array.from({length:K},(_,i)=>V.filter(v=>T.lab.get(v)===i));for(let s of statesFor(arr.map(z=>z.length))){let ds=forestDSU(n+K),idx=new Map(V.map((v,i)=>[v,i])),c=V.length,ok=true;
  for(let[u,v]of T.E)if(idx.has(u)&&idx.has(v)){if(!ds.merge(idx.get(u),idx.get(v))){ok=false;break}c--}
  let B=Array(K).fill(-1);if(!ok)continue;
  for(let i=0;i<K;i++)if(s[i]===1)B[i]=idx.get(arr[i][0]);else if(s[i]===2){B[i]=n+i;c++;for(let v of arr[i]){if(!ds.merge(B[i],idx.get(v))){ok=false;break}c--}if(!ok)break}
  if(ok)add(D,s,part(B,ds.f),V.length,c)
 }}return D}
let checks=0,nodes=0,rootSubsets=0;
function dp(T){let D=new Map();if(T.op==="leaf"){let s=Array(K).fill(0),p=Array(K).fill(-1);add(D,s,p,0,0);s=s.slice();p=p.slice();s[T.i]=1;p[T.i]=0;add(D,s,p,1,1)}
else{let A=dp(T.a),B=T.b?dp(T.b):new Map([["null",1n]]);for(let [ka,va]of A)for(let[kb,vb]of B){let a=JSON.parse(ka),b=JSON.parse(kb);let caps=a[0].map(size);if(T.op==="union")caps=caps.map((c,i)=>Math.min(2,c+size(b[0][i])));else if(T.op==="rel"){caps[T.j]=Math.min(2,caps[T.i]+caps[T.j]);caps[T.i]=0}
for(let par of statesFor(caps)){let v=transition(T,a,b,par);if(v)add(D,...v,va*vb)}}}
let E=brute(T);assert(D.size===E.size,"key count "+T.op+" "+D.size+" "+E.size);for(let[k,v]of E){assert(D.get(k)===v,"entry "+T.op+" "+k);checks++}nodes++;return D}
for(let t=0;t<180;t++){let n=1+R(9),T=randomExpr(n);dp(T);rootSubsets+=2**n}
console.log("PASS",nodes,"expression nodes,",checks,"exact partial certificate-state entries,",rootSubsets,"final vertex masks");

function pc(n){let c=0;while(n){n&=n-1;c++}return c}
function wedge(a,b){if(a&b)return 0;let sign=1;for(let x=a;x;x&=x-1)if(pc(b&((x&-x)-1))&1)sign=-sign;return sign}
function mul(a,b){let c=new Map();for(let[x,u]of a)for(let[y,v]of b){let s=wedge(x,y);if(s)c.set(x|y,(c.get(x|y)||0n)+BigInt(s)*u*v)}for(let[x,u]of c)if(!u)c.delete(x);return c}
function addM(a,m,c){a.set(m,(a.get(m)||0n)+c)}
function edge(u,v){let a=new Map();for(let [i,s]of [[u,1n],[v,-1n]])for(let[j,t]of [[u,1n],[v,-1n]]){let x=1<<(2*i),y=1<<(2*j+1);addM(a,x|y,s*t*BigInt(wedge(x,y)))}addM(a,3<<(2*u)|3<<(2*v),-1n);return a}
function parts(b){let out=[];function go(a,max){if(a.length===b){out.push(a);return}for(let i=0;i<=max+1;i++)go([...a,i],Math.max(i,max))}go([],-1);return out}
function forest(p){let E=[],m=new Map();for(let i=0;i<p.length;i++){if(m.has(p[i]))E.push([i,m.get(p[i])]);else m.set(p[i],i)}return E}
function feature(p){let F=new Map([[0,1n]]);for(let[u,v]of forest(p))F=mul(F,edge(u,v));return F}
function rootTop(A,B,b){let c=0n,top=(1<<(2*b))-1;for(let[x,u]of A)for(let[y,v]of B){let s=wedge(x,y);if(!s)continue;let z=top^(x|y),ok=true;for(let i=0;i<b;i++){let a=z>>(2*i)&3;if(a!==0&&a!==3){ok=false;break}}if(ok)c+=BigInt(s)*u*v}return c}
let pairs=0;for(let b=0;b<=5;b++){let P=parts(b),F=P.map(feature),E=P.map(forest);for(let i=0;i<P.length;i++)for(let j=0;j<P.length;j++){let d=forestDSU(b),ok=true;for(let[u,v]of E[i].concat(E[j]))if(!d.merge(u,v))ok=false;assert(rootTop(F[i],F[j],b)===(ok?1n:0n),"feature pair "+b+" "+i+" "+j);pairs++}}
console.log("PASS",pairs,"exact partition compatibility feature pairs, with repeated edges retained");
