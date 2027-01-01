// Exact rational diagnostic for double-log Fisher–Bures lower-direction witness.
// No floating arithmetic used in assertions. Node.js.
"use strict";
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b===0n)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
function add(x,y){return q(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function neg(x){return [-x[0],x[1]]}
function sub(x,y){return add(x,neg(y))}
function mul(x,y){return q(x[0]*y[0],x[1]*y[1])}
function div(x,y){return q(x[0]*y[1],x[1]*y[0])}
function eq(x,y){return x[0]===y[0]&&x[1]===y[1]}
function sum(xs){return xs.reduce(add,q(0))}
function assert(x,msg){if(!x)throw Error(msg)}
function fixture(m){
 // weights p_j=2^{-j}/sum and A=i C, C_{ij}=1/[4(i-j)].
 const p=Array.from({length:m},(_,j)=>q(1n<<BigInt(m-1-j),(1n<<BigInt(m))-1n));
 const C=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>i===j?q(0):q(1,4*(i-j))));
 const L=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>mul(q(-2),mul(div(sub(p[i],p[j]),add(p[i],p[j])),C[i][j]))));
 let ns=0;
 for(let i=0;i<m;i++)for(let j=0;j<m;j++){assert(eq(L[i][j],L[j][i]),"L symmetry");assert(eq(L[i][j],L[m-1-i][m-1-j]),"L reversal");assert(eq(C[i][j],neg(C[m-1-i][m-1-j])),"C reversal");assert(eq(mul(add(p[i],p[j]),L[i][j]),mul(q(-2),mul(sub(p[i],p[j]),C[i][j]))),"Sylvester");ns+=4}
 const rowL=L.map(sum),rowC=C.map(sum);
 const comm=mul(q(4,m),sum(rowL.map((v,i)=>mul(v,rowC[i]))));
 assert(eq(comm,q(0)),"all-ones commutator must vanish exactly");
 const trL2=mul(q(1,m),sum(L.flat().map(x=>mul(x,x))));
 const vL2v=mul(q(1,m),sum(rowL.map(x=>mul(x,x))));
 const derivative=sub(vL2v,trL2);
 assert(derivative[0]>=0n,"nonnegative derivative");
 if(m>=3)assert(derivative[0]>0n,"positive derivative");
 // independent full G evaluation for modest fixtures.
 if(m<=12){
  let G=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>sum(Array.from({length:m},(_,k)=>sub(mul(q(-2),sub(mul(C[i][k],L[k][j]),mul(L[i][k],C[k][j]))),mul(L[i][k],L[k][j]))))));
  const H=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>q(i===j?0:-1,m)));
  const direct=sum(H.flat().map((x,k)=>mul(x,G[k%m][Math.floor(k/m)])));
  assert(eq(derivative,direct),"direct G trace agrees");
 }
 return {m,exactChecks:ns+2+(m>=3?1:0)+(m<=12?1:0),derivative:{numerator:derivative[0].toString(),denominator:derivative[1].toString()},positive:derivative[0]>0n};
}
const rows=[2,3,4,8,12,16,32,64].map(fixture);
console.log(JSON.stringify({allExactChecksPass:true,rows},null,2));
