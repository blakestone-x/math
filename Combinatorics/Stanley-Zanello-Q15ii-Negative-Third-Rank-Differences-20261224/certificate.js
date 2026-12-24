// Node.js standalone exact integer checker; no packages required.
// Construct through rank 19, verify local axioms and third differences.
function assert(b, message) { if (!b) throw new Error(message); }
const levels = [[[]]]; // levels[n][x] is array of lower-cover IDs in n-1
const singleton = [[]], reflection = [[]];
const sizes = [1];
function uppers(level, previousSize) {
  const up = Array.from({length:previousSize},()=>[]);
  for (let x=0;x<level.length;x++) for(const y of level[x]) up[y].push(x);
  return up;
}
function pairCounts(blocks) {
  const counts = new Map();
  for(const block of blocks) {
    for(let i=0;i<block.length;i++) for(let j=i+1;j<block.length;j++) {
      const a=Math.min(block[i],block[j]), b=Math.max(block[i],block[j]);
      assert(a!==b,"duplicate vertex in cover block");
      const key=a+":"+b;
      counts.set(key, (counts.get(key)||0)+1);
    }
  }
  return counts;
}
for(let n=1;n<=19;n++) {
  const prev=levels[n-1], pp=n===1?[]:levels[n-2];
  const up=uppers(prev,pp.length);
  const selected=new Map(), omit=new Set();
  const modified=n>=7 && n%6===1;
  if(modified) {
    for(let w=0;w<levels[n-5].length;w++) {
      const x=singleton[n-4][w];
      assert(x!==undefined,"missing singleton");
      const z=reflection[n-2][x];
      assert(z!==undefined && levels[n-2][z].length===2,"bad crown center");
      const A=up[z];
      assert(A.length===3 && !selected.has(z),"bad crown size");
      for(const v of A) { assert(!omit.has(v),"intersecting crowns"); omit.add(v); }
      selected.set(z,A);
    }
  }
  const next=[], sn=[], rn=[];
  for(let x=0;x<prev.length;x++) if(!omit.has(x)) {
    sn[x]=next.length; next.push([x]);
  }
  for(let y=0;y<pp.length;y++) {
    if(selected.has(y)) {
      const [a,b,c]=selected.get(y);
      next.push([a,b],[a,c],[b,c]);
    } else {
      rn[y]=next.length;
      assert(up[y].length>0,"empty reflection");
      next.push(up[y]);
    }
  }
  const nextup=uppers(next,prev.length);
  for(let x=0;x<prev.length;x++) {
    assert(nextup[x].length===prev[x].length+1,"degree mismatch at rank "+(n-1));
  }
  const lowerCounts=pairCounts(up), upperCounts=pairCounts(next);
  assert(lowerCounts.size===upperCounts.size,"common-cover distinct pair mismatch");
  for(const [key,c] of lowerCounts) assert(upperCounts.get(key)===c,"pair mismatch");
  assert(next.length===prev.length+pp.length-selected.size,"rank recurrence mismatch");
  levels.push(next); singleton.push(sn); reflection.push(rn); sizes.push(next.length);
  if(modified) {
    const d=sizes[n]-3*sizes[n-1]+3*sizes[n-2]-sizes[n-3];
    assert(d===-sizes[n-7]&&d<0,"third difference mismatch");
    console.log("modified rank",n,"size",sizes[n],"disjoint crowns",selected.size,"third difference",d);
  }
}
console.log("rank sizes",sizes.join(","));
console.log("PASS: exact local axioms verified through rank 18, all modified-rank formulas through 19");
