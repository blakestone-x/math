'use strict';
// Exact finite models for the interval-block formulas. The separable kernel's
// analytic identification and jump-tail bounds are proved in theorem.md.
const nu=[1,12,6,4,3,2,1], mu=[nu[1],...nu.slice(1)], total=nu[0]+2*nu.slice(1).reduce((a,b)=>a+b,0);
const wt=(a,m)=>m[Math.abs(a)]??0;
const ints=(a,b)=>Array.from({length:b-a+1},(_,i)=>i+a);
let cases=0;
for(let a=-8;a<=8;a++)for(let b=a;b<=8;b++)for(let c=-8;c<=8;c++)for(let d=c;d<=8;d++){
  if(!(a===c&&b===d)&&!(b<c||d<a))continue;
  const mass=(x,m)=>ints(c,d).reduce((q,y)=>q+wt(y-x,m),0);
  const xNear=ints(a,b).reduce((p,x)=>Math.abs(2*x-c-d)<Math.abs(2*p-c-d)?x:p,a);
  const xFar=Math.abs(2*a-c-d)>=Math.abs(2*b-c-d)?a:b;
  const corr=a===c&&b===d?nu[1]-nu[0]:0;
  const rows=ints(a,b).map(x=>mass(x,nu));
  if(Math.min(...rows)!==mass(xFar,mu)-corr||Math.max(...rows)!==mass(xNear,mu)-corr)throw Error('block extrema');
  cases++;
}
for(let R=1;R<10;R++){
  const reward=x=>ints(-6,6).reduce((s,j)=>s+wt(j,nu)*(Math.abs(x+j)>=R?(x+j)**2:0),0);
  for(let j=0;j<R;j++){
    if(reward(j)!==reward(-j)||j>0&&reward(j)<reward(j-1))throw Error('exterior payoff');
  }
}
// Exact mesh-vertex comparison: greedy optimum of a boxed simplex with an
// exterior coordinate of objective coefficient zero, benchmarked by brute force.
let checks=0;
for(let k=1;k<=6;k++)for(let l=1;l<=6;l++)for(let j=0;j<=3;j++){
  const lo=[j,0,2],hi=[j+k,l,4],mass=lo.reduce((a,b)=>a+b,0)+Math.floor((k+l+2)/2), coef=[l-k,2-k,0];
  function greedy(sign){
    const order=[0,1,2].sort((a,b)=>sign*(coef[b]-coef[a])), p=lo.slice();
    let extra=mass-p.reduce((a,b)=>a+b,0);
    for(const i of order){const take=Math.min(extra,hi[i]-p[i]);p[i]+=take;extra-=take;}
    if(extra!==0)throw Error('invalid simplex');
    return p.reduce((s,z,i)=>s+z*coef[i],0);
  }
  const vals=[];
  for(let a=lo[0];a<=hi[0];a++)for(let b=lo[1];b<=hi[1];b++){
    const c=mass-a-b;if(c>=lo[2]&&c<=hi[2])vals.push(a*coef[0]+b*coef[1]+c*coef[2]);
  }
  if(greedy(1)!==Math.max(...vals)||greedy(-1)!==Math.min(...vals))throw Error('greedy rows');
  checks++;
}
console.log({cases,simplexChecks:checks,totalJumpWeight:total});
