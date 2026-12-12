function ports16(T){let n=T.length;
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<T[u]){let k=adj[u]+(T[u]<<n);if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function would(v,u){let reached=1<<v,front=reached;for(let j=0;j<4;j++){let next=0;for(let x=0;x<n;x++)if(front>>x&1)next|=adj[x];if(next>>u&1)return true;front=next&~reached;if(!front)return false;reached|=front}return false}
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];let added=0;for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];if(would(v,u))break;adj[u]|=1<<v;adj[v]|=1<<u;D[u]++;added++}fill(i+1,k-j)}for(let j=0;j<added;j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,T[v]-D[v])}
rec(0);return reps}



function externalProof({n,os,marks,want,G}){
let counts=[],failures=[];
for(let O of G){
 let tt=0,wtests=0,bad=[];
 const owner=Array.from({length:os.length},(_,i)=>i);
 function runJ(J,C,T){
  let E=[],N=n;
  for(let z=0;z<O.length;z++){let[x,y]=O[z];if(J>>z&1)E.push([x,N],[N++,y]);else E.push([x,y])}
  const hello=(p,xing)=>{
   let P=C.slice(),used=1<<N,skip=-1;
   if(xing===0&&p>=0)P[p]--;
   if(xing===1)used|=1<<p;   // unmarked crossing, p selected and already matched
   if(xing===2)skip=p;       // marked crossing, p omitted
   let extra=[];for(let i of owner)if(P[i]===1&&i!==skip)extra.push([i,N]);
   let F=E.concat(extra),cache=new Map();
   function forest(S){if(cache.has(S))return cache.get(S);let A=Array.from({length:N+1},(_,i)=>i);
   function r(x){while(A[x]!==x)x=A[x];return x}
   for(let[x,y]of F)if((S>>x&1)&&(S>>y&1)){let a=r(x),b=r(y);if(a===b){cache.set(S,false);return false}A[a]=b;}
   cache.set(S,true);return true}
   function match(i,S,k){if(!forest(S))return false;if(k===want-(xing?1:0))return true;
    for(let j=i;j<E.length;j++){let [x,y]=E[j],m=(1<<x)|(1<<y);if(x!==skip&&y!==skip&&!(S&m)&&!(P[x]>1||P[y]>1)&&match(j+1,S|m,k+1))return true}
    return false;}
   return match(0,used,0);
  };
  for(let i of owner){if(C[i]===1&&hello(i,1))return true;if(T[i]>0&&hello(i,2))return true;}
  if(C.every(a=>a===0))return hello(-1,0);
  return owner.some(i=>C[i]>0&&hello(i,0));
 }
 let Y=[];
 function rec(i,v){
  if(i===os.length){tt++;let C=os.map((b,z)=>b-Y[z]),rem=marks-v,A=[0];
   for(let t=0;t<=rem&&A.length;t++){let B=new Set();for(let J of A){wtests++;if(runJ(J,C,Y))continue;if(t===rem){bad.push([Y.slice(),J]);continue}for(let j=0;j<O.length;j++)if(!(J>>j&1))B.add(J|(1<<j));}A=[...B];}
   return;
  }
  for(let k=0;k<=os[i]&&v+k<=marks;k++){Y.push(k);rec(i+1,v+k);Y.pop();}
 }
 rec(0,0);
 counts.push([tt,wtests,bad.length]);if(bad.length)failures.push({O,bad});
}
return {counts,failures};
}
const profiles=[
 [13,[1,1,1],6,6,[[8,305,0]]],
 [12,[1,1,1,1],5,5,[[16,96,0]]],
 [12,[2,1,1],5,5,[]],
 [11,[1,1,1,1,1],4,4,[[31,31,0]]],
 [11,[2,1,1,1],4,4,[]],
 [11,[2,2,1],4,4,[]],
 [11,[3,1,1],4,4,[]],
 [10,[1,1,1,1,1,1],3,3,[[42,42,0],[42,42,0]]],
];
for(const [n,os,marks,want,receipt] of profiles){
 const G=ports16(os.map(x=>3-x).concat(Array(n-os.length).fill(3)));
 const proof=externalProof({n,os,marks,want,G});
 if(proof.failures.length || JSON.stringify(proof.counts)!==JSON.stringify(receipt))
   throw new Error(JSON.stringify(proof));
 console.log(n,os.join(','),JSON.stringify(proof.counts));
}
