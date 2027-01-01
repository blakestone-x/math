// Exact Haight integer-multiple packing certificate.
// Only integer arithmetic; no external libraries.
const B=[72,80,81,90,108,120,144], W=[120,126,140,120,75,60];
const Q=72, N=60, S=[[1215,1600],[1800,1920],[1944,2160],[3240,3600],[4800,4860]], R=720;
function assert(ok,info){if(!ok)throw Error(info);}
assert(S.reduce((z,[a,b])=>z+b-a,0)===1141,'primal measure numerator');
assert(W.reduce((z,w,i)=>z+w*(B[i+1]-B[i]),0)===6846,'dual integral numerator');
let tests=0;
for(let n=1;n<=6;n++)for(let m=n+1;m<=6;m++)for(let [a,b] of S)for(let [c,d] of S){
  // Compare the intervals (a/(Rn),b/(Rn)) and (c/(Rm),d/(Rm))
  // after scaling by R*n*m and restricting x>1.
  assert(Math.max(a*m,c*n,R*n*m)>=Math.min(b*m,d*n),'primal collision '+[n,m,a,b,c,d]);
  tests++;
}
let set=new Set([Q,N*Q]);
for(let n=1;n<=N;n++)for(let b of B)if(n*b<=N*Q)set.add(n*b);
const breaks=[...set].sort((a,b)=>a-b);
// D divisible by every possible denominator n.
let D=1n;for(let n=1n;n<=BigInt(N);n++)D*=n;
const eq=[];
for(let i=0;i+1<breaks.length;i++){
  let a=breaks[i], b=breaks[i+1], mid=a+b, num=0n;
  for(let n=1;n<=N;n++)for(let j=0;j<W.length;j++)
    if(2*n*B[j]<mid&&mid<2*n*B[j+1])num+=BigInt(W[j])*(D/BigInt(n));
  assert(num>=60n*D,'dual gap '+[a,b]);
  if(num===60n*D){if(eq.length&&eq[eq.length-1][1]===a)eq[eq.length-1][1]=b;else eq.push([a,b]);}
}
assert(JSON.stringify(eq)===JSON.stringify([[120,160],[180,216],[324,360],[480,486]]),'equality locus');
console.log('PRIMAL PASS '+tests+' exact distinct-multiplier interval comparisons.');
console.log('PRIMAL measure 1141/720; dual integral 6846/4320 = 1141/720.');
console.log('DUAL PASS '+(breaks.length-1)+' open rational cells on (1,60).');
console.log('DUAL equality intervals, endpoints /72: '+JSON.stringify(eq));
console.log('Analytic tail for s>=60: log(3) - 5/s > 1.');
console.log('PASS sharp value and equality-locus certificate.');
