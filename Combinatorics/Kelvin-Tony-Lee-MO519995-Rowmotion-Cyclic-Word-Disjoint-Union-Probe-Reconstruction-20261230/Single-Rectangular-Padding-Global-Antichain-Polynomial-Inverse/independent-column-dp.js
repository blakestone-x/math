'use strict';
// Independent DP on last selected cell, with columns scanned from right to left.
// State B[r][j] counts j-antichains whose last (leftmost) occupied row is <=r.
function choose(n,k){if(k<0||BigInt(k)>n)return 0n;let z=1n;for(let i=1;i<=k;i++)z=z*(n-BigInt(i-1))/BigInt(i);return z}
function* parts(n,b=n){if(n===0){yield [];return;}for(let i=Math.min(n,b);i>0;--i)for(let s of parts(n-i,i))yield [i,...s]}
function count(h){let w=h.length,H=Math.max(0,...h),B=Array.from({length:H+1},()=>Array(w+1).fill(0n)),out=Array(w+1).fill(0n);out[0]=1n;for(let r=0;r<=H;r++)B[r][0]=1n;for(let c=w-1;c>=0;c--){let P=Array(w+1).fill(0n),old=B.map(row=>row.slice());for(let r=1;r<=H;r++){if(r<=h[c]){for(let j=1;j<=w;j++)P[j]+=old[r-1][j-1]}for(let j=1;j<=w;j++)B[r][j]+=P[j]} }return B[H]}
function count2(h){ // literal cell-pair DP scanning columns from left to right, summing strictly larger rows.
let w=h.length,H=Math.max(0,...h),D=Array.from({length:H+2},()=>Array(w+1).fill(0n));for(let r=0;r<=H+1;r++)D[r][0]=1n;
for(let c=0;c<w;c++){let s=Array(w+1).fill(0n),old=D.map(row=>row.slice());for(let r=H;r>=1;r--){if(r<=h[c])for(let j=1;j<=w;j++)s[j]+=old[r+1][j-1];for(let j=1;j<=w;j++)D[r][j]+=s[j]}}
return D[1]}
function hist(S,N){return Array.from({length:N},(_,i)=>S.filter(x=>x>i).length)}
function observed(h,N,p){let H=Array(N+1).fill(0n);for(let r=0;r<=N;r++)H[r]=choose(p,r)*choose(BigInt(N),r);let old=[1n];for(let c=1;c<=N;c++){let F=count(h.slice(0,c));for(let j=1;j<=c;j++){let a=F[j]-(old[j]||0n);for(let l=0;l<=N-c;l++)if(j+l<=N)H[j+l]+=a*choose(p,l)*choose(BigInt(N-c),l)}old=F}return H}
function recover(H,N,p){let hs=[];for(let c=1;c<=N;c++){let r=N-c+1;let rem=H[r]-choose(p,r)*choose(BigInt(N),r),old=[1n];for(let t=1;t<c;t++){let F=count2(hs.slice(0,t));for(let j=1;j<=Math.min(r,t);j++)rem-=(F[j]-(old[j]||0n))*choose(p,r-j)*choose(BigInt(N-t),r-j);old=F}let B=choose(p,r-1),hh=rem/B;if(rem<0n||rem-hh*B>=B)throw Error('residue');hs.push(Number(hh))}return hs}
let instances=0,heights=0,direct=0,dpComparisons=0;for(let N=1;N<=16;N++){let p=BigInt(N)+3n*BigInt(N)**4n;for(let n=0;n<=N;n++)for(let S of parts(n)){let h=hist(S,N),F=count(h),G=count2(h);if(F.some((x,j)=>x!==G[j]))throw Error('DP mismatch');dpComparisons++;let H=observed(h,N,p),g=recover(H,N,p);if(g.join()!=h.join())throw Error('recover '+N+' '+S);instances++;heights+=N;if(N<=5){let D=count(h.map(x=>x+Number(p)));if(D.some((x,j)=>x!==H[j]))throw Error('actual padded DP');direct++}}}console.log(JSON.stringify({instances,heights,dpComparisons,direct}));