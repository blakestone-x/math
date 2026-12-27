function partition(A) {
  const T=A.reduce((a,b)=>a+b,0);
  if(T%2)return false;
  let bits=1n;
  for (const a of A) bits|=bits<<BigInt(a);
  return ((bits>>BigInt(T/2))&1n)===1n;
}
function reduce(A) {
  const n=A.length, P=A.map(x=>2*(n+1)*x+1).concat(Array(n).fill(1));
  const S=P.reduce((a,b)=>a+b,0),M=S%2===0?S+1:S+2;
  let J=1;while(2**(J+1)-2<2*M)J++;
  const F=Array(1+2*(J+2)).fill(M);
  for(let j=1;j<=J;j++)F.push(...Array(4).fill(M+2**j));
  const K=F.reduce((a,b)=>a+b,0);
  return {P,F,K,A:P.concat(F,[K,K])};
}
function flex(A){return A.every((_,i)=>partition(A.filter((_,j)=>j!==i)))}
let count=0, yes=0;
for(let n=1;n<=4;n++){
 const walk=A=>{
 if(A.length===n){
 const R=reduce(A), p=partition(A), f=flex(R.A);
 if(p!==f||!flex(R.F))throw Error(JSON.stringify({A,p,f}));
 const sum=R.F.reduce((a,b)=>a+b,0);
 let bits=1n;for(const x of R.F) bits|=bits<<BigInt(x);
 const S=R.P.reduce((a,b)=>a+b,0);
 for(let r=-S+1;r<=S-1;r+=2)if(((bits>>BigInt((sum+r)/2))&1n)!==1n)throw Error("odd residual");
 count++;yes+=p?1:0;return;
 }
 for(let a=A.at(-1)??1;a<=5;a++)walk(A.concat(a));
 };walk([]);
}
console.log({count,yes});