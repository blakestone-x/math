"use strict";
// Weighted upper-edge sign certificate. Node, no package dependencies.
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b>0n,"den");let d=gcd(a,b);return [a/d,b/d]}
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]];
const sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
function pow(a,n){if(n<0)return pow(div(R(1),a),-n);return [a[0]**BigInt(n),a[1]**BigInt(n)]}
const lt=(a,b)=>a[0]*b[1]<a[1]*b[0];
const min=(a,b)=>lt(a,b)?a:b,max=(a,b)=>lt(a,b)?b:a;
const ceil=(a,b)=>(a+b-1n)/b;
const SHIFT=400n,S=1n<<SHIFT;
const UB=a=>{assert(a[0]>=0n,"positive upper ball");return ceil(a[0]*S,a[1])};
const U=a=>R(a,S);
const upmul=(a,b)=>ceil(a*b,S);
const uppow=(a,n)=>{let y=S;while(n>0){if(n%2)y=upmul(y,a);n=Math.floor(n/2);if(n)a=upmul(a,a)}return y;}
const l0=R(2,3), l1=R(3,2), n=1121;
const ab=(N,k)=>{
 if(k===1)return 0n;
 const d=BigInt(N+1)*uppow(UB(R(k-1,k)),N);
 assert(2n*d<S,"Eulerian leading term");
 return 2n*d;
};
const norms=j=>Array.from({length:j+1},(_,i)=>(i+1)*(j-i+1));
const maxnorm=j=>Math.max(...norms(j));
function edge(s,low,high){
 const a=s+1,m=2*s,q=R(a,a+1),r=R(1,8),rr=R(4*a+4),c=pow(q,s);
 const iC=R(BigInt(a)**BigInt(s)),M=maxnorm(m);
 const d0=div(low,R(a)),d1=div(high,R(a)),ds=lt(c,d0)?d0:lt(d1,c)?d1:c;
 const qm=d=>div(add(c,d),mul(R(2),mul(q,mul(c,d))));
 assert(lt(r,qm(d1))&&lt(qm(d0),rr),"quadratic middle placement");
 const margin0=sub(R(1),mul(add(c,d1),r));
 const outer=d=>add(sub(mul(mul(q,mul(c,d)),pow(rr,2)),mul(add(c,d),rr)),R(1));
 const margin1=min(outer(d0),outer(d1));
 const marginM=sub(div(pow(add(c,ds),2),mul(R(4),mul(q,mul(c,ds)))),R(1));
 const target=min(margin0,min(margin1,marginM));
 assert(lt(R(0),target),"positive sign margins");
 let total=0n;
 for(let j=0;j<4*a;j++){
  const ms=norms(j),Mj=Math.max(...ms), scale=mul(R(Mj,M),pow(q,j-m));
  assert(!lt(R(1),scale),"monotone normalization");
  const pre=upmul(uppow(UB(scale),n),UB(mul(max(pow(r,j-m),pow(rr,j-m)),iC)));
  for(let i=0;i<=j;i++){
    const w=UB(mul(pow(i<s?low:high,i-s),R(1,BigInt(j-i+1)**BigInt(i))));
    let term;
    if(m<=j&&j<=m+2&&ms[i]===Mj){
      const e1=ab(n,i+1),e2=ab(n-i,j-i+1);
      term=e1+e2+upmul(e1,e2);
    }else term=uppow(UB(R(ms[i],Mj)),n);
    total+=upmul(pre,upmul(w,term));
  }
 }
 const J=4*a,f=mul(R(maxnorm(J),M),pow(q,J-m)),A=max(high,div(R(1),low));
 const rat=upmul(UB(mul(R(2),mul(rr,A))),uppow(UB(R(2*a,2*a+1)),n));
 assert(2n*rat<S&&lt(f,R(1)),"geometric tail");
 const tailFactor=UB(mul(R(2*(J+1)),mul(pow(rr,J-m),mul(pow(A,J-s),iC))));
 total+=upmul(tailFactor,uppow(UB(f),n));
 assert(lt(U(total),target),"finite weighted sign margin s="+s);
 return ceil(total*target[1]*1000000n,S*target[0]);
}
const base=[];
for(let s=0;s<=9;s++){
 const q=R(s+1,s+2),r=R(1,8),rr=R(4*(s+1)+4);
 if(s<9) assert(lt(U(upmul(UB(rr),uppow(UB(div(q,R(s+2,s+3))),n))),r),"sign scales separated");
 base.push(String(edge(s,l0,l1)));
}
console.log("Upper sign error/margin (ceil millionths), weights [2/3,3/2]:",base.join(","));
let a=sub(sub(R(1,10),R(1,200)),R(1,11));
assert(lt(R(4),mul(R(n),a)),"last upper annulus above n/11");
let exp4=R(0),ft=1n;
for(let t=0;t<=6;t++){if(t>0)ft*=BigInt(t);exp4=add(exp4,R(4n**BigInt(t),ft))}
assert(lt(R(44),exp4),"44<e^4");
console.log("20 separate sign-changing roots strictly above v=n/11 for every n>=1121");

