// Direct exact finite checks: mixed width-two lower track Hessian and upper staircase Schur pencils.
let profiles=0,potentials=0,auxCases=0,mandatory=0,entryChecks=0,pathChecks=0,maxr=0;
function lower(W,limit){
 const d=W.length-1,offs=[],edge=[],s2=W.filter((v,i)=>i>0&&i<d&&v===2).length;
 for(let l=1;l<=d;l++){offs[l]=edge.length;for(let i=0;i<W[l-1];i++)for(let j=0;j<W[l];j++)edge.push([l,i,j]);}
 const id=(l,i,j)=>offs[l]+i*W[l]+j;
 const paths=[];
 function walk(l,i,P){if(l===d){paths.push(P.slice());return}for(let j=0;j<W[l+1];j++){P.push(id(l+1,i,j));walk(l+1,j,P);P.pop();}}
 walk(0,0,[]);profiles++;
 const L=[[0]];
 function inspect(){
  potentials++;const r=L[d][0];maxr=Math.max(maxr,r);if(r<2)return;
  const tr=[null];for(let l=1;l<d;l++){let O=Array.from({length:W[l]},(_,i)=>i).sort((i,j)=>L[l][i]-L[l][j]||i-j);tr[l]=[O[0],O[O.length-1]];}tr[d]=null;
  const v=(l,k)=>l===0||l===d?0:tr[l][k];
  const base=new Set;base.add(id(1,0,v(1,0)));for(let l=2;l<d;l++)for(let q=0;q<2;q++)base.add(id(l,v(l-1,q),v(l,q)));base.add(id(d,v(d-1,1),0));
  const S=[];
  const cross=(j,p,q,kind)=>{
   let l=1;while(L[l][v(l,q)]<j)l++;
   if(l===1&&p!==0||l===d&&q!==1)throw Error("endpoint");
   let i0=v(l-1,p),i1=v(l,q);if(L[l-1][i0]!==j-1||L[l][i1]!==j)throw Error("cut");
   S.push({j,p,q,kind,e:id(l,i0,i1)});
  };
  for(let j=1;j<=r;j++){cross(j,0,1,"W");if(j<r)cross(j,0,0,"P");if(j>1)cross(j,1,1,"Q")}
  let gaps=[];
  for(let k=1;k<r;k++){
   let full=[];for(let l=1;l<d;l++)if(L[l].every(v=>v===k))full.push(l);
   if(!full.length||full.at(-1)-full[0]+1!==full.length)throw Error("missing/noncontig full");
   if(full.every(l=>W[l]>2))gaps.push({k,full});
  }
  if(r>=s2+2){mandatory++;if(!gaps.length)throw Error("thin resource");}
  for(const gap of [null,...gaps]){
   const active=new Set(base),T=S.slice();
   if(gap){auxCases++;const {k,full}=gap,lo=full[0],hi=full.at(-1),a={};for(let l of full)a[l]=Array.from({length:W[l]},(_,i)=>i).find(i=>!tr[l].includes(i));for(let l=lo+1;l<=hi;l++)active.add(id(l,a[l-1],a[l]));
    if(L[lo-1][v(lo-1,0)]!==k-1||L[hi+1][v(hi+1,1)]!==k+1)throw Error("aux boundary");
    T.push({kind:"X",e:id(lo,v(lo-1,0),a[lo])},{kind:"Y",e:id(hi+1,a[hi],v(hi+1,1))});
   }
   const m=T.length;if(new Set(T.map(s=>s.e)).size!==m)throw Error("repeated transition");
   const pos=new Map(T.map((s,i)=>[s.e,i])),H=Array.from({length:m},()=>Array(m).fill(0));
   for(const P of paths){
    pathChecks++;let Z=P.filter(e=>!active.has(e));if(!Z.length)throw Error("nonzero f");
    if(Z.length===2){let i=pos.get(Z[0]),j=pos.get(Z[1]);if(i!==undefined&&j!==undefined){H[i][j]++;H[j][i]++;}}
    else if(Z.length===1){let i=pos.get(Z[0]);if(i!==undefined)for(let e of P){if(e===Z[0])continue;let j=pos.get(e);if(j!==undefined){H[i][j]++;H[j][i]++;}}}
   }
   for(let i=0;i<m;i++)for(let j=0;j<m;j++){let a=T[i],b=T[j],want=0;if(a.kind==="X"||a.kind==="Y"||b.kind==="X"||b.kind==="Y"){want=+(a.kind==="X"&&b.kind==="Y"||a.kind==="Y"&&b.kind==="X");}else{if(a.j>b.j)[a,b]=[b,a];want=+(a.j<b.j&&a.p===0&&a.q===b.p&&b.q===1);}entryChecks++;if(H[i][j]!==want)throw Error(JSON.stringify({W,L,gap,a,b,got:H[i][j],want}));}
  }
 }
 let done=0;function rec(l){if(l===W.length){inspect();done++;return}if(done>=limit)return;let lo=Math.max(...L[l-1]),hi=Math.min(...L[l-1])+1,a=Array(W[l]).fill(lo);function assign(i){if(done>=limit)return;if(i===a.length){L[l]=a.slice();rec(l+1);return}for(let x=lo;x<=hi;x++){a[i]=x;assign(i+1);}}assign(0);}rec(1);
}
for(let d=2;d<=5;d++)for(let bits=0;bits<1<<(d-1);bits++)lower([1,...Array.from({length:d-1},(_,i)=>2+((bits>>i)&1)),1],Infinity);
for(const W of [[1,2,4,3,2,1],[1,4,2,4,2,3,1],[1,2,2,2,2,2,1],[1,3,3,3,3,3,1]])lower(W,1000);
let upperProfiles=0,detChecks=0,maxSize=0;
let rng=0x16ab297;function rand(p){rng=(Math.imul(rng,1664525)+1013904223)|0;return (rng>>>0)%p;}
const mod=(x,p)=>((x%p)+p)%p,zero=(a,b)=>Array.from({length:a},()=>Array(b).fill(0));
function tr(A){return Array.from({length:A[0].length},(_,j)=>A.map(r=>r[j]));}
function mul(A,B,p){let C=zero(A.length,B[0].length);for(let i=0;i<A.length;i++)for(let j=0;j<B[0].length;j++)for(let k=0;k<B.length;k++)C[i][j]=mod(C[i][j]+A[i][k]*B[k][j],p);return C;}
function put(A,B,i0,j0,p,sign=1){for(let i=0;i<B.length;i++)for(let j=0;j<B[0].length;j++)A[i+i0][j+j0]=mod(A[i+i0][j+j0]+sign*B[i][j],p);}
function det(A,p){A=A.map(r=>r.slice());let out=1;for(let i=0;i<A.length;i++){let j=i;while(j<A.length&&!A[j][i])j++;if(j===A.length)return 0;if(j!==i){[A[j],A[i]]=[A[i],A[j]];out=mod(-out,p)}let a=A[i][i],iv=1;while(mod(a*iv,p)!==1)iv++;out=mod(out*a,p);for(let j=i+1;j<A.length;j++){let c=mod(A[j][i]*iv,p);for(let k=i;k<A.length;k++)A[j][k]=mod(A[j][k]-c*A[i][k],p);}}return out;}
function upper(W){
 upperProfiles++;let d=W.length-1,ends=[0,...W.map((v,i)=>v===2&&i>0&&i<d?i:-1).filter(i=>i>=0),d],z=ends.length-1;let size=z+W.slice(1,-1).filter(v=>v>=3).reduce((a,b)=>a+b,0);maxSize=Math.max(maxSize,size);
 let ro=[],co=[],rs=[],cs=[];
 for(let i=1;i<=z;i++){let r=Math.floor(i/2),c=Math.floor((i-1)/2);if(i===1){rs[0]=1;cs[0]=z===1?1:2;}else if(i%2===0)rs[r]=i===z?1:2;else cs[c]=i===z?1:2;}
 let off=0;for(let i=0;i<rs.length;i++){ro[i]=off;off+=rs[i];}if(off!==z)throw Error("rows");off=0;for(let i=0;i<cs.length;i++){co[i]=off;off+=cs[i];}if(off!==z)throw Error("cols");
 for(const p of [2,3,5,101])for(let trial=0;trial<8;trial++){
  let X=Array.from({length:d},(_,i)=>Array.from({length:W[i]},()=>Array.from({length:W[i+1]},()=>rand(p))));let f=[[1]];for(const M of X)f=mul(f,M,p);
  let M=zero(size,size),aux=z,J=[[0,p-1],[1,0]],Ji=[[0,1],[p-1,0]];
  for(let i=1;i<=z;i++){
   let s=ends[i-1],t=ends[i],r0=ro[Math.floor(i/2)],c0=co[Math.floor((i-1)/2)],h=W.slice(s+1,t).reduce((a,b)=>a+b,0);
   if(!h){let T=X[s];if(i%2===0)T=mul(tr(T),Ji,p);else if(i>1)T=mul(J,T,p);put(M,T,r0,c0,p);continue}
   let U=zero(W[s],h),V=zero(h,W[t]),D=zero(h,h);for(let j=0;j<h;j++)D[j][j]=1;put(U,X[s],0,0,p);put(V,X[t-1],h-W[t-1],0,p);let off=0;for(let l=s+1;l<t-1;l++){put(D,X[l],off,off+W[l],p,-1);off+=W[l];}
   if(i%2===0){let tmp=tr(U);U=tr(V);V=mul(tmp,Ji,p);D=tr(D);}else if(i>1)U=mul(J,U,p);
   put(M,U,r0,aux,p);put(M,V,aux,c0,p,-1);put(M,D,aux,aux,p);aux+=h;
  }
  if(aux!==size||det(M,p)!==f[0][0])throw Error(JSON.stringify({W,p,trial,size,aux,f:f[0][0],det:det(M,p)}));detChecks++;
 }
}
for(let d=2;d<=7;d++)for(let bits=0;bits<1<<(d-1);bits++)upper([1,...Array.from({length:d-1},(_,i)=>2+((bits>>i)&1)),1]);
for(const W of [[1,4,2,5,2,3,1],[1,2,4,4,2,1],[1,4,5,3,1],[1,2,2,2,2,2,2,2,1]])upper(W);
console.log(JSON.stringify({PASS:true,profiles,potentials,auxCases,mandatory,entryChecks,pathChecks,maxr,upperProfiles,detChecks,maxSize}));

