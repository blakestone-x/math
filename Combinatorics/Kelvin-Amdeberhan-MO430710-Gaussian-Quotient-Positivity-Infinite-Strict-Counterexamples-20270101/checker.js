// Exact integer-only diagnostics. Node.js or V8; no packages.
const assert=(x,s)=>{if(!x)throw Error(s)};
const sum=(a,b)=>a.reduce((s,x,i)=>s+(x!==b[i]?1:0),0);
const conv=(a,b)=>{let p=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)p[i+j]+=a[i]*b[j];return p};
const qi=(n,d=1)=>Array.from({length:1+(n-1)*d},(_,j)=>j%d===0?1n:0n);
const memo=new Map();
function G(a,b){if(!a||!b)return [1n];let k=a+","+b;if(memo.has(k))return memo.get(k);let u=G(a-1,b),v=G(a,b-1),p=Array(a*b+1).fill(0n);for(let i=0;i<u.length;i++)p[i]+=u[i];for(let i=0;i<v.length;i++)p[i+a]+=v[i];memo.set(k,p);return p;}
function divide(p,q){if(p.length<q.length)return null;let a=p.slice(),v=Array(p.length-q.length+1).fill(0n);for(let i=v.length-1;i>=0;i--){v[i]=a[i+q.length-1];for(let j=0;j<q.length;j++)a[i+j]-=v[i]*q[j];}return a.some(x=>x)?null:v;}
const R=[1n,1n,2n,1n,1n], S=[1n,1n,1n,1n,1n];
assert(sum(G(2,2),R)===0&&sum(G(1,4),S)===0,"small Gaussians");
const allowed=[0,1,16,21,25,36,40,45];let ncases=0,admissible=0,coeffs=0;
for(let N=2;N<=600;N++){let e=N%2?N-1:N,o=N%2?N:N-1;let P=conv(qi(o),qi(e/2,2)),U=divide(P,S),V=divide(P,R),yes=allowed.includes(N%60);ncases++;assert(Boolean(U&&V)===yes,"CRT N="+N);if(yes){admissible++;assert(U.every(x=>x>=0n)&&V.every(x=>x>=0n),"positivity N="+N);coeffs+=U.length+V.length;assert(U[3]===0n&&V[3]===1n,"coefficient N="+N);}}
let P=G(14,13),Q=G(7,26),U=divide(P,S),V=divide(Q,R),diff=P.map((x,i)=>x-Q[i]);
assert(P.length===183&&Q.length===183&&diff.every((x,i)=>i<8||i>174?x===0n:x>0n),"strict coefficient comparison");
assert(diff[91]===308360n&&U&&V&&U.every(x=>x>=0n)&&V.every(x=>x>=0n)&&U[3]-V[3]===-1n,"strict quotients");
assert(sum(conv(U,S),P)===0&&sum(conv(V,R),Q)===0,"strict exact products");
let residueCases=0;function phi(a,b,d){return Math.floor((a+b)/d)-Math.floor(a/d)-Math.floor(b/d)}
for(let h=0;h<=1000;h++){let m=13+30*h;assert(phi(14,m,5)===1&&phi(7,2*m,3)===1&&phi(7,2*m,4)===1,"strict progression cyclotomic");residueCases++}
// Match each denominator exponent with a distinct numerator in strict-positive progression.
let positiveCases=0;const den=[3,3,4,4,5,6,7],perm=[1,7,2,6,3,4,5];
for(let h=0;h<=1000;h++){let m=211+210*h;assert(phi(14,m,5)===1&&m%6===1&&m%5!==0,"strict positive family");for(let i=0;i<den.length;i++)assert((2*m+perm[i])%den[i]===0,"positive matching");positiveCases++}
const out={status:"PASS",equalFamilyCases:ncases,admissible,exactQuotientCoefficients:coeffs,strictDegree:P.length-1,strictFirstPositive:8,strictMiddleDifference:diff[91].toString(),strictQuotientX3:[U[3].toString(),V[3].toString()],rectangleStates:memo.size,strictCongruenceCases:residueCases,strictPositiveCongruenceCases:positiveCases};
if(typeof text==="function")text(out);else console.log(JSON.stringify(out));

