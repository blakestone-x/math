// Standalone Node diagnostic for the five-port planar (2,2)-bipartition gadget.
// Vertices 0..4: a,d,b,e,c; 5: x; 6..10: occurrence endpoints.
// Each occurrence already has one crossing edge into its variable disk.
// Replace every forced equality wire by its length-two version: any even length
// forces identical endpoint relation and opposite immediate neighbors.
const assert=require('node:assert/strict');
const E=[[5,0],[5,2],[5,4],[0,1],[2,3]];
let n=11;
for(let i=0;i<5;i++)for(let j=0;j<[1,2,1,2,2][i];j++){E.push([i,n],[n,6+i]);n++}
const deg=Array(n).fill(0);for(const [u,v] of E){deg[u]++;deg[v]++}
for(let i=6;i<11;i++)deg[i]++;
assert(deg.every(d=>d>=2&&d<=3));
const free=Array.from({length:n},(_,i)=>i).filter(i=>i<6||i>=11);
const R=[];
for(let z=0;z<32;z++){
 let completions=0;
 for(let mask=0;mask<2**free.length;mask++){
  const x=Array(n).fill(0);free.forEach((i,j)=>x[i]=mask>>j&1);
  for(let i=0;i<5;i++)x[6+i]=z>>i&1;
  const cross=Array(n).fill(0);for(let i=6;i<11;i++)cross[i]=1;
  for(const [u,v] of E)if(x[u]!==x[v]){cross[u]++;cross[v]++}
  if(cross.every(v=>v>=2))completions++;
 }
 const [a,d,b,e,c]=Array.from({length:5},(_,i)=>z>>i&1);
 const x=+(a+b+c<2);
 const expected=+( (x!==a||d!==a)&&(x!==b||e!==b) );
 assert.equal(completions,expected);if(completions)R.push(z);
}
assert.deepEqual(R,[0,1,2,4,5,6,7,8,9,10,13,15,16,18,21,22,23,24,25,26,27,29,30,31]);
const S=new Set(R), D=new Set(R.map(z=>z^((z>>1)|((z&1)<<4))));
assert(R.every(z=>S.has(z^31)));
assert.deepEqual([...D].sort((a,b)=>a-b),[0,3,5,6,12,15,17,20,23,24,27,29]);
assert([0,7,27,1,2].every(z=>S.has(z))&&!S.has(3));
assert.equal((0&7)|(0&27)|(7&27),3);assert.equal(0^1^2,3);
assert(D.has(24)&&D.has(6));
for(const j of [2,3,4])assert(!D.has(24^(1<<1)^(1<<j)));
console.log('PASS 32 masks, '+(32*2**free.length)+' explicit local assignments, '+R.length+' unique feasible masks; Schaefer and cyclic exchange failure verified.');
