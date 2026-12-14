"use strict";
const assert = require("node:assert/strict");
const n = 9;   // U, seven selected slots, V
function *words(k) {
  if (k === 0) yield [];
  for (const a of [1, 2]) if (k >= a) {
    for (const t of words(k - a)) yield [a, ...t];
  }
}

function *marked() {
  for (const word of words(7)) for (let j = 0; j < word.length; j++) {
    if (word[j] !== 1) continue;
    const v = word.slice();
    v[j] = -1; // one distinguished singleton
    yield v;
  }
}

function visit(word, keep) {
  // All stored site indices use left reading: outer then inner.
  // Only identifying the right site of a slot interval uses image R.
  const block = [], role = [], R = [], pivots = [];
  const sizes = [1, ...word, 1];
  for (let b = 0; b < sizes.length; b++) {
    const start = block.length;
    block.push(b);
    role.push(b === 0 || b === sizes.length - 1 ? "end" : sizes[b] < 0 ? "extra" : "active");
    R.push(start + Math.abs(sizes[b]) - 1);
    if (sizes[b] === 2) {
      block.push(b);
      role.push("inner");
      R.push(start);
      pivots.push(start);
    }
  }
  assert.equal(block.length, n);
  const active = i => role[i] === "active";
  const at = (i, j) => n * i + j;
  const M = new Uint8Array(n*n); // actual symmetric distance ranks
  const slack = new Uint8Array(n*n); // indexed by slot intervals
  const step = new Int16Array(n*n).fill(-1);
  const cells = [];
  M[at(0,8)] = M[at(8,0)] = 9;
  for (const z of pivots) M[at(z,z+1)] = M[at(z+1,z)] = 1;
  for (let d = 1; d <= 7; d++) for (let i = 0; i + d < n; i++) {
    const j = i + d;
    if (block[i] === block[j]) continue;
    const p = i, q = R[j];
    assert.equal(M[at(p,q)], 0);
    assert.equal(step[at(p,q)], -1);
    step[at(p,q)] = step[at(q,p)] = cells.length;
    let lo = 0;
    if (d === 1 && active(p) !== active(q)) lo = 1;  // forbidden mixed minimum
    const endpoint = i === 0 ? q : p;
    const hi = Math.min(2, (d === 7 && active(endpoint) ? 9 : 8) - d);
    cells.push({i, j, p, q, d, lo, hi});
  }
  assert.equal(cells.length + 1 + pivots.length, n*(n-1)/2);

  function orientation(a, b, c) {
    if (a > b) return -orientation(b, a, c);
    if (b > c) return -orientation(a, c, b);
    if (block[a] === block[b]) return 1;
    if (block[b] === block[c]) return -1;
    if (!active(b) && active(a) && active(c)) return 0;
    return -1;
  }

  // Queue each geometric comparison at the first level where all six
  // ranks are known. A fixed baseline and two other points determine
  // the sixth distance from the first five and the relative side sign.
  const checks = cells.map(() => []);
  for (let a = 0; a < n; a++) for (let b = a+1; b < n; b++)
    for (let c = 0; c < n; c++) for (let d = c+1; d < n; d++) {
      if (a === c || a === d || b === c || b === d) continue;
      const sign = orientation(a,b,c) * orientation(a,b,d);
      if (!sign) continue;
      const pair = [at(a,b), at(a,c), at(b,c), at(a,d), at(b,d), at(c,d)];
      const last = Math.max(...pair.map(k => step[k]));
      assert(last >= 0);
      checks[last].push([...pair, sign > 0 ? 100000 : 0]);
    }
  const seen = new Uint8Array(200000), trail = [];
  function agrees(t) {
    for (const z of checks[t]) {
      const h = M[z[0]], u = M[z[1]], v = M[z[2]], x = M[z[3]], y = M[z[4]], w = M[z[5]];
      const key = z[6] + 10000*h + Math.min(
        1000*u+100*v+10*x+y, 1000*v+100*u+10*y+x,
        1000*x+100*y+10*u+v, 1000*y+100*x+10*v+u);
      if (!seen[key]) {
        seen[key] = w;
        trail.push(key);
      } else if (seen[key] !== w) return false;
    }
    return true;
  }

  let calls = 0, complete = 0, kept = 0;
  function finish() {
    complete++;
    // An inner at m from one cut end is strictly below rank 8 from the other.
    for (const z of pivots) {
      const a = M[at(0,z+1)], b = M[at(z+1,8)];
      if ((a === 1 && b >= 8) || (b === 1 && a >= 8)) return;
    }
    for (let i = 1; i <= 7; i++) if (active(i))
      for (let j = i+1; j <= 7; j++) if (active(j) && M[at(i,j)] === 1) {
        if (pivots.includes(i) || pivots.includes(j)) return;
        for (let k = j+1; k <= 7; k++) {
          if (active(k) && M[at(j,k)] === 1 && M[at(i,k)] === 2) return;
        }
      }
    kept++;
    keep(Array.from({length:n}, (_,i) => Array.from(M.slice(i*n,(i+1)*n))), pivots.length);
  }
  function search(t) {
    if (t === cells.length) return finish();
    calls++;
    const {i,j,p,q,d,lo,hi} = cells[t];
    const start = Math.max(lo, slack[at(i+1,j)], slack[at(i,j-1)]);
    for (let e = start; e <= hi; e++) {
      slack[at(i,j)] = e;
      M[at(p,q)] = M[at(q,p)] = d+e;
      const old = trail.length;
      if (agrees(t)) search(t+1);
      while (trail.length > old) seen[trail.pop()] = 0;
    }
  }
  search(0);
  return [calls, complete, kept];
}


