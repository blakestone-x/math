// Exact rational regression for explicit SP18 witness families.
// Deliberately uses only BigInt; no floating point matrix arithmetic.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const F=(a,b=1n)=>{if(b===0n)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const add=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const neg=x=>[-x[0],x[1]];
const sub=(x,y)=>add(x,neg(y));
const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);
const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const gt=(x,y)=>x[0]*y[1]>y[0]*x[1];
const norm2=x=>x.reduce((s,y)=>add(s,mul(y,y)),F(0n));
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
 }
 return x;
}
function power(A,q){let x=A.map((_,i)=>F(i===0?1n:0n));for(let h=0;h<q;h++)x=solve(A,x);return x}
function one(q,scale,short){
 let m=BigInt(q*scale),a=m*m,n=q+1,h=F(1n,m),K=1n+4n*a;
 let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>F(i===j?1n:0n)));
 for(let i=0;i<q;i++){
   let l=(short?i===0:i===q-1)?h:F(1n),r=F(-1n),v=[l,r];
   for(let j=0;j<2;j++)for(let k=0;k<2;k++)A[i+j][i+k]=add(A[i+j][i+k],mul(F(a),mul(v[j],v[k])));
 }
 let T=A.slice(0,q).map(r=>r.slice(0,q)),u=power(A,q),x=power(T,q);x.push(F(0n));
 let numerator=norm2(u.map((v,i)=>sub(v,x[i])));
 let denom=norm2(u.slice(short?1:q));
 if(!gt(denom,F(0n)))throw Error("zero optimum");
 // Theorems 2/3: squared ratio >= qK/400 or K/(400q).
 let lower=short?F(K,400n*BigInt(q)):F(BigInt(q)*K,400n);
 if(!gt(numerator,mul(denom,lower)))throw Error("lower witness failed "+q+" "+short);
 // Theorem 1's weaker, convenient squared upper 1+2qK.
 if(gt(numerator,mul(norm2(u.slice(q)),F(1n+2n*BigInt(q)*K))))throw Error("upper failed");
}
let tested=0;for(let q=2;q<=12;q++)for(let scale of [10,20,100])for(let short of [false,true]){one(q,scale,short);tested++}
console.log("PASS "+tested+" exact rational SP18 witness checks (q=2..12; three condition scales; two comparators)");
