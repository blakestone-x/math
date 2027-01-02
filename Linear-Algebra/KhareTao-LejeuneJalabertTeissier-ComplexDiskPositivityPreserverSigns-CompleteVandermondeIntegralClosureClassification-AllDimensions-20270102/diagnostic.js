// Exact finite regressions, not a proof of the all-dimensional sign theorem.
const B=BigInt;
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
const add=(a,b)=>{let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);while(c.length&&c.at(-1)===0n)c.pop();return c};
const neg=a=>a.map(x=>-x);
const mul=(a,b)=>{let c=[];for(let j=0;j<b.length;j++)c=add(c,Array(j).fill(0n).concat(a.map(t=>t*b[j])));return c};
const xp=n=>Array(n).fill(0n).concat(1n);
const bin=n=>add(xp(n),[-1n]);
const eq=(a,b)=>add(a,neg(b)).length===0;
let bez=0;
function vers(a,b){ // returns g and polynomial u,v with u(t)(t^a-1)+v(t)(t^b-1)=t^g-1
 if(a===b)return [a,[1n],[]];
 if(a===0)return [b,[],[1n]];if(b===0)return [a,[1n],[]];
 if(a<b){let [g,v,u]=vers(b,a);return[g,u,v]}
 let [g,u,v]=vers(a-b,b);return[g,u,add(v,neg(mul(u,xp(a-b))))];
}
for(let a=1;a<=24;a++)for(let b=1;b<=24;b++){let[g,u,v]=vers(a,b);if(g!==gcd(a,b)||!eq(add(mul(u,bin(a)),mul(v,bin(b))),bin(g)))throw Error("Bezout");bez++;}
let rem=0;
for(let N=2;N<=13;N++)for(let trial=0;trial<4;trial++){
 const x=Array.from({length:N},(_,i)=>B(i%2===0?i+trial+2:-(i+trial+2)));
 let P=[1n];for(let a of x)P=mul(P,[-a,1n]); // monic characteristic
 const e=Array(N+1).fill(0n);for(let j=0;j<=N;j++)e[j]=P[N-j]*(j%2===0?1n:-1n);
 let H=[1n];for(let r=1;r<=5*N;r++){let h=0n;for(let j=1;j<=Math.min(r,N);j++)h+=(j%2===1?1n:-1n)*e[j]*H[r-j];H.push(h)}
 let R=[1n];for(let m=0;m<=5*N;m++){
  let actual=R[N-1]||0n,expect=m>=N-1?H[m-N+1]:0n;if(actual!==expect)throw Error("remainder");
  let Q=[0n,...R];if(Q.length>N)Q=add(Q,neg(P.map(t=>t*Q[N])));R=Q;rem++;
 }
}
let mixed=0;function pow(x,n){return B(x)**B(n)}
for(let x=3;x<=7;x++)for(let y of [-1,0,1])for(let e=0;e<=3;e++)for(let M=e+1;M<=6;M++)for(let f=M+1;f<=8;f++){
 // Rational Cramer coefficients with common determinant: verify both coordinates exactly.
 let det=pow(x,f-e)-pow(y,f-e); // common denominator of (12a)
 let P=pow(y,M-e)*pow(x,M-e)*(pow(x,f-M)-pow(y,f-M)),Q=pow(x,M-e)-pow(y,M-e);
 if(!det||P*pow(x,e)+Q*pow(x,f)!==det*pow(x,M)||P*pow(y,e)+Q*pow(y,f)!==det*pow(y,M))throw Error("mixed");
 mixed++;
}
(typeof text==="function"?text:console.log)(JSON.stringify({status:"PASS",binomialBezoutIdentities:bez,characteristicRemainderCoefficients:rem,mixedCramerIdentities:mixed}));
