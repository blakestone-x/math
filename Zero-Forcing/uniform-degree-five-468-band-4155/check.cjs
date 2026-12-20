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

const p=Q(53,100),mu=Q(468,1000),f=Q(5,100);
const m=sub(sub(p,mul(sub(one,p),pow(p,4))),mul(mul(sub(mul(two,p),one),pow(p,3)),sub(Q(4),mul(Q(3),p))));
const u=sub(p,mul(pow(p,5),sub(Q(5),mul(Q(4),p))));
assert(cmp(m,u)>0n);
assert(cmp(add(mul(sub(one,f),m),mul(f,u)),mu)>0n);
assert(cmp(mul(Q(2),div(sub(one,p),p)),one)>0n);
assert(cmp(Q(3675,100000),pow(Q(3,16),2))>0n);
assert(cmp(mul(Q(71,100),Q(4,7)),Q(409,1000))<0n);
const v=Q(86,100), w=sub(one,v);
const cutoff=add(div(v,two),mul(pow(w,2),add(one,v)));
assert(cmp(cutoff,mu)<0n);
const g4=add(mul(two,pow(w,4)),mul(Q(4),mul(v,pow(w,3))));
assert(cmp(g4,mul(pow(w,2),add(one,v)))<0n);
assert(cmp(mul(two,mul(pow(w,2),add(one,v))),v)<0n);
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

for(const [r,bound] of [[Q(409,1000),Q(591,1000)],[Q(44,100),Q(591,1000)],[Q(44,100),Q(56,100)],[mu,Q(56,100)]]){
 const low=sub(add(sub(sub(xlog(mu,false),xlog(sub(mu,r),true)),xlog(bound,true)),
     xlog(sub(bound,r),false)),mul(r,logI(p)[1]));
 assert(cmp(low,Q(3,100))>0n);
}
const C=(n,k)=>{if(k<0n||k>n)return 0n;let v=1n;for(let i=1n;i<=k;i++)v=v*(n-i+1n)/i;return v};
const memo=new Map();
let tested=0,fallback=0;
for(let n=6n;n<200n;n++) for(let s=0n;s<n;s++){
 let oddMin=6n-s>1n?6n-s:1n;
 if(oddMin%2n===0n)oddMin++;
 for(let q=1n;(q-1n)*oddMin+1n<=n-s;q++){
   const d=q-s;
   if(100n*d<=5n*n || (n-d)%2n)continue;
   tested++;
   let best=n;
   for(let j=1n;j<=d&&j<=8n;j++){
     const removed=((d-j)*(n-s)+q-1n)/q, count=1n<<j;
     const w=(n-s-removed)*count/(2n*(count-1n));
     if(w<best)best=w;
   }
   for(let k=(409n*n)/1000n+1n;(1000n*k<=468n*n)&&best>k;k++){
     const key=n+'/'+d+'/'+k;
     if(!memo.has(key)){
       const left=C(n,k)-5n*n*C(n-6n,k-5n),right=C(n-k,k);
       if(left<right){
         const [a,b]=add(mul(Q(n-d),m),mul(Q(d),u));
         assert(a>b*(k-1n));
         let L=1n,R=1n;
         for(let i=0n;i<k;i++){
           L*=100n*(a-b*i);
           R*=53n*b*(n-k-i);
         }
         assert(L>=R);
         fallback++;
       }
       memo.set(key,true);
     }
   }
 }
}
assert.equal(tested,271069);
assert.equal(fallback,115);
console.log('Degree-five band checks passed: '+tested+' tuples and '+fallback+' distinct exact mixture products.');
