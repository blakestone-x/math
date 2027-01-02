// Exact brute-force 2-terminal spanning-forest+matching signature regression.
function cap(k,L){let E=[],N=1,u=0;for(let g=0;g<L;g++){let a=N++,b=N++,v=N++;if(g===L-1)var last=v;E.push([u,a],[b,v]);for(let i=0;i<2;i++){let x=a;for(let j=0;j<2*k;j++){E.push([x,N]);x=N++}E.push([x,b])}u=v}return {E,N,term:[0,last]}}
function subs(E,m,cb){let S=[];function rec(i,j){if(!j){cb(S);return;}if(E.length-i<j)return;S.push(E[i]);rec(i+1,j-1);S.pop();rec(i+1,j)}rec(0,m)}
function forest(N,E,T,term){let p=Array.from({length:N},(_,i)=>i);function F(i){while(p[i]!==i)i=p[i];return i}for(let[a,b]of E){a=F(a);b=F(b);if(a===b)return false;p[a]=b}if(T)return E.length===N-1;if(F(term[0])===F(term[1]))return false;return E.length===N-2}
function pm(N,E,covered){let A=Array.from({length:N},()=>new Set());for(let[a,b]of E)if(covered[a]&&covered[b]){A[a].add(b);A[b].add(a)}let Q=[];for(let i=0;i<N;i++)if(covered[i]&&A[i].size===1)Q.push(i);let seen=new Set();while(Q.length){let a=Q.pop();if(seen.has(a))continue;if(A[a].size!==1)return false;let b=[...A[a]][0];seen.add(a);seen.add(b);for(let j of A[b])if(!seen.has(j)){A[j].delete(b);if(A[j].size===1)Q.push(j)}A[a].clear();A[b].clear()}return seen.size===covered.filter(Boolean).length}
function signature(k,L){let {E,N,term}=cap(k,L),out=[0n,0n,0n,0n];for(let t of [0,1])subs(E,N-2+t,S=>{if(!forest(N,S,t,term))return;for(let m of [0,1]){let cov=Array(N).fill(true);if(!m)term.forEach(i=>cov[i]=false);if(pm(N,S,cov))out[t+2*m]++}});return out}
let checks=0;
for(let k=1;k<=3;k++){let z=BigInt(k+1),K=BigInt(k),[a,b,c,d]=signature(k,1); // order 00,10,01,11
 if(a!==2n*K*z+4n*(2n*K+1n)||b!==2n*(2n*K+1n)||c!==z*z||d!==2n*z)throw Error("cap");
 checks++;
 if(k<=2){let [A,B,C,D]=signature(k,3),bd=b*d;
  if(A!==bd*(2n*a)+b*b*c||B!==bd*b||C!==bd*(2n*c)+d*d*a||D!==bd*d)throw Error("series");checks++}
}
console.log("PASS capped signatures and actual series forest/matching counts",checks);
