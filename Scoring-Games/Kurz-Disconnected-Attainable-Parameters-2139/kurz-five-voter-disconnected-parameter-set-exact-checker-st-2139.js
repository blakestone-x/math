// Exact checker for Kurz five-voter disconnected parameter set. Node.js, BigInt only.
// Entry code: +1,+s,+(1-s),-1,-s,-(1-s).
"use strict";
const assert=(b,m)=>{if(!b)throw Error(m||"assertion failed")};
const R=[[2,5,2,2,4],[2,4,0,3,5],[0,5,3,4,0],[0,0,5,3,5],[1,4,5,1,2]];
const choices=[[1n,0n],[0n,1n],[1n,-1n],[-1n,0n],[0n,-1n],[-1n,1n]], n=5;
const trim=a=>{while(a.length&&a.at(-1)===0n)a.pop();return a};
function pmul(a,b){if(!a.length||!b.length)return [];let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function padd(a,b,sign=1n){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+sign*(b[i]||0n))}
function det(M){if(!M.length)return [1n];let s=[0n];for(let j=0;j<M.length;j++)s=padd(s,pmul(M[0][j],det(M.slice(1).map(r=>r.filter((_,i)=>i!==j)))),j%2?-1n:1n);return s}
const same=(a,b)=>String(trim(a.slice()))===String(trim(b.slice()));
const M=R.map(r=>r.map(x=>choices[x]));
let W=Array.from({length:n},(_,i)=>det(M.slice(0,4).map(r=>r.filter((_,j)=>i!==j))).map(x=>i%2?-x:x));
const F=det(M), B=[3n,-9n,5n,-2n], Q=[-1n,2n,1n];
assert(same(F,[-3n,15n,-20n,3n,1n,-2n]),"det polynomial");
assert(same(F,pmul(B,Q)),"det factorization");
const expectedW=[[3n,-5n,3n,2n,0n],[6n,-8n,1n,1n,-1n],[3n,2n,-5n,0n,1n],[0n,1n,2n,0n,-1n],[6n,-7n,2n,0n,-1n]];
// Globally orient the null vector to the displayed sign.
if(same(W[0],expectedW[0].map(x=>-x)))W=W.map(a=>a.map(x=>-x));
for(let j=0;j<n;j++)assert(same(W[j],expectedW[j]),"cofactor polynomial");
for(let i=0;i<4;i++)assert(!trim(M[i].reduce((s,r,j)=>padd(s,pmul(r,W[j])),[0n])).length,"first four rows annihilate W");
function rem(a,b){a=trim(a.slice());while(a.length>=b.length){let j=a.length-b.length,l=b.at(-1),v=a.at(-1),L=l>0n?l:-l,sg=l>0n?1n:-1n;a=a.map(x=>x*L);for(let i=0;i<b.length;i++)a[j+i]-=v*sg*b[i];trim(a);}return a}
function evalp(a,p,q){let d=a.length-1;return a.reduce((s,x,i)=>s+x*p**BigInt(i)*q**BigInt(d-i),0n)}
const roots=[{f:B,lo:4121442742n,hi:4121442743n,q:10000000000n},{f:Q,lo:4142135623n,hi:4142135624n,q:10000000000n}];
// B' strictly negative by discriminant, Q has unique positive root; checked analytically.
assert(roots[0].hi<roots[1].lo&&roots[0].lo>0n&&roots[1].hi<roots[1].q,"disjoint brackets");
const rootSigns=roots.map(T=>[evalp(T.f,T.lo,T.q),evalp(T.f,T.hi,T.q)]);
for(let a of rootSigns)assert(a[0]*a[1]<0n,"root bracket");
function sg(a,T){a=rem(a,T.f);if(!a.length)return 0;let d=BigInt(a.length-1),l=0n,h=0n;for(let i=0;i<a.length;i++){let j=BigInt(i),q=T.q**(d-j),x=a[i];l+=x*q*(x>=0n?T.lo:T.hi)**j;h+=x*q*(x>=0n?T.hi:T.lo)**j}if(l>0n)return 1;if(h<0n)return -1;throw Error("undecided interval "+a);}
const order=[4,2,1,0,3];for(let T of roots){for(let a of W)assert(sg(a,T)>0,"positive weights");for(let i=1;i<n;i++)assert(sg(padd(W[order[i-1]],W[order[i]],-1n),T)>0,"common decreasing order");}
const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],prof=[];
function gen(a){if(a.length===n){prof.push(a);return;}for(let i=0;i<6;i++)gen([...a,i])}gen([0]);
function scores(a){let S=Array.from({length:3},()=>[0n]);for(let i=0;i<n;i++)for(let j=0;j<3;j++)S[j]=padd(S[j],pmul(W[i],[[1n],[0n,1n],[0n]][perms[a[i]][j]]));return S}
function mask(S,T){let m=0;for(let i=0;i<3;i++)if(S.every((s,j)=>i===j||sg(padd(S[i],s,-1n),T)>=0))m|=1<<i;return m}
let counts=Array(8).fill(0);
assert(prof.length===1296);
for(let a of prof){let S=scores(a),x=mask(S,roots[0]),y=mask(S,roots[1]);assert(x!==0&&x===y,"winner mask mismatch "+a);counts[x]++;}
assert(String(counts)===String([0,562,402,2,327,2,1,0]),"mask counts");
const choiceProf=[1,3,0,4,5,2];
for(let r of R){let a=r.map(x=>choiceProf[x]),S=scores(a);
// Independently verify score difference row mapping for these profiles.
let rowpoly=M[R.indexOf(r)].reduce((p,x,j)=>padd(p,pmul(x,W[j])),[0n]);
assert(same(padd(S[0],S[1],-1n),rowpoly),"profile row mapping");
for(let T of roots)assert(mask(S,T)===3,"forced top tie");
}
const mid=evalp(F,413n,1000n);
assert(mid===17309374414n,"intermediate determinant");
console.log(JSON.stringify({status:"PASS",rootBrackets:rootSigns.map(a=>a.map(String)),det:F.map(String),weights:W.map(a=>a.map(String)),order,canonicalProfiles:prof.length,maskCounts:counts,forcedTies:R.length,midpointDetNumerator:String(mid)}));

