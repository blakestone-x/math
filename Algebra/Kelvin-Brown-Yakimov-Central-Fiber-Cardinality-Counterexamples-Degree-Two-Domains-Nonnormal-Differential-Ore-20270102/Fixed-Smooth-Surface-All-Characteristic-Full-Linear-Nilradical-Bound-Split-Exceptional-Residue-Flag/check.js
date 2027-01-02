// Integer point-blowup sequence and finite-field scroll-section diagnostics.
// Run: node check.js. No dependencies; bounded integer and modular arithmetic.
const assert=(v,m)=>{if(!v)throw Error(m)};
let seed=0x37e71d91;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
const sum=a=>a.reduce((s,x)=>s+x,0);
const cnt={blowupFamilies:0,blowups:0,rootedSequences:0,intersectionSteps:0,intersectionCenters:0,layerDimensions:0,scrollVectors:0,modularSurjectivityChecks:0,modularRows:0,modularColumns:0,triangularMixedDeterminants:0};
function checkGraph(mat,mu,seqs){
 const n=mat.length;
 for(let root=0;root<n;root++){
  let seq=seqs[root],Z=Array(n).fill(0);assert(seq[0]===root,"root");
  for(let j=0;j<seq.length;j++){let c=seq[j],dot=sum(Z.map((a,i)=>a*mat[i][c]));assert(dot===(j?1:0),"computation intersection");Z[c]++;cnt.intersectionSteps++}
  assert(Z.every((a,i)=>a===mu[i]),"total cycle multiplicities");cnt.rootedSequences++;
 }
 for(let c=0;c<n;c++)assert(sum(mu.map((a,i)=>a*mat[i][c]))===(c===0?-1:0),"projection formula");
}
for(let trial=0;trial<300;trial++){
 let mat=[[-1]],mu=[1],seqs=[[0]],steps=1+rnd(10);cnt.blowupFamilies++;
 for(let k=0;k<steps;k++){
  let n=mat.length,edge=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(mat[i][j]===1)edge.push([i,j]);
  let hit=edge.length&&rnd(2)===0?edge[rnd(edge.length)]:[rnd(n)];if(hit.length===2)cnt.intersectionCenters++;
  if(hit.length===2){let [i,j]=hit;mat[i][j]=mat[j][i]=0}
  for(let row of mat)row.push(0);mat.push(Array(n+1).fill(0));mat[n][n]=-1;
  for(let i of hit){mat[i][i]--;mat[i][n]=mat[n][i]=1}
  mu.push(sum(hit.map(i=>mu[i])));
  let S=seqs.map(old=>old.flatMap(c=>hit.includes(c)?[c,n]:[c]));
  let start=S[hit[0]].slice();assert(start[1]===n,"new root swap");[start[0],start[1]]=[start[1],start[0]];S.push(start);seqs=S;
  cnt.blowups++;checkGraph(mat,mu,seqs);
 }
 let h=1+rnd(4),ds=mu.map(()=>Array.from({length:h},()=>rnd(4)));
 if(ds.every(d=>sum(d)===0))ds[0][0]=1;
 let root=ds.findIndex(d=>sum(d)>0),seq=seqs[root],ri=Array.from({length:h},(_,i)=>sum(mu.map((a,j)=>a*ds[j][i])));
 for(let k=0;k<20;k++){let b=Array.from({length:h},()=>rnd(5)),dim=0;for(let j=0;j<seq.length;j++)dim+=sum(b.map((a,i)=>a*ds[seq[j]][i]))+(j?0:1);
 assert(dim===1+sum(b.map((a,i)=>a*ri[i])),"layer dimension");cnt.layerDimensions++}
}
function compositions(n,h){
 if(h===1)return [[n]];return Array.from({length:n+1},(_,i)=>compositions(n-i,h-1).map(b=>[i,...b])).flat();
}
const key=(b,x)=>b.join(",")+"|"+x;
function basis(d,a,n){let out=[];for(let b of compositions(n,d.length)){let m=sum(b.map((x,i)=>x*d[i]))-a;for(let x=0;x<=m;x++)out.push([b,x])}return out}
function rankModSparse(cols,n,p){
 let piv=new Map(),r=0,mod=x=>((x%p)+p)%p,inv=x=>{for(let y=1;y<p;y++)if(x*y%p===1)return y;throw Error("nonunit")};
 for(let c of cols){let row=new Map(c);while(row.size){let k=Math.min(...row.keys()),v=mod(row.get(k));if(!v){row.delete(k);continue}if(!piv.has(k)){let t=inv(v);for(let [j,w]of row){let z=mod(w*t);if(z)row.set(j,z);else row.delete(j)}piv.set(k,row);r++;break}for(let [j,w]of piv.get(k)){let z=mod((row.get(j)||0)-v*w);if(z)row.set(j,z);else row.delete(j)}}if(r===n)break}
 return r;
}
function scrollCheck(d,a,n,p){
 const h=d.length,src=basis(d,a,n-1),tar=basis(d,a,n),index=new Map(tar.map(([b,x],i)=>[key(b,x),i])),cols=[];
 // h+1 basepoint-free chain parameters: X^d1 t1, Y^di ti + X^d(i+1) t(i+1), Y^dh th.
 for(let j=0;j<=h;j++)for(let [b,x]of src){let col=new Map();const add=(i,dx)=>{let B=b.slice();B[i]++;let k=index.get(key(B,x+dx));assert(k!==undefined,"basis map");col.set(k,((col.get(k)||0)+1)%p)};
  if(j<h)add(j,d[j]);if(j>0)add(j-1,0);cols.push(col)
 }
 let rk=rankModSparse(cols,tar.length,p);assert(rk===tar.length,"Koszul layer surjectivity");cnt.modularSurjectivityChecks++;cnt.modularRows+=tar.length;cnt.modularColumns+=cols.length;
 let expected=sum(compositions(n,h).map(b=>sum(b.map((x,i)=>x*d[i]))+1-a));assert(expected===tar.length,"Hilbert exact");
}
for(let t=0;t<180;t++){let h=1+rnd(4),d=Array.from({length:h},()=>rnd(5));if(sum(d)===0)d[rnd(h)]=1;cnt.scrollVectors++;
 for(let a of [0,1])for(let n of [2,3])for(let p of [2,3,5])scrollCheck(d,a,n,p);
}
function detMod(A,p){let n=A.length,out=1,mod=x=>((x%p)+p)%p;A=A.map(r=>r.slice());for(let i=0;i<n;i++){let j=i;while(j<n&&mod(A[j][i])===0)j++;if(j===n)return 0;if(j!==i){[A[j],A[i]]=[A[i],A[j]];out=mod(-out)}let v=mod(A[i][i]),u=1;while(mod(v*u)!==1)u++;out=mod(out*v);for(let k=i+1;k<n;k++){let c=mod(A[k][i]*u);for(let l=i;l<n;l++)A[k][l]=mod(A[k][l]-c*A[i][l])}}return out}
for(let t=0;t<1000;t++){let n=1+rnd(15),p=[2,3,5,7][rnd(4)],f=Array.from({length:n},()=>rnd(p)),A=f.map((x,i)=>Array.from({length:n},(_,j)=>j<i?0:j===i?x:-rnd(p)));assert(detMod(A,p)===f.reduce((a,b)=>a*b%p,1),"mixed determinant");cnt.triangularMixedDeterminants++}
console.log(JSON.stringify(cnt,null,2));
