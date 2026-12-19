const assert = require('node:assert/strict');
function counts(row) {
  const s = Array.from({length:row.length+1}, () => new Set());
  function visit(j, a) {
    if (j === row.length) {
      const ranks = new Map(a.slice().sort((x,y)=>x-y).map((x,i)=>[x,i+1]));
      s[a.length].add(a.map(x=>ranks.get(x)).join(','));
      return;
    }
    visit(j+1,a);
    visit(j+1,a.concat([row[j]]));
  }
  visit(0,[]);
  return s.map(x=>x.size);
}
const parent = [1,2,5,8,3,6,9,4,7];
const rotate = (a,j) => a.slice(j).concat(a.slice(0,j));
const good = parent.map((_,j)=>rotate(parent,j)).filter(row=>counts(row)[7]===36);
assert.deepEqual(good, [[2,5,8,3,6,9,4,7,1]]);
const candidates=[];
const gapTable=[];
for (let i=0;i<9;i++) {
  const circ=parent.slice(0,i).concat([10],parent.slice(i));
  const group=[];
  for (let j=0;j<10;j++) {
    const row=rotate(circ,j), ns=counts(row), score=ns.reduce((x,y)=>x+y);
    group.push({row,ns,score,good:ns[8]===45});
  }
  candidates.push(...group);
  gapTable.push([Math.max(...group.map(x=>x.score)),Math.max(0,...group.filter(x=>x.good).map(x=>x.score))]);
}
assert.deepEqual(gapTable,[[366,366],[400,378],[382,382],[386,0],[379,0],[375,0],[323,0],[315,0],[368,0]]);
candidates.sort((a,b)=>b.score-a.score);
assert.deepEqual(candidates[0],{row:[9,4,7,1,10,2,5,8,3,6],ns:[1,1,2,6,24,78,130,103,44,10,1],score:400,good:false});
assert.equal(candidates[1].score,398);
assert.equal(candidates.find(x=>x.good).score,382);
console.log('Verified 90 candidates; unique maximum 400, best 2-prolific 382.');
