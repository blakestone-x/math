// Exact independent rational specialization of Schur determinant identity, 375 fixtures.
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]], sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),sq=a=>mul(a,a);
const one=R(1),two=R(2),three=R(3);let cnt=0,bad=0;
for(let Y=1;Y<6;Y++){let y=R(Y,7);for(let S=1;S<6;S++){
 let s=add(sq(y),mul(sub(one,sq(y)),R(S,6))),nu=sub(one,s);
 for(let X=1;X<=5;X++)for(let E=1;E<=X;E++){
 let xi=R(X),eta=R(E),den=sub(sq(xi),mul(sq(eta),s)),k=div(sub(xi,mul(eta,y)),den),
 B=sub(div(eta,y),mul(mul(sq(eta),nu),k)),
 G=add(neg(mul(eta,sub(two,s))),div(mul(mul(sq(eta),nu),sub(mul(xi,y),mul(eta,s))),den)),
 A=sub(add(xi,div(mul(mul(eta,y),nu),s)),mul(mul(sq(eta),nu),k)),
 L=sub(mul(A,B),div(sq(G),s)),h=mul(mul(three,xi),mul(eta,y)),
 Rt=div(mul(mul(eta,sub(xi,mul(eta,y))),sub(mul(s,add(sub(sq(xi),sq(eta)),h)),h)),mul(mul(s,y),den));
 cnt++;if(sub(L,Rt)[0]!==0n)bad++;
}}}
console.log({cnt,bad});if(bad)throw Error("determinant identity failed");

