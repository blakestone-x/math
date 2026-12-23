// Exact finite supplementary test; no dependencies beyond Node.js.
// Generate unlabelled trees by adjoining a leaf and canonicalizing at a center.
function key(A) {
  let n=A.length,d=A.map(a=>a.length),Q=[];
  for(let i=0;i<n;i++) if(d[i]<=1)Q.push(i);
  let rem=n;
  while(rem>2) {
    let old=Q; Q=[]; rem-=old.length;
    for(let i of old) {d[i]=0;for(let j of A[i])if(d[j]>0&&--d[j]==1)Q.push(j);}
  }
  function rooted(i,p){return '('+A[i].filter(j=>j!==p).map(j=>rooted(j,i)).sort().join('')+')'}
  return Q.map(i=>rooted(i,-1)).sort()[0];
}
let prev=[[[1],[0]]],trees=0,subsets=0,by=[];
function groups(A) {
  let n=A.length,ls={};
  for(let i=0;i<n;i++)if(A[i].length===1){
    let v=i,p=-1,s=0;
    while(A[v].length<=2){
      s|=1<<v;
      let w=A[v].find(j=>j!==p);if(w===undefined)break;p=v;v=w;
    }
    if(A[v].length>=3)(ls[v]??=[]).push(s);
  }
  return Object.values(ls).filter(g=>g.length>=2);
}
function criterion(g,s){return g.every(l=>l.filter(x=>!(x&s)).length<=1)}
function profile(A){
  let n=A.length,G=groups(A),d=G.reduce((s,g)=>s+g.length-1,0);if(d<2)return null;
  let C=Array(n+1).fill(0n);
  let D=A.map((_,i)=>{
    let d=Array(n).fill(-1),Q=[i];d[i]=0;
    for(let t=0;t<Q.length;t++)for(let j of A[Q[t]])if(d[j]<0){d[j]=d[Q[t]]+1;Q.push(j)}
    return d;
  });
  let masks=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
    let m=0;for(let k=0;k<n;k++)if(D[k][i]!==D[k][j])m|=1<<k;masks.push(m);
  }
  for(let s=0;s<1<<n;s++){
    let k=0,z=s;while(z){z&=z-1;k++}
    let ok=criterion(G,s),act=masks.every(m=>s&m);
    if(act!==ok)throw Error('Terminal-group mismatch');
    subsets++;if(ok)C[k]++;
  }
  let eq=n<d+4?true:G.length===2&&G.map(g=>g.length).sort((a,b)=>a-b).join(',')===[2,d].join(',')&&G.every(g=>g.every(m=>(m&(m-1))===0));
  return {C,d,eq};
}
const expected=[1,2,3,6,11,23,47,106,235,551];
for(let n=3;n<=12;n++){
  let map=new Map;
  for(let A of prev)for(let i=0;i<A.length;i++){
    let B=A.map(a=>a.slice());B[i].push(n-1);B.push([i]);map.set(key(B),B);
  }
  prev=[...map.values()];
  if(prev.length!==expected[n-3])throw Error('Incorrect unlabelled tree count');
  let ps=[];
  for(let A of prev){let p=profile(A);if(p){trees++;ps.push(p)}}
  let benchmark={};
  for(let p of ps)if(p.eq){
    let q=benchmark[p.d];if(q&&!p.C.every((x,i)=>x===q[i]))throw Error('Equality profile disagreement');
    benchmark[p.d]=p.C;
  }
  for(let p of ps){
    let q=benchmark[p.d];
    if(!q||p.C.some((x,i)=>x<q[i])||p.eq!==p.C.every((x,i)=>x===q[i]))throw Error('Extremal/equality profile mismatch');
  }
  by.push({n,all:prev.length,nonpaths:ps.length,equal:ps.filter(p=>p.eq).length});
}
console.log(JSON.stringify({status:'PASS',trees,subsets,by},null,2));
