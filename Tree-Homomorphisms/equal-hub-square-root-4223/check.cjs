'use strict';
// Exact BigInt-rational arithmetic; no floating point in certificate construction or verification.
function gcd(a,b){ a=a<0n?-a:a; while(b){[a,b]=[b,a%b];} return a; }
function f(a,b=1n){ a=BigInt(a); b=BigInt(b); if(!b)throw Error('zero denominator'); if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return [a/g,b/g]; }
const add=([a,b],[c,d])=>{const g=gcd(b,d);return f(a*(d/g)+c*(b/g),b*(d/g));};
const mul=([a,b],[c,d])=>f(a*c,b*d);
const neg=([a,b])=>[-a,b], sub=(a,b)=>add(a,neg(b));
const cmp=([a,b],[c,d])=>a*d-c*b;
const min=(a,b)=>cmp(a,b)<=0n?a:b;
const zero=f(0), one=f(1), two=f(2), half=f(1,2);
const assert=(x,msg)=>{if(!x)throw Error(msg);};
const sum=a=>a.reduce(add,zero);

function certify(m,n){
  assert(Number.isSafeInteger(m)&&m>=3&&m%2===1,'need odd m >=3');
  assert(Number.isSafeInteger(n)&&n>=2,'need n >=2');
  const N=BigInt(n), M=BigInt(m), k=(m-1)/2;
  const c=f(4n*N+1n,M), beta=mul(sub(c,one),f(1n,4n*N)), lam=mul(c,f(1n,2n*N));
  assert(cmp(c,one)>=0n,'edge load below 1');
  const Q=Array(m).fill(zero);
  let T=zero, early=true, left=zero;
  for(let p=0;2*p<k;p++){
    const g=add(sub(mul(f(4),beta),lam),mul(f(BigInt(p),N),lam));
    const A=sub(g,mul(f(1n,N),T));
    const R=early?zero:min(mul(half,beta),mul(g,f(N,2n*(N-1n))));
    const next=early?min(zero,add(T,A)):zero;
    Q[2*p]=mul(two,sub(R,T)); left=add(left,Q[2*p]);
    if(2*p+1<k){Q[2*p+1]=sub(add(add(lam,T),next),mul(two,R));left=add(left,Q[2*p+1]);}
    T=next;
    if(cmp(next,zero)===0n&&cmp(A,zero)>=0n)early=false;
  }
  Q[k]=sub(one,mul(two,left));
  for(let i=0;i<k;i++)Q[m-1-i]=Q[i];
  assert(Q.every(x=>cmp(x,zero)>=0n),'negative central-edge probability');
  assert(cmp(sum(Q),one)===0n,'wrong central normalization');

  // Reconstruct all hub masses, drift, backtracking, and arm marginals.
  // No recurrence formulas from generation are used in these tests.
  const h=Array.from({length:m+1},(_,i)=>mul(half,add(Q[i-1]??zero,Q[i]??zero)));
  const target=Array(m).fill(zero), v=Array(m+1).fill(zero), t=Array(m+1).fill(zero);
  let z=zero;
  for(let i=1;i<m;i+=2){z=add(z,h[i]);t[i]=mul(z,f(1n,N));}
  z=zero;
  for(let i=m-1;i>0;i-=2){z=add(z,h[i]);t[i]=mul(z,f(1n,N));}
  for(let i=0;i<=m;i++){
    if(cmp(t[i],zero)===0n)continue;
    const j=i+(i%2?2:-2), e=Math.min(i,j);
    target[e]=add(target[e],t[i]);target[e+1]=add(target[e+1],t[i]);v[j]=add(v[j],t[i]);
  }
  const b=target.map((x,i)=>mul(half,sub(mul(sub(c,Q[i]),f(1n,2n*N)),x)));
  let rPrev=zero;
  for(let i=0;i<=m;i++){
    const L=sub(b[i-1]??zero,rPrev), R=sub(sub(h[i],t[i]),L);
    assert(cmp(L,zero)>=0n&&cmp(R,zero)>=0n,'negative backtrack at vertex '+i);
    if(i>0)target[i-1]=add(target[i-1],mul(two,L));
    if(i<m)target[i]=add(target[i],mul(two,R));
    else assert(cmp(R,zero)===0n,'excess backtrack at last vertex');
    v[i]=add(v[i],add(L,R));rPrev=R;
  }
  const degreeLoad=target.map((x,i)=>add(Q[i],mul(f(2n*N),x)));
  assert(degreeLoad.every(x=>cmp(x,c)===0n),'nonuniform edge load');
  for(let i=0;i<=m;i++){
    const weightedDegree=add(degreeLoad[i-1]??zero,degreeLoad[i]??zero);
    const charge=sub(mul(f(2n*(N-1n)),h[i]),mul(f(2n*N),v[i]));
    assert(cmp(charge,i===0||i===m?neg(one):zero)===0n,'wrong vertex charge at '+i);
    assert(cmp(mul(half,sub(weightedDegree,charge)),c)<=0n,'occupancy above cap at '+i);
  }
  return [m,n,4*n+1];
}
if(typeof module!=='undefined'){
  module.exports=certify;
  if(require.main===module){
    let args=process.argv.slice(2).map(Number);
    if(!args.length)args=[1001,484,1003,485,20001,9901,20003,9902];
    assert(args.length%2===0,'pass m n pairs');
    while(args.length)console.log(certify(...args.splice(0,2)).join(' '));
  }
}
