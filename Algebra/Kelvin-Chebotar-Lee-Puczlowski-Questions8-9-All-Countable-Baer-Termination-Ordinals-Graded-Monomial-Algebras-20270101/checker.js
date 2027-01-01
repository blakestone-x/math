// Exact finite-prefix diagnostic for ordinal-ranked gap construction.
// Ordinal representatives 0,1,2,omega,omega+1,infty encoded 0..5.
// Finite diagnostics only; the proof uses countable fairness.
const rank={};let tuples=[[]],seen=new Map([["",0]]),blocks=[],admitted=[0];
function key(a){return a.join(",")}
function r(a){return a.length?Math.min(...a.map(x=>rank[x])):5}
function add(a,i){let k=key(a);if(!seen.has(k)){seen.set(k,tuples.length);tuples.push(a);admitted.push(i)}}
function step(a,beta,N){let b=2*(blocks.length+1);if(!(beta<r(a)||beta===5&&r(a)===5))throw Error("ineligible");rank[b]=beta;let T=[];for(let j=0;j<N;j++){if(j)T.push(b);T.push(...a)}let i=blocks.length+1;blocks.push({b,beta,T,a,N});for(let x=0;x<T.length;x++)for(let y=x+1;y<=T.length;y++)add(T.slice(x,y),i)}
for(let pass=0;pass<4;pass++){for(let q=0;q<=5;q++)step([],q,3+pass);let sample=tuples.filter(a=>a.length>=1&&a.length<=3).slice(0,24);for(let a of sample){let poss=Array.from({length:6},(_,i)=>i).filter(q=>q<r(a)||q===5&&r(a)===5);if(poss.length)step(a,poss[(pass+a.length)%poss.length],3+pass)}}
let conf=0,first=0,orth=0,witness=0;
for(let j=0;j<tuples.length;j++){let a=tuples[j],R=r(a);if(a.length){let i=admitted[j],b=blocks[i-1];if(Math.max(...a)!==b.b||R!==b.beta)throw Error("first admission");first++}if(R<5){let ms=[...new Set(a.filter(b=>rank[b]===R))];if(ms.length!==1)throw Error("orthogonal marker");orth++;let b=blocks[ms[0]/2-1];if(!Array.from({length:b.T.length-a.length+1},(_,k)=>key(b.T.slice(k,k+a.length))).includes(key(a)))throw Error("confinement");conf++}}
for(let {beta,T,a,N,b} of blocks){if(a.length||beta===5)continue;for(let h=1;h<=Math.floor(N/2);h++){let target=Array.from({length:2*h-1},()=>b);if(!seen.has(key(target))||r(target)!==beta)throw Error("nonzero layered product");witness++}}
console.log(JSON.stringify({blocks:blocks.length,tuples:tuples.length,first,conf,orth,witness,mismatches:0}));