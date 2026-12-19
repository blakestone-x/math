"use strict";
const assert = require("node:assert/strict");
const mod = n => ((n % 5) + 5) % 5;
const sign = Math.sign;
const key = a => a.join("");
function permutations(A) {
  if (!A.length) return [[]];
  return A.flatMap((x,i) => permutations(A.filter((_,j) => i !== j)).map(y => [x,...y]));
}
const cases = [
  {p:1, vertices:80, edges:120, shift:4,
   cycle:["12304","03214","04123","14032","23041","32140","41230","40321","30412","21403"]},
  {p:2, vertices:30, edges:30, shift:2,
   cycle:["10243","01342","02431","13420","24310","34201","43102","42013","31024","20134"]}
];
for (const c of cases) {
  const {p,cycle} = c;
  const spatial = p === 1 ? [0,1,2,3,4] : [0,3,1,4,2];
  const V = permutations([0,1,2,3,4]).filter(a => {
    const d = spatial.map(i => sign(a[i] - a[mod(i-1)]));
    return d.filter((v,j) => v !== d[mod(j+1)]).length === 4;
  });
  const G = new Map(V.map(a => [key(a), []]));
  function add(a, idx, mode) {
    const b = a.slice();
    for (const [i,j] of idx) [b[i],b[j]] = [b[j],b[i]];
    if (G.has(key(b))) G.get(key(a)).push({to:key(b), mode});
  }
  for (const a of V) {
    for(let i=0;i<5;i++){
      const j=mod(i+2), m=mod(i+1);
      if (Math.abs(a[i]-a[j]) === 1 && sign(a[j]-a[i]) === sign(a[m]-a[i]))
        add(a, [[i,j]], "single");
      const [it,sl,rl,rr,sr] = [0,1,2,3,4].map(k=>mod(i+k));
      if (Math.abs(a[rl]-a[rr]) !== 1 || Math.abs(a[sl]-a[sr]) !== 1) continue;
      const r=a[rl]+a[rr], s=a[sl]+a[sr], t=2*a[it], eps=p===1?-1:1;
      const ds=sign(s-t), dr=eps*ds;
      if (sign(r-s) === -eps*sign(t-s) && sign(a[sr]-a[sl]) === ds && sign(a[rr]-a[rl]) === dr)
        add(a, [[rl,rr],[sl,sr]], "double");
    }
  }
  assert.equal(G.size,c.vertices);
  assert.equal([...G.values()].reduce((a,b)=>a+b.length,0),c.edges);
  function reaches(a) {
    const queue=[a], reached=new Set(queue);
    for (const b of queue) for (const {to} of G.get(b)) {
      if (!reached.has(to)) {reached.add(to);queue.push(to);}
    }
    return reached;
  }
  const expected = new Map(cycle.map((v,i)=>[v,cycle[(i+1)%10]]));
  for (const [v,E] of G) {
    const live=E.filter(({to})=>reaches(to).has(v));
    if (!expected.has(v)) assert.deepEqual(live,[]);
    else assert.deepEqual(live,[{to:expected.get(v),mode:"double"}]);
  }
  for (let i=0;i<10;i++) assert.equal(cycle[(i+c.shift)%10],cycle[i].slice(1)+cycle[i][0]);
  const single = cycle.map((a,i) => {
    const b=cycle[(i+1)%10], fixed=[0,1,2,3,4].filter(j=>a[j]===b[j]);
    assert.equal(fixed.length,1);
    return fixed[0];
  });
  for (let i=0;i<10;i++) assert.equal(single[(i+1)%10],mod(single[i]+p));
  console.log({winding:p,vertices:c.vertices,edges:c.edges,closed_walk_cycle:cycle,label_shift:c.shift,singleton_indices:single});
}