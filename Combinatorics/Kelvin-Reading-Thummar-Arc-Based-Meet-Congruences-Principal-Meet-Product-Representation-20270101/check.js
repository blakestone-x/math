"use strict";
const assert=require('node:assert/strict');
function perms(n){let out=[];function rec(a,left){if(!left.length){out.push(a);return}for(let i=0;i<left.length;i++)rec([...a,left[i]],left.slice(0,i).concat(left.slice(i+1)))}rec([],Array.from({length:n},(_,i)=>i+1));return out}
const bits=x=>{let c=0;while(x){x&=x-1;c++}return c};
function test(n){let P=perms(n),N=P.length, index=new Map(P.map((p,i)=>[p.join(','),i]));
 let bit=Array.from({length:n+1},()=>Array(n+1).fill(0)),k=0;
 for(let a=1;a<=n;a++)for(let b=a+1;b<=n;b++)bit[b][a]=1<<k++;
 let all=(1<<k)-1,inv=P.map(p=>{let m=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(p[i]>p[j])m|=bit[p[i]][p[j]];return m}), idByMask=new Map(inv.map((m,i)=>[m,i]));
 let desc=P.map(p=>p.flatMap((b,i)=>i<n-1&&b>p[i+1]?[i]:[]));
 let J=P.map((p,i)=>i).filter(i=>desc[i].length===1),I=J.length;
 let arc=(p,i)=>{let b=p[i],a=p[i+1],L=p.slice(0,i).filter(x=>a<x&&x<b).sort((a,b)=>a-b),R=p.slice(i+2).filter(x=>a<x&&x<b).sort((a,b)=>a-b);return {a,b,L,R}};
 let mk=({a,b,L,R})=>index.get(Array.from({length:a-1},(_,i)=>i+1).concat(L,[b,a],R,Array.from({length:n-b},(_,i)=>b+i+1)).join(','));
 function ccw(s,t){return t.a<=s.a&&s.b<=t.b&&(s.a===t.a||t.R.includes(s.a))&&(s.b===t.b||t.L.includes(s.b))&&s.L.join(',')===t.L.filter(x=>s.a<x&&x<s.b).join(',')}
 const le=(i,j)=>(inv[i]&~inv[j])===0;
 let arcChecks=0;for(let a of J)for(let b of J){assert.equal(ccw(arc(P[a],desc[a][0]),arc(P[b],desc[b][0])),le(a,b));arcChecks++}
 let sorted=P.map((_,i)=>i).sort((a,b)=>bits(inv[b])-bits(inv[a]));
 let meet=new Uint16Array(N*N);for(let i=0;i<N;i++)for(let j=i;j<N;j++){let target=inv[i]&inv[j],a=idByMask.get(target);if(a===undefined)a=sorted.find(l=>(inv[l]&~target)===0);meet[i*N+j]=meet[j*N+i]=a}
 const M=(i,j)=>meet[i*N+j], dual=i=>idByMask.get(all^inv[i]),Join=(i,j)=>dual(M(dual(i),dual(j)));
 let edges=[],labelChecks=0;for(let y=0;y<N;y++)for(let pos of desc[y]){let p=P[y].slice();[p[pos],p[pos+1]]=[p[pos+1],p[pos]];let x=index.get(p.join(',')),j=mk(arc(P[y],pos));assert(le(j,y)&&!le(j,x));for(let z=0;z<N;z++)if(le(z,y)&&!le(z,x)){assert(le(j,z));labelChecks++}edges.push([x,y,j])}
 let kernelChecks=0,intervalChecks=0,lattice=0,joinChecks=0,atoms=P.map((_,i)=>i).filter(i=>bits(inv[i])===1);
 function intervalClasses(keys){let C=new Map;for(let x=0;x<N;x++){let key=keys[x];if(!C.has(key))C.set(key,[x,x,1]);else{let a=C.get(key);a[0]=M(a[0],x);a[1]=Join(a[1],x);a[2]++}}
 for(let [key,[lo,hi,count]] of C){assert.equal(keys[lo],key);assert.equal(keys[hi],key);let c=0;for(let x=0;x<N;x++)if(le(lo,x)&&le(x,hi)){assert.equal(keys[x],key);c++}assert.equal(c,count);intervalChecks++}}
 for(let w=0;w<N;w++){let keys=P.map((_,x)=>M(x,w));for(let [x,y,j] of edges){assert.equal(keys[x]!==keys[y],le(j,w));kernelChecks++}intervalClasses(keys);
 let atomjoin=atoms.reduce((acc,a)=>Join(acc,keys[a]),0);let is=atomjoin===w;if(is){lattice++;
 // exact preservation all pairs on all sizes
 for(let x=0;x<N;x++)for(let y=0;y<N;y++){assert.equal(keys[Join(x,y)],Join(keys[x],keys[y]));joinChecks++}
 }else{assert.notEqual(keys[N-1],atomjoin)}
 if(n<=5&&!is){let fail=false;for(let x=0;x<N&&!fail;x++)for(let y=0;y<N&&!fail;y++)if(keys[Join(x,y)]!==Join(keys[x],keys[y]))fail=true;assert(fail)}
 }
 assert.equal(lattice,2**(n-1));let ideals=new Map();function idealFrom(jj){let S=J.filter(j=>jj.some(w=>le(j,w)));ideals.set(S.join(','),S)}
 if(n<=4){for(let s=0;s<2**I;s++)idealFrom(J.filter((_,i)=>s&(1<<i)))}else{let state=12345;for(let trial=0;trial<180;trial++){let jj=J.filter(()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return(state>>>29)===0});idealFrom(jj)}}
 let productChecks=0;for(let S of ideals.values()){let max=S.filter(j=>!S.some(k=>j!==k&&le(j,k))),keys=P.map((_,x)=>max.map(w=>M(x,w)).join(','));
 for(let [x,y,j] of edges){assert.equal(keys[x]!==keys[y],S.includes(j));productChecks++}
 intervalClasses(keys);
 for(let x=0;x<N;x++){let bottom=S.filter(j=>le(j,x)).reduce((a,j)=>Join(a,j),0);assert.equal(keys[bottom],keys[x]);let p=max.map(w=>M(x,w)).reduce(Join,0);assert.equal(bottom,p)}
 }
 return {n,N,I,edges:edges.length,arcChecks,labelChecks,kernelChecks,intervalChecks,lattice,joinChecks,distinctIdeals:ideals.size,productChecks}
}
console.log(JSON.stringify([2,3,4,5,6].map(test),null,2));
