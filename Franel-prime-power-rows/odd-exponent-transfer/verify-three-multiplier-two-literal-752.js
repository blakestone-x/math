
"use strict";
function mod(x,m){return (x%m+m)%m}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}

function literal(q,z,first){
 const N=3**q,U=N/3, m=3*q+19, M=3n**BigInt(m), E=3n**BigInt(m+10), S=3n**BigInt(3*q-1), R=2n**BigInt(2*(N-U))%E;
 const terms=[];for(let j=1;j<=2*m+1;j+=2){let v=j,g=1n;while(v%3===0){v/=3;g*=3n;}terms.push([g,inv(BigInt(v),M)])}
 function log(a) {
  const b=mod((a-1n)*inv(a+1n,E),E), u=b*b%E;
  let x=b,d=0n;for(const [g,i] of terms){if(x%g)throw Error("valuation");d=(d+x/g*i)%M;x=x*u%E;}
  return 2n*d%M;
 }
 function calc(n,r) {
  let v=1n, sums=[0n,0n,0n];
  for(let k=0;k<n;k++){
   const a=mod((k%2?-v:v)*r,E), L=log(a);
   let w=z===1?a:inv(a,M)**BigInt(-z)%M;
   if(k%2)w=-w;
   if(first)w=w*L%M;
   for(let j=0;j<3;j++){sums[j]=(sums[j]+w)%M;w=w*L%M;}
   v=v*BigInt(2*n-1-k)/BigInt(k+1);
  }
  return sums;
 }
 const x=calc(N,1n),y=calc(U,R);
 return x.map((v,j)=>{
  const f=[1n,1n,2n,6n][j+first],g=f%3n===0n?3n:1n,d=mod(v-y[j],M);
  if(d%(S*g))throw Error("literal normalization");
  return Number(mod(d/(S*g)*inv(f/g,M),z===1?2187n:1594323n));
 });
}
const expected=[[371,1649,2022],[429,1563,887],[162,198,659],[1629,2016,1838],[198,1638,272],[279,504,2135],[522,1476,1163],[1251,18,434]];
for(let q=1;q<=8;q++){
 const d=literal(q,1,1);if(String(d)!==String(expected[q-1]))throw Error("literal "+q);
 console.log(JSON.stringify([q,d]));
}
const t=literal(3,-8,0);if(String(t)!=="787320,1148175,1233612")throw Error("literal shifted");
console.log(JSON.stringify(["q=3 shift z=-8",t]));
