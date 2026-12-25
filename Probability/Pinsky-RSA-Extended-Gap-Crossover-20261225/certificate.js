// Exact integer upper certificate: integral of e^(4r)*((1-r)/(1+r))^2 against 2r dr
// Monotone left rectangles, Taylor terms individually rounded upward.
const N=200n,D=1000000000n;
const ceildiv=(a,b)=>(a+b-1n)/b;
let sum=0n;
for(let j=0n;j<N;j++){
 let num=1n,den=1n,E=D;
 for(let k=1n;k<=21n;k++){
  num*=4n*j;
  den*=N*k;
  const term=ceildiv(num*D,den);
  if(k<21n)E+=term;
  else E+=ceildiv(term*11n,9n);
 }
 sum+=ceildiv(E*(2n*j+1n)*(N-j)**2n,N*N*(N+j)**2n);
}
if(sum!==498412887n || 2n*sum>=D)throw Error("certificate failed");
console.log("PASS",sum.toString()+"/"+D.toString());
