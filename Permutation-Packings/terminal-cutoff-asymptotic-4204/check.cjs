const assert=require('node:assert/strict');
const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a<0n?-a:a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);const g=gcd(a,b); return [a/g,b/g];};
const add=(a,b)=>R(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]];
const sub=(a,b)=>add(a,neg(b)),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),sum=A=>A.reduce(add,R(0));
const eq=(a,b)=>assert.deepEqual(a,b);

let cases=0;
for(let g=4;g<=20;g++)for(let den=1;den<=10;den++)for(let off=0;off<=8;off++){
 const ac=R(2*g,g-3),a=sub(ac,R(off,20*den)),d=add(R(g),a),r0=div(add(a,R(1)),d);
 const A=Array.from({length:g-2},(_,j)=>R(j+2,g)).concat([R(g+1,g)]);
 const B=Array.from({length:g-1},(_,j)=>div(add(a,R(j+1)),d));
 const C=B.slice(1).concat([add(R(1),r0)]),beta=C.map((v,i)=>sub(v,A[i]));
 const S=sum(beta),delta=sub(R(1),S),kappa=mul(R(1,2),sub(sum(A.map(v=>mul(v,v))),sum(B.map(v=>mul(v,v)))));
 eq(S,div(mul(R(g-1,2),a),d));eq(delta,div(mul(R(g-3),sub(ac,a)),mul(R(2),d)));
 eq(sub(sum(B),sum(A)),neg(delta)); assert(beta.every(x=>x[0]>0n));
 const c=div(sum(beta.map((v,i)=>mul(v,sub(mul(R(1,2),sub(R(1),v)),A[i])))),S);
 eq(mul(S,c),sub(sub(kappa,mul(R(1,2),delta)),r0));
 if(!off){
  eq(kappa,R((g-2)*(g+1),6*g*(g-1)));eq(add(c,r0),kappa);
  eq(div(mul(mul(R(2),kappa),mul(d,d)),R(g-3)),R(g*(g-1)*(g-2)*(g+1),3*(g-3)**3));
  if(g===4){eq(c,R(-11,18));eq(kappa,R(5,36));}
 }
 cases++;
}
console.log({exactParameterCases:cases});