// These are analytic classes, not inferred real examples.
function arcClass(g) {
  const r = Array.from({length:8}, (_,i) => g[i][i+1]);
  let q;
  if (r.every(k => k === r[0])) q = Array(8).fill(1);
  else if (r.every(k => k === 2 || k === 3)) q = r.map(k => k-1);
  else return "";
  const M = q.reduce((a,b) => a+b, 0);
  if (M > 10 || (M === 10 && (q[0] !== 2 || q[7] !== 2))) return "";
  const v = [0];
  for (const k of q) v.push(v.at(-1)+k);
  const F = [];
  for (let a = 0; a < 9; a++) for (let b = a+1; b < 9; b++) {
    const d = v[b]-v[a];
    if (F[d] && F[d] !== g[a][b]) return "";
    F[d] = g[a][b];
  }
  if (F[M] !== 9 || (M > 8 && F[8] !== 9)) return "";
  for (let j = 1; j <= 8; j++) {
    if (!F[j]) return "";
    if (j > 1 && (j === 8 && M === 8 ? F[j-1] > F[j] : F[j-1] >= F[j])) return "";
  }
  return M === 8 ? "uniform" : M === 9 ? "oneGap" : "endGaps";
}

function contradiction(G, last){

 const n=G.length;
 // z_last has code zero; all other variables have permuted powers of four.
 // All terms have degree three, so all monomials remain distinct.
 const power=[null,0,...Array.from({length:8},(_,i)=>4**i)];
 [power[1],power[last]]=[power[last],power[1]];
 const mons=[];
 for(let a=1;a<=9;a++) for(let b=a;b<=9;b++) for(let c=b;c<=9;c++){
   mons.push([power[a]+power[b]+power[c],(a!==last)+(b!==last)+(c!==last)]);
 }
 mons.sort((a,b)=>b[1]-a[1]||b[0]-a[0]);
 const index=new Map(mons.map(([code],i)=>[code,i]));
 const d=index.size;
 assert.equal(d,165);
 const basis=Array(d);
 function gcd(a,b){
  if(a<0n)a=-a;
  if(b<0n)b=-b;
  while(b){let r=a%b;a=b;b=r;}
  return a;
 }
 function primitive(q,t) {
  let g=0n;
  for(let u=t;u<d;u++)if(q[u]){
   g=gcd(g,q[u]);if(g===1n)return;
  }
  if(g>1n)for(let u=t;u<d;u++)if(q[u])q[u]/=g;
 }
 function add(q){
  let elim=0;
  for(let t=0;t<d;t++)if(q[t]){
   if(!basis[t]){
    primitive(q,t);
    basis[t]=q;
    for(let j=t+1;j<d;j++)if(q[j])return false;
    return true;
   }
   const r=basis[t],k=gcd(r[t],q[t]),a=r[t]/k,b=q[t]/k;
   for(let j=t+1;j<d;j++)if(q[j]||r[j])q[j]=q[j]*a-r[j]*b;
   q[t]=0n;
   if(++elim%4===0)primitive(q,t+1);
  }
  return false;
 }
 const A=G.map((row,i)=>row.map((e,j)=>[[power[G[0][i]],1],[power[G[0][j]],1],[power[e],-1]].filter(z=>z[0]!==null)));
 const T=[];
 for(let i=1;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)T.push([i,j,k]);
 let count=0;
 // Every determinant term contributes at most one unit per expanded product.
 // There are at most 6*27 such products before BigInt conversion.
 for(let a=0;a<T.length;a++)for(let b=0;b<=a;b++){
  const [i,j,k]=T[a],[u,v,w]=T[b],P=Array(d).fill(0);
  function term(sign,x,y,z){
    for(let q of A[i][x])for(let r of A[j][y])for(let s of A[k][z]){
      P[index.get(q[0]+r[0]+s[0])]+=sign*q[1]*r[1]*s[1];
    }
  }
  term(1,u,v,w);term(1,v,w,u);term(1,w,u,v);
  term(-1,u,w,v);term(-1,w,v,u);term(-1,v,u,w);
  count++;
  if(add(P.map(BigInt)))return count;
 }
 return 0;
}

function main() {
  const totals = Array.from({length:4}, () => [0,0,0,0,0]);
  const tested = new Map();
  const classes = {uniform:0, oneGap:0, endGaps:0};
  let largest = 0, single = 0, alternate = 0;
  for (const word of marked()) {
    const t = word.filter(j => j === 2).length;
    totals[t][0]++;
    const result = visit(word, (g,k) => {
      assert.equal(t,k);
      const key = g.flat().join("");
      const type = k === 0 ? arcClass(g) : "";
      if (type) {
        assert(!tested.has(key) || tested.get(key) === type);
        if (!tested.has(key)) classes[type]++;
        tested.set(key,type);
        return;
      }
      if (!tested.has(key)) {
        let steps = contradiction(g,1);
        if (!steps) {
          steps = contradiction(g,4);
          alternate++;
        } else single++;
        assert(steps > 0);
        largest = Math.max(largest, steps);
        tested.set(key, "Gram");
      }
      assert.equal(tested.get(key),"Gram");
      totals[t][4]++;
    });
    for (let j = 0; j < 3; j++) totals[t][j+1] += result[j];
  }
  console.log("paired blocks: words, partial calls, congruent, filtered, Gram exclusions");
  totals.forEach((x,i) => console.log(i+":", ...x));
  console.log("distinct matrices", tested.size, "Gram first/second", single, alternate, "max steps", largest);
  console.log("distinct analytic", JSON.stringify(classes));
  assert(2*22**2*256 < 31*105**2);
  assert(3*22**2*256 < 31*(119**2 - 2*22**2));
  console.log("arc inequalities: exact");
}
main();
