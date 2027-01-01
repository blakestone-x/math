// Exact BigInt diagnostics for the subgraph-component line-graph identities.
'use strict';
const assert=require('node:assert/strict');
function edgeCount(g,A,activeOnly){let p=Array.from({length:g.n},(_,i)=>i),used=new Set(),k=0;
 function f(i){while(p[i]!==i)i=p[i];return i}
 for(let i=0;i<g.e.length;i++)if(A&(1<<i)){let [a,b]=g.e[i];used.add(a);used.add(b);a=f(a);b=f(b);if(a!==b)p[a]=b;k++}
 let roots=new Set();for(let i=0;i<g.n;i++)if(!activeOnly||used.has(i))roots.add(f(i));
 return [k,roots.size]}
function Z(g,x,y,activeOnly=false){assert(g.e.length<25);let s=0n;
 for(let A=0;A<(1<<g.e.length);A++){let [k,c]=edgeCount(g,A,activeOnly);s+=x**BigInt(k)*y**BigInt(c)}return s}
function induced(g,S){let map=new Map(),n=0;for(let i=0;i<g.n;i++)if(S&(1<<i))map.set(i,n++);
 return {n,e:g.e.filter(([a,b])=>map.has(a)&&map.has(b)).map(([a,b])=>[map.get(a),map.get(b)])}}
function dilute(g,x,y,X=1n){let s=0n;for(let I=0;I<(1<<g.n);I++){let h=induced(g,I);s+=(1n-y)**BigInt(g.n-h.n)*X**BigInt(h.n)*Z(h,x,y)}return s}
function attach(g,k,t,marked=Array.from({length:g.n},(_,i)=>i)){let n=g.n,e=g.e.slice();
 for(let i of marked)for(let j=0;j<t;j++){let w=n++;for(let a=0;a<k;a++){let b=n++;e.push([i,b],[b,w])}}return{n,e}}
function unary(k,x,y){let a=1n-y,u=1n+x,w=2n*u-1n;
 return[a+y*u**BigInt(k),a*u**BigInt(k)+u**BigInt(2*k)+(y-1n)*w**BigInt(k)]}
function spinWeight(s,g,x,q){let a=1n-BigInt(q),u=1n+x,out=1n;for(let v of s)if(v===0)out*=a;
 for(let [i,j]of g.e)if(s[i]!==0&&s[i]===s[j])out*=u;return out}
function internalSum(g,x,q,pin){let s=Array(g.n).fill(0),out=0n;
 function rec(i){if(i===g.n){out+=spinWeight(s,g,x,q);return}
 if(pin.has(i)){s[i]=pin.get(i);rec(i+1)}else for(let a=0;a<=q;a++){s[i]=a;rec(i+1)}}
 rec(0);return out}
function bundle(k){return{n:k+2,e:Array.from({length:k},(_,i)=>[[0,i+2],[1,i+2]]).flat()}}
function join(g,t){let n=g.n+t,e=g.e.slice();for(let i=g.n;i<n;i++)for(let j=0;j<i;j++)e.push([i,j]);return{n,e}}
function F(g,T,a){let s=0n;for(let I=0;I<(1<<g.n);I++){let h=induced(g,I);s+=a**BigInt(g.n-h.n)*Z(h,-1n,T)}return s}
function choose(n,k){let r=1n;for(let i=0;i<k;i++)r=r*BigInt(n-i)/BigInt(i+1);return r}
function fall(y,s){let r=1n;for(let i=0;i<s;i++)r*=y-BigInt(i);return r}
let dilution=0,activities=0,pinning=0,edges=0,joins=0;
for(let n=0;n<=4;n++){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let s=0;s<(1<<E.length);s++){let g={n,e:E.filter((_,i)=>s&(1<<i))};
  for(let x of [-3n,-2n,-1n,0n,1n,2n])for(let y of [-2n,-1n,0n,1n,2n,3n]){assert.equal(Z(g,x,y,true),dilute(g,x,y));dilution++}}}
for(let k=1;k<=4;k++)for(let q of [2,3,4])for(let x of [-3n,-2n,-1n,0n,1n,2n]){
 const g=bundle(k),y=BigInt(q),a=1n-y,u=1n+x,w=2n*u-1n,[A,B]=unary(k,x,y);
 assert.equal(internalSum(g,x,q,new Map([[0,0]])),a*A);
 assert.equal(internalSum(g,x,q,new Map([[0,1]])),B);activities+=2;
 for(let [i,j,v]of [[0,0,1n],[0,1,u],[1,1,u*u],[1,2,w]]){
  let f=(i===0?a:1n)*(j===0?a:1n);
  assert.equal(internalSum(g,x,q,new Map([[0,i],[1,j]])),f*v**BigInt(k));edges++}}
for(let g of [{n:1,e:[]},{n:2,e:[[0,1]]},{n:3,e:[[0,1],[1,2]]}])
 for(let k=1;k<=2;k++)for(let t=0;t<=2;t++)for(let x of [-2n,-1n,1n])for(let y of [-1n,2n,3n]){
 let [A,B]=unary(k,x,y);let h=attach(g,k,t);if(h.e.length>16)continue;let want=0n;
 for(let I=0;I<(1<<g.n);I++){let gI=induced(g,I),r=gI.n;want+=(1n-y)**BigInt(g.n-r)*Z(gI,x,y)*A**BigInt(t*(g.n-r))*B**BigInt(t*r)}
 assert.equal(Z(h,x,y,true),want);pinning++}
for(let g of [{n:1,e:[]},{n:2,e:[[0,1]]},{n:3,e:[[0,1],[1,2]]},{n:3,e:[[0,1],[1,2],[2,0]]}])for(let t=0;t<=3;t++)for(let y of [-3n,-1n,2n,3n]){
 let want=0n,a=1n-y;for(let s=0;s<=t;s++)want+=choose(t,s)*fall(y,s)*a**BigInt(t-s)*F(g,y-BigInt(s),a);
 assert.equal(Z(join(g,t),-1n,y,true),want);joins++}
console.log("PASS dilution",dilution,"unary activities",activities,"pinning identities",pinning,"terminal entries",edges,"clique joins",joins);
