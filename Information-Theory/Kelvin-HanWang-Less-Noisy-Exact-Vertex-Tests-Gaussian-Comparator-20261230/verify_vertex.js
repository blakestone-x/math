function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;}
function R(n,d=1n){n=BigInt(n);d=BigInt(d);if(d===0n)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]}
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]), z=R(0);
function det(A){if(A.length===0)return R(1);let s=z;for(let j=0;j<A.length;j++){let a=mul(A[0][j],det(A.slice(1).map(row=>row.filter((_,k)=>j!==k))));s=add(s,j%2?neg(a):a)}return s}
function PSD(A){for(let mask=1;mask<(1<<A.length);mask++){let I=A.map((_,i)=>i).filter(i=>mask>>i&1);if(det(I.map(i=>I.map(j=>A[i][j])))[0]<0n)return false;}return true}
let seed=42;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function probRow(n,bias=-1){let a=Array.from({length:n},()=>1+rnd(8));if(bias>=0)a[bias]+=32;let d=a.reduce((s,x)=>s+x,0);return a.map(x=>R(x,d))}
function J(W,p){let k=W.length,m=W[0].length,D=Array.from({length:m},(_,j)=>p.reduce((s,x,i)=>add(s,mul(x,W[i][j])),z));return W.map((row,i)=>W.map((r,j)=>row.reduce((s,x,t)=>add(s,div(mul(x,r[t]),D[t])),z)))}
function cmp(A,Q,p){let X=J(A,p),Y=J(Q,p);return PSD(X.map((row,i)=>row.map((x,j)=>sub(x,Y[i][j]))))}
function* compositions(total,n,p=[]){if(n===1){yield [...p,total];return}for(let a=0;a<=total;a++)yield* compositions(total-a,n-1,[...p,a]);}
let tested=0,passed=0,failed=0,checks=0,boundChecks=0,detSkip=0;
for(let k=2;k<=4;k++)for(let m=2;m<=5;m++)for(let s=0;s<40;s++){let A=Array.from({length:k},(_,i)=>probRow(k,s%2===0?i:-1)),Q=Array.from({length:k},()=>probRow(m));if(det(A)[0]===0n){detSkip++;continue}tested++;let V=Array.from({length:k},(_,i)=>Array.from({length:k},(_,j)=>R(i===j?1:0)));let pass=V.every(p=>cmp(A,Q,p));if(!pass){failed++;continue}passed++;
for(let v of compositions(5,k)){let p=v.map(x=>R(x,5));let ok=cmp(A,Q,p);if(!ok)throw Error("vertex pass interior fail");checks++;if(v.includes(0))boundChecks++}}
console.log({tested,passed,failed,checks,boundChecks,detSkip});