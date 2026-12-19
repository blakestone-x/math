const assert=require('node:assert/strict');
const count={}; const kept=[];
function* factors(n,k){if(k===1){yield [n];return;}for(let d=1;d<=n;d++)if(n%d===0)for(const a of factors(n/d,k-1))yield [d,...a];}
const mod=(x,n)=>(x%n+n)%n;
function data(H,n){const D=[...Array(4)].map((_,j)=>{const w=[0,0,0,0];for(let i=3;i>=0;i--){w[i]=(n*(i===j)-H[i].slice(i+1).reduce((z,x,k)=>z+x*w[i+1+k],0))/H[i][i];if(!Number.isInteger(w[i]))throw Error("inverse");}return w.map(x=>mod(x,n))});
const known=new Map(),Q=[[0,0,0,0]];known.set('0,0,0,0',Q[0]);
for(let i=0;i<Q.length;i++)for(const v of D){const w=Q[i].map((x,k)=>mod(x+v[k],n));if(!known.has(w.join(','))){known.set(w.join(','),w);Q.push(w);}}
if(Q.length!==n)throw Error('index');
const short=Q.slice(1).map(v=>v.reduce((a,x)=>a+Math.min(x,n-x),0));
return [Q,short];
}
function det(M){if(M.length===1)return M[0][0]; return M[0].reduce((s,x,i)=>s+(-1)**i*x*det(M.slice(1).map(r=>r.filter((_,j)=>j!==i))),0);}
function expand(v,n){let a=[[]];for(const x of v){const b=x===0?[0]:2*x<n?[x]:2*x>n?[x-n]:[x,x-n];a=a.flatMap(z=>b.map(y=>[...z,y]));}return a}
function possible(Q,short,n){const a=[[n,0,0,0],[0,n,0,0],[0,0,n,0],[0,0,0,n]];for(let p=1;p<Q.length;p++)if(short[p-1]===n)for(const v of expand(Q[p],n)){if(v.find(x=>x!==0)>0)a.push(v);}
for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)for(let k=j+1;k<a.length;k++)for(let l=k+1;l<a.length;l++)if(Math.abs(det([a[i],a[j],a[k],a[l]]))>n**4)return false;return true;}
for(let n=1;n<=10;n++){count[n]=[0,0,0,0];for(const d of factors(n,4)){const H=d.map((x,i)=>d.map((_,j)=>i===j?x:0));const ids=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
const walk=i=>{if(i===6){count[n][0]++;const [Q,s]=data(H,n);if(s.every(x=>x>=n)){count[n][1]++;if(s.every(x=>x>n))count[n][3]++;if(possible(Q,s,n)){count[n][2]++;kept.push([n,Q]);}}return;}const [a,b]=ids[i];for(let t=0;t<d[b];t++){H[a][b]=t;walk(i+1);}};
walk(0);}}

function perms(a){if(a.length<2)return [a];return a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));}
const ps=perms([0,1,2,3]), orbits=new Map();
for(const [n,Q] of kept){
 let min="~";
 for(const p of ps)for(let b=0;b<16;b++){
   const q=Q.map(r=>p.map((i,j)=>((b>>j)&1)&&r[i]?n-r[i]:r[i]).join(",")).sort().join(";");
   if(q<min)min=q;
 }
 if(!orbits.has(n))orbits.set(n,new Set());
 orbits.get(n).add(min);
}
const stats=Object.keys(count).map(k=>[...count[k],orbits.get(+k).size]);
assert.deepEqual(stats,[[1,1,1,1,1],[15,11,11,5,3],[40,24,24,8,2],[155,73,73,16,7],[156,56,56,24,2],[600,160,160,0,4],[400,96,96,0,1],[1395,229,229,0,9],[1210,72,72,0,2],[2340,96,96,0,1]]);
function* ranges(n,Q){for(const s of Q){const r=s.split(',').map(Number);yield r.reduce((q,x)=>q*(x===0?3:2),1);}}
let max=0;const per=[];
for (const [n,F] of orbits) {
 const m=Math.max(...[...F].map(s=>([...ranges(n,s.split(';'))].reduce((a,b)=>a+b,0)-1)/2)); per.push(m);max=Math.max(max,m);
}
assert.deepEqual(per,[40,58,64,94,72,98,88,156,136,122]);
assert.deepEqual(max,156);
console.log(JSON.stringify({stats,per,max}));

const left=[],removed=[];
const key=q=>q.split(";").map(s=>s.split(",").map(Number));
function normHex(a,b){return Math.max(Math.abs(a),Math.abs(b),Math.abs(a+b));}
for (const [j,F] of orbits) {
 let valid=0;
 for(const q of F){
  const Q=key(q), signs=Array.from({length:4},()=>Array(4).fill(0));
  for(const res of Q) for(const y of expand(res,j)){
   if(y.reduce((a,b)=>a+Math.abs(b),0)!==j) continue;
   for(let i=0;i<4;i++)for(let k=i+1;k<4;k++)
    if(y[i]*y[k]!==0)signs[i][k]|=y[i]*y[k]>0?1:2;
  }
  const adj=(i,k)=>signs[Math.min(i,k)][Math.max(i,k)];
  const seen=new Set(),cs=[];
  for(let i=0;i<4;i++)if(!seen.has(i)){
   const C=[i];cs.push(C);seen.add(i);
   for(let k=0;k<C.length;k++)for(let t=0;t<4;t++)if(!seen.has(t)&&adj(C[k],t)!==3){seen.add(t);C.push(t);}
  }
  if(cs.length<=1){if(j===8){
   assert.equal(q,'0,0,0,0;0,0,4,4;0,4,2,2;0,4,6,6;4,2,1,5;4,2,5,1;4,6,3,7;4,6,7,3');
   assert.equal(adj(1,2),3);assert.equal(adj(1,3),3);assert.equal(adj(2,3),3);
   const R=Q.filter(x=>x[0]===4);assert.equal(R.length,4);
   for(let i=1;i<=3;i++)for(const x of R)assert(R.some(y=>y[i]===mod(x[i]+4,8)));
   assert.equal(new Set(R.map(x=>x[2])).size,4);assert.equal(new Set(R.map(x=>x[3])).size,4);
   removed.push([j,8]);continue;
 }valid++;continue;}
  if(cs.length>=3){removed.push([j,cs.length]);continue;}
  const has=y=>Q.some(r=>r.every((x,i)=>x===mod(y[i],j)));
  if(cs.every(C=>C.length===2)){
   for(const [a,b] of cs)assert.equal(adj(a,b),1);
   const z=j===8?[1,1,-5,3]:[2,4,-4,-2];
   assert(has(z));
   assert(cs.reduce((s,[a,b])=>s+normHex(z[a],z[b]),0)<j);
   removed.push([j,22]);continue;
  }
  const C=cs.find(c=>c.length===3);
  assert.equal(j,6);
  for(const i of C)for(const k of C)if(i<k)assert.equal(adj(i,k),1);
  for(const i of C)assert(has([0,1,2,3].map(k=>k===i?-4:C.includes(k)?2:0)));
  removed.push([j,13]);
 }
 left.push(valid);
}
assert.deepEqual(left,[1,3,2,7,2,3,1,0,1,0]);
assert.equal(removed.length,12);
console.log(JSON.stringify({left,removed}));
