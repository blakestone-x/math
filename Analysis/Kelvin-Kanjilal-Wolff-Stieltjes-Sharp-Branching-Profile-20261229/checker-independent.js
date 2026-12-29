"use strict";
let seed=0x521734ae;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function check(z,label){if(!z)throw Error(label)}
function test(nodes,D,h){let M=nodes.map(x=>BigInt(x.mu)),S=[],F=[],W=0n,B=0n,T=0n;let leaf=0,unary=0,early=0;
for(let i=nodes.length-1;i>0;i--)M[nodes[i].p]+=M[i];
for(let i=0;i<nodes.length;i++){let x=nodes[i],p=x.p,si=BigInt(x.s);check(si>0n,"positive sigma");S[i]=(p<0?0n:S[p])+si;F[i]=(p<0?0n:F[p])+si*M[i]**h;
W+=BigInt(x.mu)*F[i]**2n;B+=M[i]**(1n+2n*h)*(S[i]**2n-(p<0?0n:S[p]**2n));let Q=M[i]**(1n+2n*h)-x.ch.reduce((a,c)=>a+M[c]**(1n+2n*h),0n);T+=S[i]**2n*Q;
if(!x.ch.length){leaf++;if(x.l<D.length)early++;}else if(x.ch.length===1)unary++;
}
check(B===T,"telescoping");
let num=1n,den=1n;for(const a of D){let z=BigInt(a)**h;num=num*(z+1n)+den*(z-1n);den*=z+1n;}
check(W*den<=B*num,"profile");
return {leaf,unary,early,eq:W*den===B*num,n:nodes.length,F};
}
function tree(D,full=false){let N=[{p:-1,l:0,ch:[],s:1,mu:0}];for(let i=0;i<N.length;i++){let x=N[i],k=x.l===D.length?0:full?D[x.l]:rng(D[x.l]+1);if(k===0)x.mu=full?1:1+rng(31);else for(let j=0;j<k;j++){x.ch.push(N.length);N.push({p:i,l:x.l+1,ch:[],s:1+rng(11),mu:0})}}return N}
let stats={random:0,sharp:0,vertices:0,leaf:0,unary:0,early:0,eqRandom:0};
function count(r){for(let k of ["leaf","unary","early"])stats[k]+=r[k];stats.vertices+=r.n}
for(let z=0;z<1800;z++){let d=1+rng(5),D=Array.from({length:d},()=>1+rng(5)),h=BigInt(1+rng(6));let r=test(tree(D),D,h);count(r);stats.random++;if(r.eq)stats.eqRandom++;}
for(let d=0;d<=3;d++){let max=3**d;for(let mask=0;mask<max;mask++){let D=Array.from({length:d},(_,i)=>2+Math.floor(mask/3**i)%3);for(let hh=1;hh<=5;hh++){let h=BigInt(hh),N=tree(D,true),M=D.map((_,i)=>BigInt(D.slice(i).reduce((a,b)=>a*b,1)));M.push(1n);let L=M[0]**h*D.reduce((a,b)=>a*(BigInt(b)**h+1n),1n),S=M.map((m,i)=>i===d?L:L*BigInt(D[i])**h/((BigInt(D[i])**h+1n)*m**h));for(let x of N)x.s=S[x.l]-(x.l===0?0n:S[x.l-1]);let r=test(N,D,h);check(r.eq,"sharp equality");check(N.every((x,i)=>!x.mu||r.F[i]===r.F[N.length-1]),"constant F");count(r);stats.sharp++;}}}
console.log(JSON.stringify(stats));
