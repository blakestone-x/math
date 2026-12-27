function partition(A) {
  const T=A.reduce((a,b)=>a+b,0);
  if(T%2)return false;
  let bits=1n, mask=(1n<<BigInt(T/2+1))-1n;
  for(const a of A)bits=(bits|(bits<<BigInt(a)))&mask;
  return ((bits>>BigInt(T/2))&1n)===1n;
}
function reduce(A){
  const B=16, H=2*B*A.reduce((a,b)=>a+b,0)+20;
  const P=[1,3,5,7];
  A.forEach((x,i)=>{const W=(2*H+1)*3**i;P.push(W,W+2*B*x)});
  const S=P.reduce((a,b)=>a+b,0);
  let N=12;while(2**N<S+3)N++;
  let U=2**N,M=U+1,J=N+2,F=[M],used=new Set(F);
  function block(j){
    const D=2**j,delta=j===1?4:2;
    for(let L=M+2;;L+=2){
      const X=[L,L+D,L+delta,L+D+delta];
      if(X.every(x=>!used.has(x))){X.forEach(x=>{used.add(x);F.push(x)});break;}
    }
  }
  for(let j=1;j<=J;j++){block(j);block(j)}
  block(1);block(1);
  const K=F.reduce((a,b)=>a+b,0),R=P.concat(F,[K,K+2]);
  if(new Set(R).size!==R.length||R.some(x=>x%2!==1))throw Error("not distinct odd");
  return {P,F,K,R,S};
}
function flex(A){return A.every((_,i)=>partition(A.filter((_,j)=>i!==j)))}
let count=0,yes=0;
for(const A of [[1],[2],[1,1],[1,2],[2,2],[2,3],[1,1,2],[1,2,3],[1,1,1],[2,3,4]]){
 const R=reduce(A),p=partition(A),f=flex(R.R);
 if(p!==f||!flex(R.F))throw Error(JSON.stringify({A,p,f}));
 count++;yes+=p?1:0;
}
console.log({count,yes});