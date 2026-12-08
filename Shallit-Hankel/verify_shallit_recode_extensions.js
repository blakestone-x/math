#!/usr/bin/env node
'use strict';

const alphabet=[-10,-7,-4,-3,3,4,7,10];
const bitPairs=[[-7,-4],[3,10],[10,7],[4,-3]];
const periodicPairs=[[7,4],[-3,-10],[-7,-10],[3,-4]];
const residual=`00011122 00011222 00012121 00102120 00102121 00102122 00112122 00121102 00122101 00122120 00122201 01010221 01010222 01020212 01100212 01102012 01102021 01102122 01112120 01112220 01120210 01121210 01121220 01122001 01122102 01122120 01122200 01122210 01122220 01200212 01200221 01201210 01202012 01210201 01210202 01212001 01212002 01212120 01220211 01221210`.split(" ");
const AP=[
  ["00011122",1,4,0],
  ["00011222",0,15,34],
  ["00012121",1,4,16],
  ["00102121",2,4,18],
  ["00112122",1,4,28],
  ["00121102",0,4,92],
  ["00122101",0,4,43],
  ["00122101",1,7,6],
  ["00122120",2,6,42],
  ["00122201",0,4,38],
  ["00122201",1,5,10],
  ["00122201",2,4,1],
  ["01010221",0,5,84],
  ["01010221",2,4,28],
  ["01010222",0,4,6],
  ["01020212",0,4,6],
  ["01100212",0,4,6],
  ["01100212",1,4,16],
  ["01100212",2,5,37],
  ["01102012",1,4,16],
  ["01102021",1,4,1],
  ["01102122",1,4,21],
  ["01112220",2,7,39],
  ["01120210",0,8,19],
  ["01120210",1,4,16],
  ["01120210",2,6,26],
  ["01121210",1,4,16],
  ["01121220",1,6,2],
  ["01121220",2,6,42],
  ["01122001",0,4,43],
  ["01122102",2,4,16],
  ["01122120",2,6,42],
  ["01122200",0,8,86],
  ["01122200",1,6,82],
  ["01122200",2,4,0],
  ["01122210",1,4,16],
  ["01122210",2,4,1],
  ["01122220",2,4,1],
  ["01200212",0,4,6],
  ["01200212",2,7,37],
  ["01200221",0,4,20],
  ["01201210",1,6,1],
  ["01202012",0,15,33],
  ["01210202",0,4,6],
  ["01210202",1,14,6],
  ["01210202",2,5,8],
  ["01212001",0,5,26],
  ["01212001",2,4,85],
  ["01212002",0,4,43],
  ["01212120",2,7,4],
  ["01220211",1,4,0],
  ["01221210",1,6,2],
];
function check(ok,msg) { if(!ok) throw Error(msg); }
function R(n) { while(n%2===0)n/=2;return Number(n%4===3); }
function c(n) { const j=Math.floor(n/2),e=j%2?-1:1;return n%2===0?e:e*(1-R(j+2)-R(j+3)); }
function d(n) { return 7*c(n)+3*c(n+1); }
function codeVal(word,x) { return Number(word[alphabet.indexOf(x)]); }
function delta(u) { return R(u+3)+R(u+4)-R(u)-R(u+1); }
function table(q) {
  const e=q%2,r=R(q+1);
  return [7-3*e,-3-7*e,-7+3*r,3+7*r,10-3*r,4-7*r,-7-3*e,3-7*e];
}
for(let q=0;q<512;q++) {
  const t=table(q);
  check(t.every((x,u)=>x===d(8*q+u)),"Bad raw block formula.");
}

const partitionCounts=[0,0,0,0,0,0,0,0,0], stencilCounts=[0,0,0,0,0,0,0,0,0], fours=[];
let periodic=0;
function visit(a,max) {
  if(a.length<8) {
    for(let i=0;i<=max+1;i++){a.push(i);visit(a,Math.max(i,max));a.pop();}
    return;
  }
  const n=max+1;partitionCounts[n]++;
  const L=Array.from({length:n},(_,t)=>bitPairs.map(([x,y])=>
    Number(a[alphabet.indexOf(x)]===t)-Number(a[alphabet.indexOf(y)]===t)));
  if(L.every(row=>row.every(x=>!x))){periodic++;return;}
  for(const sign of [-1,1]) for(const v of [0,1]) {
    if(!L.some(x=>x[v]))continue;
    if(!L.every(row=>row.every((c,i)=>c===row[v]*([1,sign,1][i-v]||0))))continue;
    check(sign===-1,"Unexpected symbolic positive stencil.");
    stencilCounts[n]++;
    if(n===4)fours.push([a.join(""),v]);
  }
}
visit([0],0);
check(partitionCounts.reduce((a,x)=>a+x,0)===4140&&periodic===15,"Bad partition inventory.");
check(stencilCounts.join()==="0,0,8,10,2,0,0,0,0","Bad symbolic stencil count.");
check(fours.map(z=>z[0]).sort().join()==="01123332,01232321","Wrong four-color words.");

