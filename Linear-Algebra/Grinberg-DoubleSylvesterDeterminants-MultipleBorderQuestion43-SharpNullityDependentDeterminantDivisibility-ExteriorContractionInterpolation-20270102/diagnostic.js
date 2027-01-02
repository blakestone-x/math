// Standalone Node/V8 finite-field diagnostic: raw bordered minors, not the proof formula.
const p=1000003;
const mod=x=>((x%p)+p)%p;
function inv(a){let x=1,e=p-2;while(e){if(e%2)x=mod(x*a);a=mod(a*a);e=Math.floor(e/2)}return x}
function subsets(n,k){let out=[];function f(a,s){if(a.length===k){out.push(a.slice());return}for(let i=s;i<=n-(k-a.length);i++)f([...a,i],i+1)}f([],0);return out}
function det(A){A=A.map(a=>a.map(mod));let d=1;for(let i=0;i<A.length;i++){let j=A.findIndex((a,k)=>k>=i&&a[i]);if(j<0)return 0;if(j!==i){[A[i],A[j]]=[A[j],A[i]];d=mod(-d)}let a=A[i][i],z=inv(a);d=mod(d*a);for(let k=i;k<A.length;k++)A[i][k]=mod(A[i][k]*z);for(let j=i+1;j<A.length;j++){let v=A[j][i];for(let k=i;k<A.length;k++)A[j][k]=mod(A[j][k]-v*A[i][k])}}return d}
function rref(A){A=A.map(a=>a.map(mod));let r=0,pivs=[];for(let c=0;c<A[0].length;c++){let j=A.findIndex((a,i)=>i>=r&&a[c]);if(j<0)continue;[A[r],A[j]]=[A[j],A[r]];let v=inv(A[r][c]);for(let k=c;k<A[0].length;k++)A[r][k]=mod(A[r][k]*v);for(let i=0;i<A.length;i++)if(i!==r){let v=A[i][c];for(let k=c;k<A[0].length;k++)A[i][k]=mod(A[i][k]-v*A[r][k])}pivs.push(c);r++;if(r===A.length)break}return {A,pivs,rank:r}}
function kernel(A){let q=rref(A),n=A[0].length;let basis=[];for(let j=0;j<n;j++)if(!q.pivs.includes(j)){let v=Array(n).fill(0);v[j]=1;for(let i=0;i<q.rank;i++)v[q.pivs[i]]=mod(-q.A[i][j]);basis.push(v)}return basis}
function mul(A,B){return A.map(a=>B[0].map((_,j)=>a.reduce((v,x,i)=>mod(v+x*B[i][j]),0)))}
function T(A){return A[0].map((_,j)=>A.map(a=>a[j]))}
const choose=(n,k)=>subsets(n,k).length;
let cases=0,entries=0,maxSize=0;
for(let n=1;n<=7;n++)for(let k=1;k<=n;k++)for(let h=1;h<=k;h++){
  const m=h+1,size=n+m,idx=subsets(n,k),E=Array.from({length:m},(_,i)=>n+i);
  const B=Array.from({length:size},(_,i)=>Array.from({length:size},(_,j)=>+(i===j&&(i<n||i===n))));
  for(let i=0;i<h;i++)for(let j=0;j<n;j++){let v=1;for(let a=0;a<i;a++)v=mod(v*(j+1));B[n+1+i][j]=v;B[j][n+1+i]=v}
  function minors(M){return idx.map(I=>idx.map(J=>det([...I,...E].map(i=>[...J,...E].map(j=>M[i][j])))))}
  const Bb=minors(B),makeA=t=>Array.from({length:size},(_,i)=>Array.from({length:size},(_,j)=>i<n&&j<n?mod(+(i===j)+(t-1)*inv(n)):+(i===j)));
  const A0=minors(makeA(0)),A1=minors(makeA(1)),A2=minors(makeA(2));
  const W0=A0.map((a,i)=>a.map((x,j)=>mod(x*Bb[i][j]))),W1=A1.map((a,i)=>a.map((x,j)=>mod((x-A0[i][j])*Bb[i][j])));
  for(let i=0;i<idx.length;i++)for(let j=0;j<idx.length;j++){
     if(mod(A2[i][j]*Bb[i][j])!==mod(W0[i][j]+2*W1[i][j]))throw Error("not affine");
     entries++;
  }
  const K=kernel(W0),D=choose(n-k+h-1,h-1);
  if(K.length!==D)throw Error("nullity "+JSON.stringify([n,k,h,K.length,D]));
  const Q=mul(mul(K,W1),T(K));if(rref(Q).rank!==D)throw Error("degenerate derivative "+JSON.stringify([n,k,h]));
  cases++;maxSize=Math.max(maxSize,idx.length);
}
console.log(JSON.stringify({result:"PASS",prime:p,cases,rawMinorEntries:entries,maxMatrixSize:maxSize,checks:"exact forced nullity and nonsingular first derivative on radical"}));
