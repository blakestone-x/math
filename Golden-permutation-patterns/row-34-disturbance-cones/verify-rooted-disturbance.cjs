'use strict';
// Independent exhaustive regression of the rooted disturbance witness theorem.
const assert=(p,s)=>{if(!p)throw Error(s)};
let permCount=0,maskCount=0,nonleast=0,strictlyShrunk=0,maxMoved=0,maxHull=0,changedRoot=0,maxDescent=0;
function verify(q){let n=q.length,pos=Array(n+1),bit=x=>1<<(x-1),hi=m=>32-Math.clz32(m),all=(1<<n)-1;
 q.forEach((x,i)=>pos[x]=i);let D=Array.from({length:n+1},()=>Array(n+1));
 for(let a of q)for(let b of q){let m=0;for(let y of q)if((y-a)*(y-b)<=0||(pos[y]-pos[a])*(pos[y]-pos[b])<=0)m|=bit(y);D[a][b]=m}
 let words=[],canon=new Map;for(let s=0;s<=all;s++){let A=q.filter(x=>s&bit(x));words[s]=A;let key=A.map(x=>A.filter(y=>y<x).length).join(',');if(!canon.has(key)){canon.set(key,s);continue}let t=canon.get(key),B=words[t],I=A.map((a,i)=>[a,B[i]]).filter(([a,b])=>a!==b);let original=I.slice(),startX=hi(s^t),rounds=0,src=0,dst=0,d=0;while(true){src=0;dst=0;d=0;let am=I.reduce((m,[a])=>m|bit(a),0),bm=I.reduce((m,[,b])=>m|bit(b),0),x=hi(am^bm),i=I.findIndex(([a])=>a===x);assert(i>=0&&bm<am,'root of a lowering move');let stack=[i],U=0;while(stack.length){let k=stack.pop();if(U&(1<<k))continue;U|=1<<k;let [a,b]=I[k];src|=bit(a);dst|=bit(b);d|=D[a][b];for(let j=0;j<I.length;j++)if(D[a][b]&bit(I[j][0]))stack.push(j)}let fixed=s&~src,u=fixed|dst,A2=words[u]||q.filter(x=>u&bit(x));assert(!(fixed&d)&&!(fixed&dst)&&u<s&&dst<src,'closed lowering');assert(A2.length===A.length&&A.every((a,i)=>A.every((z,j)=>(a<z)===(A2[i]<A2[j]))),'same pattern');let next=I.filter((_,j)=>U&(1<<j));if(next.length===I.length){assert(x===startX,'root invariant');if(x!==startX)changedRoot++;break}assert(next.length<I.length,'termination');I=next;rounds++}maxDescent=Math.max(maxDescent,rounds);I=original;nonleast++;if(src!==I.reduce((m,[a])=>m|bit(a),0))strictlyShrunk++;maxMoved=Math.max(maxMoved,I.length);maxHull=Math.max(maxHull,I.filter(([a])=>src&bit(a)).length)}
 permCount++;maskCount+=1<<n;
}
for(let n=1;n<=7;n++){let q=[];function go(mask){if(q.length===n){verify(q);return}for(let i=1;i<=n;i++)if(!(mask&1<<i)){q.push(i);go(mask|1<<i);q.pop()}}go(0)}
console.log('permutations',permCount,'embedded masks',maskCount,'nonleast',nonleast,'witnesses strictly shrunk',strictlyShrunk,'max moved',maxMoved,'max rooted size',maxHull,'final root changed',changedRoot,'max strict descents',maxDescent);