// Width-one dominator factorization checks: construct full block-diagonal affine pencils.
function makeCore(W,X,p){
 let d=W.length-1,ends=[0,...W.map((v,i)=>v===2&&i>0&&i<d?i:-1).filter(i=>i>=0),d],z=ends.length-1;
 let size=z+W.slice(1,-1).filter(v=>v>=3).reduce((a,b)=>a+b,0);
 let ro=[],co=[],rs=[],cs=[];
 for(let i=1;i<=z;i++){let r=Math.floor(i/2),c=Math.floor((i-1)/2);if(i===1){rs[0]=1;cs[0]=z===1?1:2;}else if(i%2===0)rs[r]=i===z?1:2;else cs[c]=i===z?1:2;}
 let off=0;for(let i=0;i<rs.length;i++){ro[i]=off;off+=rs[i];}if(off!==z)throw Error("rows");off=0;for(let i=0;i<cs.length;i++){co[i]=off;off+=cs[i];}if(off!==z)throw Error("cols");
 let M=zero(size,size),aux=z,J=[[0,p-1],[1,0]],Ji=[[0,1],[p-1,0]];
 for(let i=1;i<=z;i++){
  let s=ends[i-1],t=ends[i],r0=ro[Math.floor(i/2)],c0=co[Math.floor((i-1)/2)],h=W.slice(s+1,t).reduce((a,b)=>a+b,0);
  if(!h){let T=X[s];if(i%2===0)T=mul(tr(T),Ji,p);else if(i>1)T=mul(J,T,p);put(M,T,r0,c0,p);continue}
  let U=zero(W[s],h),V=zero(h,W[t]),D=zero(h,h);for(let j=0;j<h;j++)D[j][j]=1;put(U,X[s],0,0,p);put(V,X[t-1],h-W[t-1],0,p);let off=0;for(let l=s+1;l<t-1;l++){put(D,X[l],off,off+W[l],p,-1);off+=W[l];}
  if(i%2===0){let tmp=tr(U);U=tr(V);V=mul(tmp,Ji,p);D=tr(D);}else if(i>1)U=mul(J,U,p);
  put(M,U,r0,aux,p);put(M,V,aux,c0,p,-1);put(M,D,aux,aux,p);aux+=h;
 }
 if(aux!==size)throw Error("size");return M;
}
let positiveProfiles=0,positiveChecks=0,gatedChecks=0,maxPositiveSize=0;
function positive(W){
 positiveProfiles++;let d=W.length-1,ends=[0,...W.map((v,i)=>v===1&&i>0&&i<d?i:-1).filter(i=>i>=0),d];
 let widthsize=1+W.slice(1,-1).reduce((a,b)=>a+(b===2?1:b),0);
 for(let p of [2,3,5,101])for(let it=0;it<4;it++){
  let X=Array.from({length:d},(_,i)=>Array.from({length:W[i]},()=>Array.from({length:W[i+1]},()=>rand(p))));
  let f=[[1]];for(let T of X)f=mul(f,T,p);
  let B=zero(widthsize,widthsize),off=0;
  for(let i=1;i<ends.length;i++){let a=ends[i-1],b=ends[i],M=makeCore(W.slice(a,b+1),X.slice(a,b),p);put(B,M,off,off,p);off+=M.length;}
  if(off!==widthsize||det(B,p)!==f[0][0])throw Error("width-one upper");positiveChecks++;
  let c=it,gates=Array.from({length:c},()=>rand(p)),Z=zero(widthsize+c,widthsize+c);put(Z,B,0,0,p);let val=f[0][0];for(let j=0;j<c;j++){Z[widthsize+j][widthsize+j]=gates[j];val=mod(val*gates[j],p);}
  if(det(Z,p)!==val)throw Error("gate upper");gatedChecks++;maxPositiveSize=Math.max(maxPositiveSize,Z.length);
 }
}
for(let d=1;d<=6;d++){let T=Array(d-1).fill(1);function rec(i){if(i===T.length){positive([1,...T,1]);return}for(let v=1;v<=3;v++){T[i]=v;rec(i+1)}}rec(0);}
positive([1,1,4,2,1,5,1,2,3,1]);positive([1,2,1,1,2,1,1]);positive([1,4,1,4,1,4,1]);
// Exact capacitated Hall-minimal-surplus sanity diagnostic; no polynomial assumptions.
let hallGraphs=0,hallCapacityCases=0,hallIncidenceChecks=0;
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
for(let t=1;t<=5;t++)for(let k=1;k<=3;k++){
 let caps=Array(k).fill(0);function caprec(i){if(i<k){for(let v=0;v<=2;v++){caps[i]=v;caprec(i+1)}return}if(caps.reduce((a,b)=>a+b,0)>=t)return;hallCapacityCases++;
 for(let mask=0;mask<(1<<(t*k));mask++){
  let adj=Array(t).fill(0);for(let j=0;j<t;j++)adj[j]=(mask>>(j*k))&((1<<k)-1);if(adj.some(v=>!v))continue;hallGraphs++;
  let best=0,bsize=t+1;for(let S=1;S<(1<<t);S++){let n=pop(S);if(n>=bsize)continue;let U=0;for(let j=0;j<t;j++)if(S&(1<<j))U|=adj[j];let cap=0;for(let i=0;i<k;i++)if(U&(1<<i))cap+=caps[i];if(n>cap){best=S;bsize=n;}}
  if(!best)throw Error("no surplus");
  for(let i=0;i<k;i++){let c=0;for(let j=0;j<t;j++)if((best&(1<<j))&&(adj[j]&(1<<i)))c++;if(c){hallIncidenceChecks++;if(c<=caps[i])throw Error("Hall low incidence");}}
 }
 }caprec(0);
}
console.log(JSON.stringify({PASS:true,positiveProfiles,positiveChecks,gatedChecks,maxPositiveSize,hallGraphs,hallCapacityCases,hallIncidenceChecks}));
