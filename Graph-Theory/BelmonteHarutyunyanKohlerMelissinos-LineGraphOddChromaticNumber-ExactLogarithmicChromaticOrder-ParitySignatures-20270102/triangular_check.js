// Exact recursive triangular graph partition checker through root order 257.
function assert(x,m){if(!x)throw Error(m)}
function build(n){
 if(n===1)return [];
 if(n===4)return [[[0,2],[2,3]],[[0,1],[0,3]],[[1,2],[1,3]]];
 let t=Math.ceil(Math.log2(n)),x=2**(t-1),y=n-x;
 let A=build(x),B=build(y),q=Math.max(A.length,B.length),F=Array.from({length:q+1},(_,i)=>(A[i]||[]).concat((B[i]||[]).map(([a,b])=>[a+x,b+x])));
 let chosen=-1,W=[],bits=[];
 if(y%4===0){chosen=F.findIndex((_,i)=>A[i]&&A[i].length);assert(chosen>=0,'old class');bits=Array(n).fill(0);for(const [a,b] of F[chosen]){bits[a]^=1;bits[b]^=1}W=[bits.slice(0,x).indexOf(0),bits.slice(0,x).indexOf(1)];assert(W.every(a=>a>=0),'both old bits');}
 for(let a=0;a<x;a++)for(let b=x;b<n;b++)F[chosen>=0&&a===W[bits[b]]?chosen:q].push([a,b]);
 return F;
}
let orders=0,edges=0;
for(let n=4;n<=257;n++)if(n%4===0||n%4===1){
 let F=build(n),seen=new Set,sign=Array(n).fill(0);assert(F.length===1+Math.ceil(Math.log2(n)),'number colors');
 for(let j=0;j<F.length;j++){let d=Array(n).fill(0);for(let [a,b] of F[j]){let k=a*n+b;assert(a<b&&!seen.has(k),'pair uniqueness');seen.add(k);d[a]^=1;d[b]^=1}for(let v=0;v<n;v++)if(d[v])sign[v]|=1<<j;for(let [a,b] of F[j])assert(d[a]!==d[b],'opposite parity')}
 assert(seen.size===n*(n-1)/2,'every edge');assert(new Set(sign).size===n,'distinct signatures');orders++;edges+=seen.size;
}
console.log({orders,edges});
