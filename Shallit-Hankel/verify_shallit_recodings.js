#!/usr/bin/env node
'use strict';

// For each merge: identified letters, overlap period, zero-based shift, original factor.
const four = [[1,2,1,0,"122"],[1,3,2,20,"12321"],[1,4,1,10,"141"],[2,3,1,1,"223"],[2,4,4,40,"122314231"],[3,4,2,29,"42323"]];
// For each canonical color word: Hankel order and zero-based shift.
const symbolic = new Map([
  ["00011112", [4, 44]],
  ["00011212", [4, 44]],
  ["00111220", [6, 85]],
  ["00121220", [8, 42]],
  ["00122121", [4, 15]],
  ["00122221", [4, 15]],
  ["01012122", [4, 0]],
  ["01020221", [4, 44]],
  ["01021212", [4, 1]],
  ["01101012", [4, 5]],
  ["01101212", [4, 2]],
  ["01101220", [8, 63]],
  ["01110222", [4, 16]],
  ["01112022", [4, 16]],
  ["01120201", [6, 26]],
  ["01120202", [6, 83]],
  ["01120221", [4, 15]],
  ["01121002", [4, 5]],
  ["01121202", [4, 1]],
  ["01122021", [4, 15]],
  ["01201012", [4, 5]],
  ["01201212", [4, 2]],
  ["01202110", [6, 24]],
  ["01212102", [4, 1]],
]);
function check(ok,msg) { if(!ok) throw Error(msg); }
function overlap(w,s,p) {
  for(let j=0;j<=p;j++) if(w[s+j]!==w[s+p+j]) return false;
  return true;
}
function grow(w,sub,k) {
  for(let j=0;j<k;j++) w=[...w].map(x=>sub[Number(x)-1]).join("");
  return [...w].map(Number);
}
const w4=grow("1",["12","23","14","32"],6),seen=new Set();
for(const [a,b,p,s,f] of four) {
  seen.add(`${a},${b}`);
  check(w4.slice(s,s+2*p+1).join("")===f,"Bad original factor generating this overlap.");
  check(overlap(w4.map(x=>x===b?a:x),s,p),"Bad four-letter merge witness.");
}
check(seen.size===6,"All unordered pairs of four letters must be covered.");

function paperfold(n) {
  if (n % 2 === 0) return 1 - 2 * ((n / 2) % 2);
  return paperfold((n - 1) / 2);
}
function c(n) {
  const j = Math.floor(n / 2);
  const sign = 1 - 2 * (j % 2);
  return n % 2 === 0 ? sign : sign * (paperfold(j + 1) + paperfold(j + 2)) / 2;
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


const alphabet=[-10,-7,-4,-3,3,4,7,10];
const w8=Array.from({length:128},(_,i)=>alphabet.indexOf(7*c(i)+3*c(i+1)));
check(w8.every(x=>x>=0),"Unexpected letter.");
const counts=[0,0,0,0],remaining=[],colors=[0];
let total=0,overlapping=0,symbolicZeros=0;
function visit(maxColor) {
  if(colors.length<8) {
    for(let x=0;x<=Math.min(2,maxColor+1);x++) {
      colors.push(x);visit(Math.max(x,maxColor));colors.pop();
    }
    return;
  }
  total++;
  counts[maxColor+1]++;
  const w=w8.map(x=>colors[x]);
  for(let p=1;p<=16;p++) for(let s=0;s+2*p<w.length;s++) {
    if(overlap(w,s,p)) { overlapping++;return; }
  }
  const key=colors.join(""),where=symbolic.get(key);
  if(!where) { remaining.push(key);return; }
  symbolic.delete(key);
  const [n,s]=where;
  for(let y=0;y<=n;y++) for(let z=0;z<=n;z++) {
    const abc=[1n,BigInt(y),BigInt(z)];
    const matrix=Array.from({length:n},(_,i)=>
      Array.from({length:n},(_,j)=>abc[w[s+i+j]]));
    check(det(matrix)===0n,"Bad symbolic witness for "+key);
  }
  symbolicZeros++;
}
visit(0);
check(symbolic.size===0,"Unused symbolic witness.");
check(counts.join()==="0,1,127,966","Wrong Stirling counts.");
check(total===1094&&overlapping===1028&&symbolicZeros===24&&remaining.length===42,
  "Unexpected outcome summary.");
console.log("Four-letter candidate: all 6 merges ruled out.");
console.log("Eight-letter construction: 1028 overlap obstructions, 24 additional symbolic zeros, 42 not settled.");
console.log("Canonical residual color codes: "+remaining.join(" "));
