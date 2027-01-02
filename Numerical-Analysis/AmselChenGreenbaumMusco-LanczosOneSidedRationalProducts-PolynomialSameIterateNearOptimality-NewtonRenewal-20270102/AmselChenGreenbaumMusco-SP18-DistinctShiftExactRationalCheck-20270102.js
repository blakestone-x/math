// Exact rational regression for the Newton renewal theorem.
// No floating point matrix arithmetic or square roots are used.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const F=(a,b=1n)=>{if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};
const add=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const neg=x=>[-x[0],x[1]],sub=(x,y)=>add(x,neg(y));
const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]),div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const gt=(x,y)=>x[0]*y[1]>y[0]*x[1],sq=x=>mul(x,x),sum=a=>a.reduce(add,F(0n));
const norm2=x=>sum(x.map(sq));
function solve(A,b){
 let M=A.map((r,i)=>[...r,b[i]]),n=A.length;
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
   const w=div(M[j][i],M[i][i]);
   for(let k=i;k<=n;k++)M[j][k]=sub(M[j][k],mul(w,M[i][k]));
 }
 let x=Array.from({length:n},()=>F(0n));
 for(let i=n-1;i>=0;i--){
   let z=M[i][n];for(let j=i+1;j<n;j++)z=sub(z,mul(M[i][j],x[j]));
   x[i]=div(z,M[i][i]);
 }return x;
}
function product(A,poles){
 let x=A.map((_,i)=>F(i===0?1n:0n));
 for(let z of poles)x=solve(A.map((r,i)=>r.map((a,j)=>i===j?sub(a,F(z)):a)),x);
 return x;
}
let seed=2463534242;function rand(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n}
let tests=0,mix=0;
for(let n=2;n<=7;n++)for(let t=0;t<12;t++){
 let edges=Array.from({length:n-1},()=>BigInt(1+rand(4)));
 let d=Array.from({length:n},(_,i)=>1n+(i?edges[i-1]:0n)+(i<n-1?edges[i]:0n)+BigInt(rand(6)));
 let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>F(i===j?d[i]:Math.abs(i-j)===1?-edges[Math.min(i,j)]:0n)));
 // Gershgorin encloses [1,22] uniformly.
 let alpha=1n,beta=22n,k=1+rand(n-1),T=A.slice(0,k).map(r=>r.slice(0,k));
 let p=Array.from({length:1+rand(6)},()=>-BigInt(rand(12))),nearest=p.reduce((a,b)=>a>b?a:b),first=p.indexOf(nearest);
 let u=product(A,p),v=product(T,p);while(v.length<n)v.push(F(0n));
 let E=norm2(u.slice(k)),N=norm2(u.map((a,i)=>sub(a,v[i])));
 let kap=F(beta-nearest,alpha-nearest),A2=div(sq(sub(kap,F(1n))),mul(F(4n),kap));
 let R=mul(F(beta-nearest),sum(p.filter((_,i)=>i!==first).map(z=>F(1n,alpha-z))));
 // Exact comparison N/E <= 1+A2+R+2sqrt(A2 R).
 let excess=sub(div(N,E),add(F(1n),add(A2,R)));
 if(gt(excess,F(0n))&&gt(sq(excess),mul(F(4n),mul(A2,R))))throw Error("sharp product bound");
 tests++;
 // Positive mixture with a second list and arbitrary nonnegative weights.
 let p2=Array.from({length:1+rand(6)},()=>-BigInt(rand(12))),u2=product(A,p2),v2=product(T,p2);while(v2.length<n)v2.push(F(0n));
 let w1=F(BigInt(1+rand(7))),w2=F(BigInt(1+rand(7)));
 let um=u.map((a,i)=>add(mul(w1,a),mul(w2,u2[i]))),vm=v.map((a,i)=>add(mul(w1,a),mul(w2,v2[i])));
 let Em=norm2(um.slice(k)),Nm=norm2(um.map((a,i)=>sub(a,vm[i])));
 if(gt(Nm,mul(Em,F(1n+2n*6n*22n))))throw Error("mixture bound");
 mix++;
}
console.log("PASS "+tests+" exact product checks and "+mix+" exact positive-mixture checks");
