'use strict';
// Replay: node verify_rare_distance_inert_hierarchy.js
const assert = require('node:assert/strict');
function partitions(total, maxPart, p = [], out = []) {
  if (total === 0) { out.push(p.slice()); return out; }
  for (let a = Math.min(total, maxPart); a >= 1; --a) {
    p.push(a); partitions(total - a, a, p, out); p.pop();
  }
  return out;
}
const sum = a => a.reduce((x, y) => x + y, 0);
const choose2 = x => x * (x - 1) / 2;

// For preceding deep level mono-diameter, every penultimate child has <=2
// vertices, each parent has <=4 children. Parent f[s] counts maximum edges.
const f = Array(9).fill(-1);
for (let s = 1; s <= 8; ++s) {
  for (const p of partitions(s, 2)) if (p.length <= 4)
    f[s] = Math.max(f[s], choose2(s) - sum(p.map(choose2)));
}
assert.deepEqual(f.slice(1), [0,1,3,6,9,13,18,24]);
assert.equal(Math.max(...partitions(17, 6).map(p => sum(p.map(s => f[s])))), 35);
assert.equal(Math.max(...partitions(17, 8).map(p => sum(p.map(s => f[s])))), 48);

// In Q(sqrt(-3)), normalize a short edge to Cartesian (0,0),(1,0).
// In scaled norm coordinates (2x,2y/sqrt(3)), allowed squared radii are 4,12.
const pool = [[0,0],[2,0],[1,1],[1,-1],[-1,1],[-1,-1],[3,1],[3,-1]];
const Q = (a,b) => (a[0]-b[0])**2+3*(a[1]-b[1])**2;
const short = 4, long = 12;
const blocks = [];
for (let i=2;i<pool.length;++i) for (let j=i+1;j<pool.length;++j) {
  if (![short,long].includes(Q(pool[i],pool[j]))) continue;
  const P = [pool[0],pool[1],pool[i],pool[j]];
  const W = Array.from({length:4}, () => 0);
  for (let a=0;a<4;++a) for (let b=0;b<a;++b)
    if (Q(P[a],P[b])===long) { ++W[a]; ++W[b]; }
  W.sort((a,b)=>a-b);
  assert([[0,0,1,1],[0,2,2,2]].some(w => String(w)===String(W)));
  blocks.push(String(W));
}
assert.deepEqual([blocks.filter(w=>w==='0,0,1,1').length,blocks.filter(w=>w==='0,2,2,2').length],[5,2]);

// Every hierarchy step partitions labeled current nodes into nonempty parents
// of at most four children. Singleton parents are allowed, but a step with
// only singletons has zero pairs and represents no occupied distance level.
function eachGrouping(n, callback, g = [], i = 0) {
  if (i===n) { if (g.length<n) callback(g); return; }
  for (const p of g.slice()) if(p.length<4) {
    p.push(i); eachGrouping(n,callback,g,i+1); p.pop();
  }
  g.push([i]); eachGrouping(n,callback,g,i+1); g.pop();
}
const starts = partitions(17,4).filter(p => sum(p.map(choose2)) >= 22);
assert.deepEqual(starts,[[4,4,4,4,1],[4,4,4,3,2]]);
for (const start of starts) {
  const count = Object.create(null);
  let total=0;
  function walk(p, steps, colors) {
    if(p.length===1) {
      if(colors<6) return;
      ++total;
      const first=steps[0], k=Math.floor(first.E/18);
      const crossesRhombus = first.parents.some(g => g.includes(4) &&
          g.filter(s=>s>=2).length>=2);
      let mode;
      if (k<=2 && crossesRhombus) mode='first level <=2 colors';
      else if (String(steps.map(s=>s.E))==='54,60') {
        assert.equal(k,3);
        assert(first.parents.some(g=>g.filter(s=>s===4).length>=2));
        mode='three colors between two rhombi';
      } else if (String(steps.map(s=>s.E))==='72,42') {
        assert.equal(String(steps[1].parents[0].slice().sort((a,b)=>a-b)), '3,14');
        mode='two colors between 14 and 3';
      } else throw Error(JSON.stringify({start,steps,colors}));
      count[mode]=(count[mode]||0)+1;
      return;
    }
    eachGrouping(p.length, group => {
      const parents=group.map(g=>g.map(i=>p[i]));
      const next=parents.map(sum);
      const E=sum(next.map(choose2))-sum(p.map(choose2));
      if(E>=18) walk(next, [...steps,{E,parents}], colors+Math.floor(E/18));
    });
  }
  walk(start,[],0);
  const counts = ['first level <=2 colors','three colors between two rhombi','two colors between 14 and 3'].map(k=>count[k]||0);
  assert.deepEqual([total,...counts], start[3]===4 ? [30,30,0,0] : [26,24,1,1]);
  console.log({start,total,count});
}
console.log('PASS: quaternary inert hierarchy');
