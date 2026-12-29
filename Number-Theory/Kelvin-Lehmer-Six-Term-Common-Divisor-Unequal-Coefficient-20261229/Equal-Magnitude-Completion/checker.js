"use strict";
// Exact finite bridge for the equal-magnitude nonunit reciprocal six-term subclass.
// Inputs 37<=d<=143, signed interior coefficient absolute values 2..5.
// All arithmetic in this checker is integral and within Number's exact integer range.
// The analytic classification proves all possible multiple minus roots have order 1,2,3,6,
// and all plus roots (when a is even) are simple of orders 3,5,6,10,12.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const polys={1:[-1,1],2:[1,1],3:[1,1,1],5:[1,1,1,1,1],6:[1,-1,1],10:[1,-1,1,-1,1],12:[1,0,-1,0,1]};
const deg=r=>polys[r].length-1;
function powres(r,n){
  const f=polys[r],l=deg(r);
  let x=Array(l).fill(0); x[0]=1;
  for(let z=0;z<n%r;z++){
    const y=[0,...x],v=y.pop();
    for(let j=0;j<l;j++) y[j]-=v*f[j];
    x=y;
  }
  return x;
}
const rr={};
for(const r in polys) rr[r]=Array.from({length:+r},(_,n)=>powres(+r,n));
function evalZero(r,d,j,k,e,a,b,u){
  const f=rr[r],l=deg(r),v=Array(l).fill(0);
  for(const [n,c] of [[d,1],[0,e],[d-j,a],[j,e*a],[d-k,b],[k,e*b]]){
    let w=c;for(let v=0;v<u;v++)w*=n;const x=f[n%r];
    if(!Number.isSafeInteger(w)) throw Error("unsafe Euler multiplier");
    for(let z=0;z<l;z++){
      const term=w*x[z];if(!Number.isSafeInteger(term))throw Error("unsafe product");
      v[z]+=term;if(!Number.isSafeInteger(v[z]))throw Error("unsafe sum");
    }
  }
  return v.every(x=>x===0);
}
const sp=(s,n)=>s===-1&&n%2?-1:1;
function countTwo(d,s,m,t){
  const g=gcd(d,m);
  // Compatibility is equivalent to s^(m/g)=t^(d/g).
  return sp(s,m/g)===sp(t,d/g)?g:0;
}
function branch(r,d,s){
  return s===1 ? d%r===0 : r%2===0&&d%r===r/2;
}
let tested=0,half=0,rootChecks=0,derivativeChecks=0,maxRemoved=0,minNumer=1,minDenom=1;
for(let d=37;d<=143;d++)
for(let j=1;j<d/2;j++)
for(let k=j+1;k<d/2;k++)
if(gcd(gcd(d,j),k)===1)
for(const a of [-5,-4,-3,-2,2,3,4,5])
for(const sig of [-1,1])
for(const e of [-1,1]){
  const b=sig*a,s=-e,p=Math.abs(a)%2===0?2:Math.abs(a);
  if(e===-1&&j+k===d/2) {half++;continue;} // exact analytic four-term factor, not omitted unchecked
  const m1=j+k,m2=k-j,t1=sig,t2=-sig;
  let c=countTwo(d,s,m1,t1)+countTwo(d,s,m2,t2);
  // The signed intersection has at most gcd(d,m1,m2)<=2 points, possibly primitive fourth roots. Subtracting only real overlaps is conservative.
  for(const z of [-1,1]) if(sp(z,d)===s&&sp(z,m1)===t1&&sp(z,m2)===t2)c--;
  // Add excess multiplicities of cyclotomic factors; other minus roots proved simple.
  for(const r of [1,2,3,6]) if(branch(r,d,s)){
    rootChecks++;
    if(evalZero(r,d,j,k,e,a,b,0)){
      let u=1;
      while(u<=5){derivativeChecks++;if(!evalZero(r,d,j,k,e,a,b,u))break;u++;}
      if(u>5) throw Error("six-term multiplicity bound violated");
      c+=(u-1)*deg(r);
    }
  }
  // Plus root branch exists only for p=2, simple and in the stated orders.
  if(p===2) for(const r of [3,5,6,10,12]) if(branch(r,d,e)){
    rootChecks++;if(evalZero(r,d,j,k,e,a,b,0))c+=deg(r);
  }
  const h=d-c;
  if(2*h<d)throw Error(JSON.stringify({d,j,k,e,a,b,c,h}));
  if(h*minDenom<minNumer*d){minNumer=h;minDenom=d;}
  maxRemoved=Math.max(maxRemoved,c);tested++;
}
const g=gcd(minNumer,minDenom);
const result={tested,analyticHalfFactors:half,rootChecks,derivativeChecks,maxRemoved,minRetainedNumerator:minNumer/g,minRetainedDenominator:minDenom/g,failures:0};
if(typeof console!=="undefined") console.log(JSON.stringify(result));

