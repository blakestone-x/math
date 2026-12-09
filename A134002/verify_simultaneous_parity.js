"use strict";
// Exact integers only. Run with Node.js; no packages.
function sqrt(n) {
  if (n < 0n) return -1n;
  if (n < 2n) return n;
  let x = 1n << BigInt(Math.ceil(n.toString(2).length / 2));
  while (true) {
    const y = (x + n / x) / 2n;
    if (y >= x) return x;
    x = y;
  }
}
function hyp(n,k) {
  const x = n*n+(n+k)*(n+k), r = sqrt(x);
  return r*r===x ? r : -1n;
}
function roots(k,l) {
  const d=l-k, out=new Set();
  for (let j=1n; j<d; j++) {
    if (j%2n!==d%2n || 2n*j*j<=d*d) continue;
    const E=d*(k+l)-j*j, A=4n*d*d-8n*j*j;
    const B=4n*d*E-8n*j*j*k, C=E*E-4n*j*j*k*k;
    const D=B*B-4n*A*C, q=sqrt(D);
    if(q<0n || q*q!==D) continue;
    for (const u of [-B-q,-B+q]) {
      if(u%(2n*A)!==0n) continue;
      const n=u/(2n*A);
      if(n<=0n) continue;
      const x=hyp(n,k), y=hyp(n,l);
      if(x>0n && y>0n && y-x===j) out.add(n);
    }
  }
  return out;
}
function pellIndices(k, cap) {
  // For same-shift parity, x=2n+k and x^2-2y^2=-k^2.
  // x+y*sqrt(2) in [k,(3+2sqrt(2))*k) is equivalent to 0<=x<2sqrt(2)*k.
  const rows=new Set();
  for(let x=k%2n; x*x<8n*k*k; x+=2n) {
    const b=(x*x+k*k)/2n, y=sqrt(b);
    if(y*y!==b || y===0n) continue;
    let X=x, Y=y;
    while(X<=2n*cap+k) {
      if(X>k) rows.add((X-k)/2n);
      [X,Y]=[3n*X+4n*Y,2n*X+3n*Y];
    }
  }
  return rows;
}
function insist(b) { if(!b) throw new Error("audit failed"); }
function same(a,b) { return a.size===b.size && [...a].every(x=>b.has(x)); }
const cap=160n**3n, sets=[null];
// For k,l<=160, j-d/sqrt(2)>1/(4d) by rationalization, while
// the integral derivative bound gives j-d/sqrt(2)< (l^2-k^2)/(4sqrt(2)n).
for(let k=1n;k<=160n;k++)sets.push(pellIndices(k,cap));
let pairs=0, intersections=0;
for(let k=1n;k<=160n;k++) for(let l=k+1n;l<=160n;l++) {
  const actual=roots(k,l);
  const expected=new Set([...sets[Number(k)]].filter(x=>sets[Number(l)].has(x)));
  insist(same(actual,expected)); pairs++; intersections+=actual.size;
}
let X=1n,Y=0n, verified=0;
for(let m=1;m<=25;m++) {
  const old=X;
  [X,Y]=[5n*X+24n*Y,X+5n*Y];
  if(m<3)continue;
  const n=12n*Y, k=(old-7n)/2n, l=k+7n;
  insist(hyp(n,k)>0n && hyp(n,l)-hyp(n,k)===5n);
  verified++;
}
// Independent fundamental-unit search (continued fractions), use its square.
function fundamental(D) {
  const a0=sqrt(D);
  let m=0n,b=1n,a=a0,h0=0n,h1=1n,k0=1n,k1=0n;
  while(true) {
    [h0,h1]=[h1,a*h1+h0]; [k0,k1]=[k1,a*k1+k0];
    if(h1*h1-D*k1*k1===1n) return [h1,k1];
    m=b*a-m; b=(D-m*m)/b; a=(a0+m)/b;
  }
}
let constructions=0;
for(let d=7n;d<=160n;d++) {
  if(d===10n)continue;
  const x=sqrt(d-1n);
  const s=x*x!==d-1n ? 1n : d===17n ? 2n : 3n;
  const D=s*(d-s);
  let [A,B]=fundamental(D);
  [A,B]=[A*A+D*B*B,2n*A*B];
  let x0=1n,z0=0n;
  while(true) {
    [x0,z0]=[A*x0+D*B*z0,B*x0+A*z0];
    const n=D*z0,k=((d-2n*s)*x0-d)/2n-n;
    if(k<=0n)continue;
    const x1=hyp(n,k),x2=hyp(n,k+d);
    insist(x1>0n && x2-x1===d-2n*s); constructions++;
    break;
  }
}
console.log("PASS: "+pairs+" fixed pairs, "+intersections+" intersections, "
  +verified+" minimum-gap members, "+constructions+" distinct allowed-gap constructions.");
