// Exact integer checks of easy values, all rooted gadget identities and one-loop apex transfer.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let c=a%b;a=b;b=c}return a}
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let d=gcd(a,b);return[a/d,b/d]}
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],div=(a,b)=>q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],pow=(a,k)=>q(a[0]**BigInt(k),a[1]**BigInt(k));
function rank(A,n){let B=A.slice(),r=0;for(let j=0;j<n;j++){let i=B.findIndex((x,i)=>i>=r&&(x>>j&1));if(i<0)continue;[B[i],B[r]]=[B[r],B[i]];for(let k=0;k<B.length;k++)if(k!==r&&(B[k]>>j&1))B[k]^=B[r];r++}return r}
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n},subsetRank=(A,S)=>rank(A.filter((x,i)=>S>>i&1).map(x=>x&S),A.length);
function G(n,edges){let A=Array(n).fill(0);for(let [a,b] of edges){A[a]|=1<<b;A[b]|=1<<a}return A}
function edges(A){let e=[];for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++)if(A[i]>>j&1)e.push([i,j]);return e}
function P(A,u,w){let a=q(0);for(let S=0;S<1<<A.length;S++){let v=pow(u,subsetRank(A,S));for(let j=0;j<A.length;j++)if(S>>j&1)v=mul(v,w[j]);a=add(a,v)}return a}
function easy(A){let a=0n,b=0n,c=0n;for(let S=0;S<1<<A.length;S++){let r=subsetRank(A,S),k=pc(S);a+=(-1n)**BigInt(r)*(-2n)**BigInt(k-r);b+=(-2n)**BigInt(k-r)}
 let B=A.map((row,i)=>row^(1<<i));for(let x=0;x<1<<A.length;x++)if(B.every(row=>pc(row&x)%2===1))c+=(-1n)**BigInt(pc(x));let d=(-1n)**BigInt(A.length)*(-2n)**BigInt(A.length-rank(B,A.length));if(a!==c||b!==d)throw Error("easy");}
let ev=0,gd=0,ap=0;
for(let n=0;n<=4;n++){let ee=[];for(let i=0;i<n;i++)for(let j=i;j<n;j++)ee.push([i,j]);for(let m=0;m<1<<ee.length;m++){let A=G(n,ee.filter((e,j)=>m>>j&1));easy(A);ev++}}
for(let loop of [false,true])for(let e=0;e<8;e++){let A=G(3,[[0,1],[0,2],[1,2]].filter((p,j)=>e>>j&1).concat(loop?[[0,0]]:[]));for(let u of [q(0),q(-1),q(1,2),q(2),q(-2,3)])for(let x of [q(-2),q(-1),q(1),q(2,3)]){let t=mul(u,u),x2=pow(x,2),x3=pow(x,3),x4=pow(x,4);let one=q(1);
 let formulas=[
 [2,[[0,3],[0,4]],add(mul(pow(add(one,x),2),add(one,mul(x,t))),neg(mul(x,t))),x],
 [2,[[0,3],[0,4],[3,4]],add(add(one,mul(q(2),x)),mul(q(3),mul(t,x2))),add(x,mul(t,x3))],
 [3,[[0,3],[3,4],[4,5],[5,0]],add(add(add(one,mul(q(3),x)),mul(add(one,mul(q(4),t)),x2)),mul(q(2),mul(t,x3))),add(add(x,x2),add(mul(q(2),mul(t,x3)),mul(t,x4)))]
 ];
 if(!loop){let E=edges(A).concat([[0,3]]);for(let j=1;j<A.length;j++)if(A[0]>>j&1)E.push([3,j]);formulas.push([1,E.filter(z=>z.includes(3)),add(one,mul(t,x2)),mul(q(2),x)])}
 for(let [m,E,p,qq] of formulas){let H=G(3+m,edges(A).concat(E));let omit=G(2,edges(A).filter(z=>!z.includes(0)).map(z=>z.map(i=>i-1)));let F0=P(omit,u,[x,x]);let F1=P(A,u,[one,x,x]);let expected=add(mul(p,F0),mul(qq,add(F1,neg(F0))));if(!eq(P(H,u,Array(3+m).fill(x)),expected))throw Error("gadget");gd++}
 }}
for(let n=0;n<=3;n++){let ee=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)ee.push([i,j]);for(let m=0;m<1<<ee.length;m++){let base=ee.filter((e,j)=>m>>j&1),H=base.concat(Array.from({length:n},(_,i)=>[i,n+i])),L=[];for(let j=0;j<H.length;j++)for(let i of H[j])L.push([i,2*n+j]);let a=2*n+H.length;for(let i=0;i<2*n;i++)L.push([i,a]);L.push([a,a]);let A=G(a+1,L);
 let chi=q(0);for(let W=0;W<1<<base.length;W++){let roots=Array.from({length:n},(_,i)=>i);function find(i){while(roots[i]!==i)i=roots[i];return i}for(let j=0;j<base.length;j++)if(W>>j&1)roots[find(base[j][0])]=find(base[j][1]);let c=roots.filter((x,i)=>x===i).length;chi=add(chi,mul(q((-1n)**BigInt(pc(W))),pow(q(-1,2),c)))}let expected=mul(q((-1n)**BigInt(n)*2n**BigInt(n+1)),chi),actual=P(A,q(-1),Array(a+1).fill(q(-1)));if(!eq(actual,expected))throw Error("apex");ap++}}
console.log("PASS easy/gadgets/apex",ev,gd,ap);
