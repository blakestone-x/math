// Exact small rational/integer witnesses for Schur fiber and rank thresholds.
function assert(x,s){if(!x)throw Error(s)}
function trans(A){return A[0].map((_,i)=>A.map(r=>r[i]))}
function mul(A,B){return A.map(r=>B[0].map((_,j)=>r.reduce((s,x,k)=>s+x*B[k][j],0)))}
function add(A,B){return A.map((r,i)=>r.map((x,j)=>x+B[i][j]))}
function ident(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1:0))}
function det(A){if(!A.length)return 1;if(A.length===1)return A[0][0];return A[0].reduce((s,x,j)=>s+(-1)**j*x*det(A.slice(1).map(r=>r.filter((_,k)=>k!==j))),0)}
// Hermitian PSD of real I+iK iff realification [[I,-K],[K,I]] PSD.
// Exact all principal minors on dimensions <=5 using recursive determinant too slow;
// instead use equivalence I+K^2 PSD (real symmetric) and all its principal minors.
function psd(A){let n=A.length;for(let mask=1;mask<(1<<n);mask++){let S=Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);if(det(S.map(i=>S.map(j=>A[i][j])))<0)return false}return true}
function schur(L,u){let N=L.length;if(u===5){if(!L[0].every(x=>x===0))return false;L=L.slice(1).map(r=>r.slice(1));N=L.length;return psd(add(ident(N).map(r=>r.map(x=>25*x)),mul(L,L)))}if(u===0)return psd(add(ident(N).map(r=>r.map(x=>25*x)),mul(L,L)));let A=L.map((r,i)=>r.map((x,j)=>x*((i===0||j===0)?5:4)));return psd(add(ident(N).map(r=>r.map(x=>400*x)),mul(A,A)))}
let checked=0,nonUnique=0,saturated=0;
// K scaled by D=5; u can be 0, (3/5,0,...), saturated (1,0,...).
for(let r=1;r<=5;r++)for(let u of [0,3,5]){
 if(r===1&&u)continue;
 const n=r-1;let entries=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)entries.push([i,j]);
 function rec(idx,L){if(idx<entries.length){let [i,j]=entries[idx];for(let x=-5;x<=5;x++){L[i][j]=x;L[j][i]=-x;rec(idx+1,L)}return}
 const K=Array.from({length:r},()=>Array(r).fill(0));if(n){K[0][1]=-u;K[1][0]=u;for(let i=0;i<n;i++)for(let j=0;j<n;j++)K[i+1][j+1]=L[i][j]}
 const valid=psd(add(ident(r).map(r=>r.map(x=>25*x)),mul(K,K)));assert(valid===schur(L,u),'exact Schur equivalence');
 // For saturated u=5, Schur D first coordinate zero: all couplings L1j must vanish.
 if(u===5&&valid){assert(L[0].every(x=>x===0),'saturated support');saturated++}
 // When r<=2 all L absent. When r=3 saturated, valid iff zero L.
 if(r===3&&u===5&&valid)assert(L[0][1]===0,'rank1 uniqueness');
 checked++;if(valid&&L.some(row=>row.some(x=>x)))nonUnique++;
 }
 // exhaustive r<=4; r5 test sparse L by one entry each to avoid 11^6.
 if(r<=4)rec(0,Array.from({length:n},()=>Array(n).fill(0)));
 else {for(let [i,j] of entries)for(let v=-5;v<=5;v++){let L=Array.from({length:n},()=>Array(n).fill(0));L[i][j]=v;L[j][i]=-v;const K=Array.from({length:r},()=>Array(r).fill(0));K[0][1]=-u;K[1][0]=u;for(let ii=0;ii<n;ii++)for(let jj=0;jj<n;jj++)K[ii+1][jj+1]=L[ii][jj];let valid=psd(add(ident(r).map(row=>row.map(x=>25*x)),mul(K,K)));assert(valid===schur(L,u),'exact Schur equivalence sparse');if(u===5&&valid){assert(L[0].every(x=>x===0),'saturated');saturated++}if(valid&&v)nonUnique++;checked++}}
}
console.log({checked,nonUnique,saturated});
