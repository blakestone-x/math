'use strict';
const assert=require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a;}
function R(a,b=1){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g];}
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const sum=(x,...ys)=>ys.reduce(add,x);
const pow=(x,n)=>R(x[0]**BigInt(n),x[1]**BigInt(n));
const poch=(x,n)=>Array.from({length:n},(_,i)=>add(x,R(i))).reduce(mul,R(1));
const fac=n=>Array.from({length:n},(_,i)=>R(i+1)).reduce(mul,R(1));
const ints=n=>Array.from({length:n},(_,i)=>i);
const all=(g,a,b,n)=>{
  const d=add(R(g),a),r=div(add(b,R(1)),d),r0=div(add(a,R(1)),d);
  let c=R(1),z=a;
  for(let i=0;i<n;i++){
    for(let j=1;j<=g;j++)c=div(c,add(z,R(j)));
    z=add(z,d);
  }
  c=div(mul(c,add(b,R(1))),sum(z,b,R(1),mul(a,R(-1))));
  c=mul(c,mul(fac(g*n+1),pow(div(d,R(g)),g*n)));
  let bot=poch(add(R(1),r0),n);
  for(let j=2;j<=g;j++)bot=mul(bot,poch(div(add(a,R(j)),d),n));
  const top=ints(g).map(i=>poch(R(i+2,g),n)).reduce(mul,R(1));
  const tilt=mul(div(r,r0),div(add(R(n),r0),add(R(n),r)));
  assert.deepEqual(c,mul(div(top,bot),tilt));
  return c;
};
let allCases=0,fixedCases=0,finiteFailures=[];
for(let g=2;g<=11;g++)for(const a of [R(-1,2),R(0),R(1,10),R(1),R(5,2),R(9)])for(let n=0;n<=12;n++){
  let z=R(g-1),f=div(R(1),fac(g-1)),d=add(R(g),a);
  for(let i=0;i<n;i++){for(let j=1;j<=g;j++)f=div(f,sum(z,a,R(j)));z=add(z,d);}
  f=mul(f,mul(fac(g*n+g-1),pow(div(d,R(g)),g*n)));
  const ratio=ints(g).map(i=>div(poch(add(R(1),R(i,g)),n),poch(add(R(1),div(R(i),d)),n))).reduce(mul,R(1));
  assert.deepEqual(f,ratio);fixedCases++;
  for(const b of [R(-7,8),R(0),R(1,3),R(1),R(11,3),R(13)]){all(g,a,b,n);allCases++;}
}
for(const [g,a,b] of [[2,R(1),R(11,10)],[3,R(1),R(5)],[4,R(1),R(3,2)],[4,R(1,2),R(10)],[5,R(1),R(8)],[4,R(2),R(4)],[3,R(3),R(6)]]) {
 let row=ints(82).map(n=>all(g,a,b,n)),k=0;
 while(k<81&&row[0][0]>=0){row=row.slice(1).map((x,j)=>add(row[j],mul(x,R(-1))));k++;}
 assert(row[0][0]<0);
 finiteFailures.push([g,a.join('/'),b.join('/'),k]);
}
console.log({allCases,fixedCases,finiteFailures});

let crossing=0;
for(let g=3;g<=19;g++)for(let excess=0;excess<=4;excess++)for(let j=0;j<=4;j++)for(let n=0;n<=12;n++){
  const a=add(R(g,g-2),R(excess,2)), b=add(a,R(j,4)),d=add(R(g),a),A=R(2,g),D=div(add(a,R(2)),d);
  const r0=div(add(a,R(1)),d),r=div(add(b,R(1)),d);
  const f=div(poch(A,n),poch(D,n));
  const first=mul(div(A,r),mul(div(poch(add(A,R(1)),n),poch(add(r,R(1)),n)),div(poch(r,n),poch(D,n))));
  const second=mul(f,div(add(r0,mul(A,R(-1))),add(R(n),r)));
  assert.deepEqual(add(first,second),mul(f,div(add(R(n),r0),add(R(n),r))));
  assert(first[0]>=0n&&second[0]>=0n);crossing++;
}
console.log({crossing});
let highShapes=0,highDifferences=0;
for(let g=5;g<=10;g++)for(const offset of [0,3,19]){
  const a=R((g===5?25:g*(g-2))+offset),d=add(R(g),a),r0=div(add(a,R(1)),d);
  let S=R(0);
  for(let j=2;j<g;j++){
    assert(add(r0,R(-j,g))[0]>=0n);
    const shift=div(mul(a,R(g-j,g)),d);
    assert(shift[0]>0n&&add(R(1),mul(shift,R(-1)))[0]>0n);
    S=add(S,shift);
  }
  assert(add(S,R(-1))[0]>=0n);highShapes++;
  for(const b of [R(-3,4),add(a,R(1,3)),mul(R(3),a),R(1000)]){
    let row=ints(15).map(n=>all(g,a,b,n));
    while(row.length){for(const x of row){assert(x[0]>=0n);highDifferences++;}
      row=row.slice(1).map((x,j)=>add(row[j],mul(x,R(-1))));
    }
  }
}
console.log({highShapes,highDifferences});