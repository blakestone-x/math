// Exact Sims-Gewirtz complex unit gain and square-complex homology certificate.
const assert=(x,msg)=>{if(!x)throw Error(msg||'failed')};
const mod=(x,m=5)=>(x%m+m)%m,tr=v=>[Math.floor(v/25),Math.floor(v%25/5),v%5];
function adj(u,v){
 if(u>v)[u,v]=[v,u];let [i,x,y]=tr(u),[j,a,b]=tr(v);
 if(i===j)return x===a&&(i%2?[2,3]:[1,4]).includes(mod(y-b));
 if(i===0&&j===1)return mod(y-a*x-b)===0;
 if(i===1&&j===2)return mod(y-2*(x-a)**2-b)===0;
 if(i===2&&j===3)return mod(y-2*x*x-3*a*x+a*a-b)===0;
 if(i===0&&j===3)return mod(y-(x-a)**2-b)===0;
 if(i===0&&j===2)return [1,4].includes(mod(y-3*x*x-a*x-b));
 if(i===1&&j===3)return [2,3].includes(mod(y-x*x+x*a-b));
 throw Error('pair');
}
assert(adj(0,1),'Hafner edge');
const V=Array.from({length:100},(_,u)=>u).filter(u=>!adj(0,u)&&!adj(1,u)),n=V.length;
assert(n===56,'order');
let E=Array.from({length:n},()=>Array(n).fill(-1)),edges=[],N=Array.from({length:n},()=>[]);
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(adj(V[i],V[j])){
 E[i][j]=E[j][i]=edges.length;edges.push([i,j]);N[i].push(j);N[j].push(i)
}
assert(edges.length===280&&N.every(a=>a.length===10),'degree');
const phases=Array.from('7256351470366146044061205653073041663054504321025167470574701475004470137007043346051545307016222640137042101001543724016243574043056264004152120007347012074537451022654244064352765056536350256140213507154070167065270663704272107721073410436630725205534040501000040000000000000000',Number);
assert(phases.length===280&&phases.every(p=>0<=p&&p<8),'phase digits');
function gain(a,b){return (a<b?1:-1)*phases[E[a][b]]}
let squares=[],nonedges=0;
for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
 const common=N[u].filter(z=>E[v][z]>=0);
 if(E[u][v]>=0){assert(common.length===0,'triangle');continue}
 assert(common.length===2,'common neighbor count');nonedges++;
 const [w,z]=common;
 assert(mod(gain(u,w)+gain(w,v)-gain(u,z)-gain(z,v),8)===4,'two-path cancellation');
 if(u<w&&u<z)squares.push([u,w,v,z]);
}
assert(squares.length===630&&nonedges===1260,'square count');
let rows=squares.map(c=>{
 let r=Array(edges.length).fill(0);
 for(let j=0;j<4;j++){const a=c[j],b=c[(j+1)%4];r[E[a][b]]=a<b?1:-1}
 assert(mod(r.reduce((s,a,i)=>s+a*phases[i],0),8)===4,'square phase');
 return r;
});
// Equivalent elimination over 2^k: unit pivots; divide all-even non-pivot
// residual equations by two. Store pivot rows/current modulus for backsolve.
function solve(k,includeRhs){
 let m=1<<k,ns=edges.length, A=rows.map(r=>[...r.map(z=>mod(z,m)),includeRhs?m/2:0]);
 let rank=0,rr=A.length, P=[],RI=rows.map((_,i)=>i), chosen=[],firstRank=-1;
 for(;m>=2;m>>=1){
  for(let j=0;j<ns;j++){
   if(P.some(p=>p.j===j))continue;
   let i=rank;while(i<rr&&!(A[i][j]&1))i++;
   if(i===rr)continue;
   [A[rank],A[i]]=[A[i],A[rank]];[RI[rank],RI[i]]=[RI[i],RI[rank]];
   let a=A[rank][j],inv=1;while((a*inv)%m!==1)inv+=2;
   for(let l=0;l<=ns;l++)A[rank][l]=A[rank][l]*inv%m;
   for(let r=rank+1;r<rr;r++){
    let b=A[r][j];if(!b)continue;
    for(let l=0;l<=ns;l++)A[r][l]=mod(A[r][l]-b*A[rank][l],m)
   }
   P.push({j,m,row:A[rank].slice()});chosen.push(RI[rank]);rank++;
  }
  if(firstRank<0)firstRank=rank;
  if(A.slice(rank).some(r=>r[ns]&1))return{solvable:false,rank,firstRank,rejectedModulus:m};
  for(let r=rank;r<rr;r++)for(let j=0;j<=ns;j++){
   assert(!(A[r][j]&1),'residual not even');A[r][j]>>=1
  }
 }
 let x=Array(ns).fill(0);
 for(let {j,m,row} of P.slice().reverse())x[j]=mod(row[ns]-row.slice(0,ns).reduce((s,a,l)=>s+a*x[l],0),m);
 assert(rows.every(r=>mod(r.reduce((s,a,i)=>s+a*x[i],0),1<<k)===(includeRhs?1<<(k-1):0)),'backsolve');
 return{solvable:true,rank,firstRank,cols:P.map(p=>p.j),chosen,x};
}
let two=solve(1,true),four=solve(2,true),eight=solve(3,true),selection=solve(3,false);
assert(!two.solvable&&!four.solvable&&eight.solvable,'root-order boundary');
assert(selection.firstRank===224&&selection.rank===225,'pivot ranks');
let A=selection.chosen.map(r=>selection.cols.map(c=>BigInt(rows[r][c])));
let d=1n,sg=1n,nn=A.length;
for(let k=0;k<nn-1;k++){
 let i=k;while(i<nn&&!A[i][k])i++;
 assert(i<nn,'zero determinant pivot');
 if(i!==k){[A[i],A[k]]=[A[k],A[i]];sg=-sg}
 let p=A[k][k];
 for(let i=k+1;i<nn;i++){
  for(let j=k+1;j<nn;j++){
   let u=A[i][j]*p-A[i][k]*A[k][j];assert(u%d===0n,'Bareiss division');A[i][j]=u/d
  }A[i][k]=0n
 }d=p
}
const det=A[nn-1][nn-1]*sg;assert(det===-4n,'minor determinant');
const active=new Set(selection.cols.map(i=>i+1)),col=new Set(selection.cols);
const tree=edges.filter((_,i)=>!col.has(i));let vis=new Set([0]);for(let k=0;k<n;k++)for(let [u,v]of tree){if(vis.has(u)||vis.has(v)){vis.add(u);vis.add(v)}}assert(tree.length===n-1&&vis.size===n);
function reduce(w){let out=[];for(let x of w){if(out.length&&out[out.length-1]===-x)out.pop();else out.push(x)}while(out.length>1&&out[0]===-out[out.length-1]){out.shift();out.pop()}return out}
const inv=w=>w.slice().reverse().map(x=>-x);
let rel=squares.map(c=>{let w=[];for(let j=0;j<4;j++){let u=c[j],v=c[(j+1)%4],e=E[u][v];if(col.has(e))w.push((u<v?1:-1)*(e+1))}return {w:reduce(w),z:1}});
let counts=[],elim=0;
while(true){
 let best=null;
 for(let i=0;i<rel.length;i++){let w=rel[i].w;if(!w.length)continue;let ctr={};for(let x of w)ctr[Math.abs(x)]=(ctr[Math.abs(x)]||0)+1;for(let j=0;j<w.length;j++)if(ctr[Math.abs(w[j])]===1){if(!best||w.length<best.l)best={i,j,l:w.length};break}}
 if(!best)break;
 let {i,j}=best,{w,z}=rel[i],g=w[j],a=Math.abs(g),rest=[...w.slice(j+1),...w.slice(0,j)]; // g rest=z => g=z rest^-1
 let subst=g>0?inv(rest):rest;
 active.delete(a);rel.splice(i,1);
 for(let r of rel){let br=[];for(let x of r.w)if(Math.abs(x)===a){br.push(...(x>0?subst:inv(subst)));r.z^=z}else br.push(x);r.w=reduce(br)}
 if(++elim%25===0)counts.push({elim,max:Math.max(...rel.map(r=>r.w.length)),remain:active.size});
 assert(rel.every(r=>r.w.length<=4),'relator length bound');
}

let kinds=[...new Set(rel.map(r=>r.w.join(',')+';'+r.z))].sort();
assert(elim===224&&active.size===1&&active.has(188),'Tietze elimination count');
assert(JSON.stringify(kinds)===JSON.stringify(['-188,-188,-188,-188;1','188,188,188,188;1',';0'].sort()),'final central relators');
console.log(JSON.stringify({tietzeEliminations:elim,residualGenerator:188,centralRelation:'g^4=z, z^2=1 central',ordinaryPi1:'Z/4',twistedSquareGroup:'Z/8',status:'PASS'}));
console.log(JSON.stringify({vertices:n,edges:edges.length,squares:squares.length,
 nonedgePhaseChecks:nonedges,mod2Rank:selection.firstRank,minorOrder:nn,minorDet:det.toString(),
 mod2Inconsistent:two.rejectedModulus,mod4Inconsistent:four.rejectedModulus,mod8Solution:true,status:'PASS'}));