const numeric=[];
for(const code of residual) {
  check(bitPairs.some(([x,y])=>codeVal(code,x)!==codeVal(code,y)),"Inactive Rook stencil.");
  check(periodicPairs.some(([x,y])=>codeVal(code,x)!==codeVal(code,y)),"Inactive parity phase.");
  const L=bitPairs.map(([x,y])=>[1,2].map(t=>Number(codeVal(code,x)===t)-Number(codeVal(code,y)===t)));
  for(const sign of [-1,1])for(const v of [0,1]) {
    const eqs=L.map(([a,b],i)=>[a-([1,sign,1][i-v]||0)*L[v][0], b-([1,sign,1][i-v]||0)*L[v][1]]);
    const nonzero=eqs.find(x=>x[0]||x[1]);
    check(nonzero,"Residue code unexpectedly symbolic.");
    const [Y,Z]=[nonzero[1],-nonzero[0]];
    if(!Y||!Z||Y===Z||!eqs.every(([a,b])=>a*Y+b*Z===0))continue;
    if(!L[v][0]*Y&&!L[v][1]*Z)continue;
    if(L[v][0]*Y+L[v][1]*Z===0)continue;
    const vals=[0,Y,Z], mid=vals.indexOf(vals.slice().sort((a,b)=>a-b)[1]);
    numeric.push([code,mid,sign,v]);
  }
}
check(JSON.stringify(numeric)==='[["01122120",2,-1,1],["01221210",1,-1,0]]',"Bad numerical stencil list.");

function qCoeff(H,sign) {
  const V=[];
  for(let j=0;j<=4*H;j++)V[j]=Number(j%(2*H)===0)-sign*(V[j-1]||0)-(V[j-2]||0);
  check(V[4*H-1]===0&&V[4*H]===0,"Bad cyclotomic division.");
  const Q=Array(8*H-1).fill(0);
  for(let j=0;j<=4*H-2;j++){Q[j]+=V[j];Q[j+4*H]-=V[j];}
  return Q;
}
const numericalExamples=[[[40,21,20,30,11,30,9,10],1,0],
  ...fours.map(([code,v])=>[[...code].map(x=>[3,17,41,59][Number(x)]),-1,v])];
let filterCells=0;
for(const [F,sign,vs] of numericalExamples) {
  const value=x=>F[alphabet.indexOf(x)], a=bitPairs.map(([x,y])=>value(x)-value(y))[vs];
  check(a!==0,"Trivial example.");
  for(let H=4;H<=64;H*=2) {
    const Q=qCoeff(H,sign).flatMap((x,j)=>x?[[j,x]]:[]);
    const N=48*H, w=Array.from({length:N+8*H},(_,i)=>value(d(i)));
    for(let n=0;n<N;n++){
      const h=n+4-vs, want=h%(2*H)?0:a*delta(h/(2*H));
      check(Q.reduce((p,[j,v])=>p+v*w[n+j],0)===want,"General filter test failed.");
      filterCells++;
    }
  }
}

// Fraction-free Bareiss elimination with exact arbitrary-size arithmetic.
function det(a){
 a=a.map(r=>r.slice()); let s=1n,old=1n;
 for(let j=0;j+1<a.length;j++){
  let k=j;while(k<a.length&&!a[k][j])k++;if(k===a.length)return 0n;
  if(k!==j){[a[k],a[j]]=[a[j],a[k]];s=-s;}
  const p=a[j][j];
  for(let i=j+1;i<a.length;i++)for(let l=j+1;l<a.length;l++)a[i][l]=(p*a[i][l]-a[i][j]*a[j][l])/old;
  for(let i=j+1;i<a.length;i++)a[i][j]=0n;
  old=p;
 }
 return a.length?s*a.at(-1).at(-1):1n;
}


function H(w,s,r) { return det(Array.from({length:r},(_,i)=>Array.from({length:r},(_,j)=>BigInt(w[s+i+j])))); }
const complete=new Map(), seenAP=new Set();
let maxOrder=0,maxShift=0;
for(const [word,mid,n,s] of AP) {
  const key=word+":"+mid;
  check(residual.includes(word)&&!seenAP.has(key),"Invalid or repeated AP witness.");
  seenAP.add(key);
  const val=[0,0,0];val[(mid+1)%3]=-1;val[(mid+2)%3]=1;
  const w=Array.from({length:s+2*n-1},(_,i)=>val[codeVal(word,d(i))]);
  const dd=w.slice(2).map((x,i)=>x-2*w[i+1]+w[i]);
  check(H(w,s,n)===0n&&H(dd,s,n-1)===0n&&H(w.map(x=>x+1),s,n)===0n,
    "Wrong affine arithmetic-progression witness.");
  complete.set(word,(complete.get(word)||0)+1);
  maxOrder=Math.max(maxOrder,n);maxShift=Math.max(maxShift,s);
}
const noProgression=[...complete].filter(([_,n])=>n===3).map(([word])=>word);
check(AP.length===52&&complete.size===36&&noProgression.length===5,"Incorrect AP inventory.");
console.log(JSON.stringify({periodic,stencilPartitions:20,fours,numeric,filterCells,arithmeticProgressionFamilies:AP.length,
  affectedCodes:complete.size,noProgression,maxOrder,maxShift}));
