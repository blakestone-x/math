'use strict';
const assert=(b,m)=>{if(!b)throw Error(m)};
function run(p){
 const N=p**3,vec=Array.from({length:N},(_,i)=>[i%p,Math.floor(i/p)%p,Math.floor(i/p**2)]),mod=x=>((x%p)+p)%p,idx=x=>mod(x[0])+p*mod(x[1])+p**2*mod(x[2]),bit=i=>1n<<BigInt(i),all=vec.map((_,i)=>i);
 const add=(v,w)=>v.map((x,i)=>mod(x+w[i])),mul=(v,s)=>v.map(x=>mod(x*s)),wedge=(v,w)=>[mod(v[0]*w[1]-v[1]*w[0]),mod(v[0]*w[2]-v[2]*w[0]),mod(v[1]*w[2]-v[2]*w[1])],app=(C,v)=>C.reduce((w,c,j)=>add(w,mul(c,v[j])),[0,0,0]),aslist=M=>all.filter(i=>M&bit(i)),dim=M=>Math.round(Math.log(aslist(M).length)/Math.log(p));
 const determinant=(a,b,c)=>mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));
 let P=new Set([1n]);for(let X of P)for(let i of all)if(!(X&bit(i))){let L=aslist(X),Y=X;for(let t=1;t<p;t++)for(let j of L)Y|=bit(idx(add(vec[j],mul(vec[i],t))));P.add(Y)}
 const dimtab=new Map([...P].map(X=>[X,dim(X)]));
 let pairs=new Map(),auto=0;
 for(let a of vec)for(let b of vec)for(let c of vec)if(determinant(a,b,c)!==0){auto++;let A=[a,b,c],B=[wedge(a,b),wedge(a,c),wedge(b,c)],PA=0n,TB=0n;for(let i of all){if(idx(app(A,vec[i]))===i)PA|=bit(i);if(idx(app(B,vec[i]))===i)TB|=bit(i)}if(!pairs.has(TB))pairs.set(TB,new Set());pairs.get(TB).add(PA)}
 let valid=0,checks=0;
 for(let U of P)for(let T of P){let ok=true;for(let u of aslist(U))for(let v of aslist(U)){if(!(T&bit(idx(wedge(vec[u],vec[v])))))ok=false}if(!ok)continue;valid++;let poss=pairs.get(T)||new Set();assert([...poss].some(X=>(X&U)===U&&dimtab.get(X)-dimtab.get(U)<=dimtab.get(T)),'missing '+U+' '+T);checks++}
 return{p,subspaces:P.size,GL3:auto,validProjectionCentralPairs:valid,checks}
}
console.log(JSON.stringify(run(3)));
