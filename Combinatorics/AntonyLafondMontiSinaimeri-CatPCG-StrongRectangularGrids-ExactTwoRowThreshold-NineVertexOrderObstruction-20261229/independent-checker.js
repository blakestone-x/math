const assert = require('node:assert/strict');
const adj=Array.from({length:9},(_,u)=>Array.from({length:9},(_,v)=>
 u!==v && Math.abs(Math.floor(u/3)-Math.floor(v/3))<=1 &&
 Math.abs(u%3-v%3)<=1));
const bad=[];
for(let v=0;v<9;v++) for(let i=0;i<9;i++) for(let j=0;j<9;j++) for(let k=0;k<9;k++)
 if(i<k && j!==v && j!==i && j!==k && adj[v][i] && !adj[v][j] && adj[v][k])
  bad.push([v,i,j,k]);
const counts=Array(10).fill(0), ends=[];
function go(a,mask){
 const pos=Array(9).fill(-1);
 a.forEach((v,i)=>pos[v]=i);
 for(const [v,i,j,k] of bad){
  const x=pos[v], y=pos[i], z=pos[j], w=pos[k];
  if(Math.min(x,y,z,w)<0) continue;
  if(Math.min(y,w)<z && z<Math.max(y,w) &&
     (x<Math.min(y,w)||x>Math.max(y,w))) return;
 }
 counts[a.length]++;
 if(a.length===9) return;
 if(a.length===8) ends.push(a);
 for(let v=0;v<9;v++) if(!(mask>>v&1)) go([...a,v],mask|1<<v);
}
go([],0);
assert.equal(bad.length,180);
assert.deepEqual(counts,[1,9,72,504,2336,5208,3976,536,16,0]);
assert.equal(counts[9],0);
console.log(JSON.stringify({forbiddenQuadruples:bad.length,counts,lengthEight:ends}));
