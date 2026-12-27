// Pimanov canonical voxel MAC exact integer stencil and modular rank checks
const prime=1000003;
const mod=x=>((x%prime)+prime)%prime;
function power(a,b){let r=1;for(;b;b=Math.floor(b/2),a=mod(a*a))if(b%2)r=mod(r*a);return r}
function rank(M){M=M.map(r=>r.map(mod));let m=M.length,n=m?M[0].length:0,k=0;for(let i=0;i<n&&k<m;i++){let p=k;while(p<m&&!M[p][i])p++;if(p===m)continue;[M[p],M[k]]=[M[k],M[p]];let z=power(M[k][i],prime-2);for(let j=i;j<n;j++)M[k][j]=mod(M[k][j]*z);for(let l=k+1;l<m;l++)if(M[l][i]){let f=M[l][i];for(let j=i;j<n;j++)M[l][j]=mod(M[l][j]-f*M[k][j]);}k++;}return k}
function check(n,d,solid,dir=true){
 let size=n**d,shift=(v,k,s)=>{let a=n**k,r=Math.floor(v/a)%n;return v+(((r+s+n)%n)-r)*a},fluid=v=>!solid.has(v);
 let verts=Array.from({length:size},(_,i)=>i).filter(fluid),vi=new Map(verts.map((v,i)=>[v,i])),edge=[],ei=new Map();
 for(let v of verts)for(let i=0;i<d;i++)if(fluid(shift(v,i,1))){ei.set(v*d+i,edge.length);edge.push([v,i])}
 let V=verts.length,E=edge.length,A=Array.from({length:E},()=>Array(E).fill(0)),B=Array.from({length:V},()=>Array(E).fill(0)),C=[],pen=Array(E).fill(0);
 for(let e=0;e<E;e++){let [v,i]=edge[e],u=shift(v,i,1);B[vi.get(v)][e]=-1;B[vi.get(u)][e]=1;for(let j=0;j<d;j++)for(let s of [-1,1]){
  let v2=shift(v,j,s),e2=ei.get(v2*d+i);
  if(e2!==undefined){A[e][e]++;A[e][e2]--;}
  else if(j===i||fluid(v2)||fluid(shift(u,j,s)))A[e][e]++;
  else if(dir){A[e][e]+=2;pen[e]++;}
 }}
 for(let v=0;v<size;v++)for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){
  let a=shift(v,i,1),b=shift(v,j,1),c=shift(a,j,1);
  if([v,a,b,c].filter(fluid).length<3)continue;
  let row=Array(E).fill(0);for(let [q,s] of [[v*d+i,1],[a*d+j,1],[b*d+i,-1],[v*d+j,-1]])if(ei.has(q))row[ei.get(q)]=s;C.push(row)
 }
 let Q=Array.from({length:E},(_,i)=>Array.from({length:E},(_,j)=>C.reduce((z,r)=>z+r[i]*r[j],0)+(i===j?2*pen[i]:0)));
 for(let i=0;i<E;i++)for(let j=0;j<E;j++)if(A[i][j]!==Q[i][j]+B.reduce((z,r)=>z+r[i]*r[j],0))throw new Error("factorization");
 if(rank(A)!==E)return {singular:true,V,E};
 let M=[...A.map((r,i)=>r.concat(B.map(q=>-q[i]))),...B.map((r,i)=>r.concat(Array.from({length:V},(_,j)=>i===j?-1:0)))];
 let nonunit=rank(M)-E,pred=V-E+rank(Q);if(nonunit!==pred)throw new Error("rank discrepancy");
 return {V,E,nonunit,pred};
}
function run(){let seed=1234567;const rnd=()=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)/2**32);
 let cases=0;for(let d of [2,3])for(let k=0;k<60;k++){let n=d===2?5:4,solid=new Set();for(let i=0;i<n**d;i++)if(rnd()<.25)solid.add(i);if(!solid.size||solid.size===n**d)continue;let r=check(n,d,solid,true);if(r.singular)throw Error("no-slip singular");cases++}
 let square=[];for(let n of [6,7,8])for(let k of [1,2,3]){if(k>n-3)continue;let solid=new Set();for(let i=1;i<=k;i++)for(let j=1;j<=k;j++)solid.add(i+n*j);let D=check(n,2,solid,true),N=check(n,2,solid,false);if(D.nonunit!==(k===1?2:4*k-2)||N.nonunit!==(k===1?2:3))throw Error("square mismatch");square.push({n,k,D:D.nonunit,N:N.nonunit})}
 return {randomCases:cases,square};
}
console.log(JSON.stringify(run()));