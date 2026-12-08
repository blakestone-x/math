'use strict';
// All cubic <=5-color 9/10 Gram catalog entries, in the real ninth-root field.
// Usage: node verify_cubic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json
const assert=require('node:assert/strict'),fs=require('node:fs');
const [P9,S9,P10,S10]=process.argv.slice(2).map(f=>JSON.parse(fs.readFileSync(f,'utf8')));
const S=[S9.by_pattern.map(x=>x.flexible?[]:x.solutions),S10],P=[P9,P10];
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function r(a,b=1n){assert(b>0n);let g=gcd(a,b);return [a/g,b/g];}
function read(x){const [a,b='1']=x.split('/');return r(BigInt(a),BigInt(b));}
const add=(a,b)=>r(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>r(a[0]*b[0],a[1]*b[1]);
const z=()=>r(0n), ps=a=>a.map(x=>x[1]===1n?String(x[0]):x.join('/'));
const c=x=>[x,z(),z()], pa=(a,b)=>a.map((x,i)=>add(x,b[i])), sc=(a,k)=>a.map(x=>mul(x,k)), neg=a=>sc(a,[-1n,1n]);
function pm(a,b){
 const W=Array.from({length:5},z);
 for(let i=0;i<3;i++)for(let j=0;j<3;j++)W[i+j]=add(W[i+j],mul(a[i],b[j]));
 // s^3=3*s-1 in Q[s]/(s^3-3*s+1).
 for(let i=4;i>=3;i--){W[i-2]=add(W[i-2],mul(W[i],[3n,1n]));W[i-3]=add(W[i-3],mul(W[i],[-1n,1n]));}
 return W.slice(0,3);
}
function ev(coeff,X){let R=[z(),z(),z()];for(let i=coeff.length-1;i>=0;i--)R=pa(pm(R,X),c(read(coeff[i])));return R;}
const Q={ // entries: f(t), t in Q(s), expected G, square root of G/(4-s^2)
 '9:97':{f:['-1/9','1','-2','1'],t:['2/3','-1/3','0'],g:['3','0','0'],root:['-1','0','1']},
 '9:219':{f:['-1/3','2','-3','1'],t:['1/3','-1/3','1/3'],g:['0','1','1'],root:['0','1','0']},
 '10:62':{f:['-3','9','-6','1'],t:['2','-1','0'],g:['3','0','0'],root:['-1','0','1']}
};
const base=['4','0','-1'].map(read),root3=['-1','0','1'].map(read),found=[];
assert.deepEqual(ps(pm(base,pm(root3,root3))),['3','0','0']);
for(let m=0;m<2;m++)for(let i=0;i<P[m].patterns.length;i++){
 const mask=P[m].patterns[i];if(Math.max(...mask)>=5)continue;
 for(const s of S[m][i]){
  if(s.f?.length!==4)continue;
  const n=m+9,key=n+':'+i,q=Q[key];assert(q);found.push(key);
  assert.deepEqual(s.f,q.f);
  assert(q.t.slice(1).some(x=>x!=='0'));
  const t=q.t.map(read),L=s.lengths.map(x=>ev(x,t));
  assert.deepEqual(ps(ev(s.f,t)),['0','0','0']);
  const d=Array.from({length:n},()=>Array(n));let j=0;
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)d[a][b]=d[b][a]=L[mask[j++]];
  const x=d[0][1],y=d[0][2],w=d[1][2],h=pa(pa(x,y),neg(w));
  const G=pa(sc(pm(x,y),[4n,1n]),neg(pm(h,h))), root=q.root.map(read);
  assert.deepEqual(ps(G),q.g);
  assert.deepEqual(ps(pm(base,pm(root,root))),q.g);
 }
}
assert.deepEqual(found,Object.keys(Q));
// Independently extract the entire <=4-color 9-point slice.
const C=[];
for(let k=0;k<P9.patterns.length;k++){
 const mask=P9.patterns[k];if(Math.max(...mask)>3)continue;
 const entry=S9.by_pattern[k];assert(!entry.flexible);
 for(const row of entry.solutions)C.push([k,row.f??null]);
}
assert.deepEqual(C,[[61,null],[97,Q['9:97'].f],[123,['1','-14','1']],[330,null]]);
for(const [k,root] of [[61,'1'],[330,'4/3']]){
 const row=S9.by_pattern[k].solutions[0],mask=P9.patterns[k];
 const [x,y,w]=[mask[0],mask[1],mask[8]].map(i=>read(row.lengths[i]));
 const h=add(add(x,y),mul(w,[-1n,1n]));
 const G=add(mul([4n,1n],mul(x,y)),mul(h,h).map((v,i)=>i===0?-v:v));
 assert.deepEqual(G,mul([3n,1n],mul(read(root),read(root))));
}
{
 const row=S9.by_pattern[123].solutions[0],mask=P9.patterns[123];
 assert.deepEqual([mask[0],mask[2],mask[9]],[0,0,2]);
 assert.deepEqual(row.lengths[0],['1','0']);
 assert.deepEqual(row.lengths[2],['1/4','1/4']);
 // With f(t)=t^2-14t+1, w=(1+t)/4 gives w^2=t and G=4w-w^2=1.
 const w2=[add(r(1n,16n),r(-1n,16n)),add(r(2n,16n),r(14n,16n))];
 assert.deepEqual(w2,[z(),r(1n)]);
 assert.deepEqual([add(r(1n),mul(w2[0],[-1n,1n])),add(r(1n),mul(w2[1],[-1n,1n]))],[r(1n),z()]);
}
console.log(JSON.stringify({generator:'s^3-3s+1',records:Q,commonGramClass:3,fourColorNinePointRecords:{61:3,97:3,123:1,330:3}}));
