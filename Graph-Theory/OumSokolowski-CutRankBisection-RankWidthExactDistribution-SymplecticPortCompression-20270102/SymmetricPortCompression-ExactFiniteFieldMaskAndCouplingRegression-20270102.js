// Standalone deterministic GF(p) regression for port compression and symmetric masks.
let seed=20270102;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let p=2;const mod=x=>((x%p)+p)%p, M=(r,c,f=(i,j)=>0)=>Array.from({length:r},(_,i)=>Array.from({length:c},(_,j)=>mod(f(i,j)))), tr=(A,c=A[0]?.length??0)=>M(c,A.length,(i,j)=>A[j][i]), mul=(A,B,c=B[0]?.length??0)=>M(A.length,c,(i,j)=>A[i].reduce((s,x,k)=>s+x*B[k][j],0)), inv=x=>{for(let y=1;y<p;y++)if(mod(x*y)===1)return y;throw Error("inverse")}, I=n=>M(n,n,(i,j)=>+(i===j));
function rref(A,n=A[0]?.length??0){let R=A.map(x=>x.slice()),piv=[];for(let j=0;j<n;j++){let i=R.findIndex((a,k)=>k>=piv.length&&a[j]);if(i<0)continue;let k=piv.length;[R[k],R[i]]=[R[i],R[k]];let a=inv(R[k][j]);R[k]=R[k].map(x=>mod(x*a));for(let l=0;l<R.length;l++)if(l!==k){let b=R[l][j];if(b)R[l]=R[l].map((x,c)=>mod(x-b*R[k][c]));}piv.push(j);}return {R,piv}}
let rank=(A,n)=>rref(A,n).piv.length;
function ker(A,n){let {R,piv}=rref(A,n);return Array.from({length:n},(_,j)=>j).filter(j=>!piv.includes(j)).map(j=>{let v=Array(n).fill(0);v[j]=1;piv.forEach((i,k)=>v[i]=mod(-R[k][j]));return v})}
function complement(base,span,n){let b=base.slice(),add=[];for(let v of span){if(rank(b.concat([v]),n)>b.length){b.push(v);add.push(v)}}return add}
function restrict(B,P,R,n){return {B:mul(mul(R,B,n),tr(R,n),R.length),P:mul(P,tr(R,n),R.length),n:R.length}}
function compress(B,P,n){let W=ker(P,n), bw=restrict(B,P,W,n).B, rw=ker(bw,W.length), R=mul(rw,W,n), W1=complement(R,W,n);let E=ker(mul(W1,B,n),n), BE=mul(R,B,n), ER=mul(BE,tr(E,n),E.length), z=ker(tr(ER,E.length),R.length), Z=mul(z,R,n), Q=complement(Z,E,n);let o=restrict(B,P,Q,n);
 if(o.n>2*P.length||rank(B,n)!==W1.length+rank(o.B,o.n))throw Error("compress");return {...o,d:W1.length}}
function block(B1,B2,A,n1,n2){return M(n1+n2,n1+n2,(i,j)=>i<n1?(j<n1?B1[i][j]:A[i][j-n1]):(j<n1?A[j][i-n1]:B2[i-n1][j-n1]))}
let trials=0,aug=0,seq=0;
for(p of [2,3,5])for(let t=0;t<500;t++){let n=rand(11),r=rand(6),u=rand(8),s=rand(5);let B=M(n,n,(i,j)=>rand(p));B=B.map((a,i)=>a.map((x,j)=>j>=i?x:B[j][i]));let P=M(r,n,()=>rand(p)),F=M(r,u,()=>rand(p)),D=M(u,u,()=>rand(p));D=D.map((a,i)=>a.map((x,j)=>j>=i?x:D[j][i]));let a=compress(B,P,n);trials++;let X=mul(tr(P,n),F,u),Y=mul(tr(a.P,a.n),F,u), pre=block(B,D,X,n,u), post=block(a.B,D,Y,a.n,u);if(rank(pre,n+u)!==a.d+rank(post,a.n+u))throw Error("coupling");aug++;
 let Q=M(s,r+u,()=>rand(p)), fullP=M(r+u,n+u,(i,j)=>i<r?(j<n?P[i][j]:0):(j<n?0:+(i-r===j-n))), shortP=M(r+u,a.n+u,(i,j)=>i<r?(j<a.n?a.P[i][j]:0):(j<a.n?0:+(i-r===j-a.n))), b=compress(post,mul(Q,shortP,a.n+u),a.n+u), G=M(s,3,()=>rand(p)),E=M(3,3,()=>rand(p));E=E.map((a,i)=>a.map((x,j)=>j>=i?x:E[j][i]));let Z=mul(tr(mul(Q,fullP,n+u),n+u),G,3),R=mul(tr(b.P,b.n),G,3);
 if(rank(block(pre,E,Z,n+u,3),n+u+3)!==a.d+b.d+rank(block(b.B,E,R,b.n,3),b.n+3))throw Error("nested");seq++;
}
console.log("PASS",trials,aug,seq);
