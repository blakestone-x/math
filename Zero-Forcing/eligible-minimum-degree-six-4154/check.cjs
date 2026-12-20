'use strict';
const assert=require('node:assert/strict');
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b!==0n);if(b<0n){a=-a;b=-b}const d=gcd(a,b);return[a/d,b/d]}
const z=Q(0),one=Q(1),two=Q(2);
const add=([a,b],[c,d])=>Q(a*d+b*c,b*d);
const neg=([a,b])=>[-a,b];
const sub=(a,b)=>add(a,neg(b));
const mul=([a,b],[c,d])=>Q(a*c,b*d);
const div=([a,b],[c,d])=>Q(a*d,b*c);
const cmp=([a,b],[c,d])=>a*d-b*c;
function pow(a,k){let b=one;while(k-->0)b=mul(b,a);return b}
const p=Q(57,100),mu=Q(1,2),bound=Q(543,1000),f=Q(9,100);
const m=sub(sub(p,mul(sub(one,p),pow(p,5))),mul(mul(sub(mul(two,p),one),pow(p,4)),sub(Q(5),mul(Q(4),p))));
const u=sub(p,mul(pow(p,6),sub(Q(6),mul(Q(5),p))));
assert(cmp(m,u)>0n);
assert(cmp(add(mul(sub(one,f),m),mul(f,u)),mu)>0n);
assert(cmp(mul(Q(3),div(sub(one,p),p)),one)>0n);
assert(cmp(mul(Q(797,1000),Q(4,7)),Q(457,1000))<0n);
assert(cmp(mul(sub(one,Q(60,293)),Q(4,7)),Q(457,1000))<0n);
// Log by the atanh series at (x-1)/(x+1), scaled to 1 <= x <= 2.
function logUnit(x){
 assert(cmp(x,one)>=0n && cmp(x,two)<=0n);
 const y=div(sub(x,one),add(x,one)), y2=mul(y,y), N=24;
 let t=y,sum=z;
 for(let i=0;i<N;i++){sum=add(sum,div(t,Q(2*i+1)));t=mul(t,y2)}
 const low=mul(two,sum), err=div(mul(two,t),mul(Q(2*N+1),sub(one,y2)));
 return [low,add(low,err)];
}
const log2=logUnit(two);
function logI(x){
 assert(cmp(x,z)>0n);
 let s=0;
 while(cmp(x,one)<0n){x=mul(two,x);s--}
 while(cmp(x,two)>0n){x=div(x,two);s++}
 const [a,b]=logUnit(x);
 return [add(a,mul(Q(s),log2[s<0?1:0])),add(b,mul(Q(s),log2[s<0?0:1]))];
}
const xlog=(x,upper)=>cmp(x,z)===0n?z:mul(x,logI(x)[upper?1:0]);
for(const r of [Q(457,1000),mu]){
 const low=sub(add(sub(sub(xlog(mu,false),xlog(sub(mu,r),true)),xlog(bound,true)),
     xlog(sub(bound,r),false)),mul(r,logI(p)[1]));
 assert(cmp(low,Q(12,100))>0n);
}
function C(n,k){if(k<0n||k>n)return 0n;let v=1n;for(let i=1n;i<=k;i++)v=v*(n-i+1n)/i;return v}
let tested=0,exceptional=0;
const fallback=new Set();
for(let n=7n;n<100n;n++) for(let s=0n;s<n;s++){
 let oddMin=7n-s>1n?7n-s:1n;
 if(oddMin%2n===0n)oddMin++;
 for(let q=1n;(q-1n)*oddMin+1n<=n-s;q++){
   const d=q-s;
   if(100n*d<=9n*n || (n-d)%2n)continue;
   tested++;
   let best=n;
   for(let j=1n;j<=d;j++){
     const removed=((d-j)*(n-s)+q-1n)/q, count=1n<<j;
     const w=(n-s-removed)*count/(2n*(count-1n));
     if(w<best)best=w;
   }
   if(best>457n*n/1000n+1n){
      for(let k=457n*n/1000n+1n;2n*k<=n;k++){
        assert(C(n,k)-6n*n*C(n-7n,k-6n)>=C(n-k,k));
        fallback.add(n+'/'+k);
      }
      exceptional++;
   }
 }
}
assert.equal(tested,25398);
assert.equal(exceptional,13);
assert.equal([...fallback].join(','),'16/8,18/9,20/10,22/11');
console.log('Passed exact matching, tail, two log intervals and '+tested+
            ' finite separator parameter tuples (four distinct first-actor fallback pairs).');
