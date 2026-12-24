// Standalone Node/JS finite consistency checker for Huang nearest-predecessor states.
// Positive floating arithmetic, not a formal certificate.
function lambda(z){let l=0;for(let i=0;i<100;i++)l=(z-1)*2**(-l-1);return l}
function qualifies(sign,r,j){return sign===1 ? 2*j<=r : 2*j<r}
function calc(K,N,z,sign){
 const F=Array.from({length:N+1},()=>null),A=new Float64Array(N+1),f=new Float64Array(N+1);f[1]=1;
 for(let r=2;r<=N;r++){let sum=0;for(let j=1;j<r;j++)sum+=(qualifies(sign,r,j)?z:1)*f[j];f[r]=sum/(r-1)}
 if(K===2){F[2]=new Float64Array(2);F[2][1]=1;A[2]=1;
 for(let r=3;r<=N;r++){F[r]=new Float64Array(r);for(let a=1;a<r;a++){let sum=0;for(let j=1;j<r;j++){if(j===a)continue;sum+=(qualifies(sign,r,j)?z:1)*F[Math.max(a,j)][Math.min(a,j)]}let q=sum/(r-2);F[r][a]=q;A[r]+=q}}}
 else if(K===3){F[3]=Array.from({length:3},(_,b)=>new Float64Array(b));F[3][2][1]=1;A[3]=1;
 for(let r=4;r<=N;r++){F[r]=Array.from({length:r},(_,b)=>new Float64Array(b));for(let b=2;b<r;b++)for(let a=1;a<b;a++){let sum=0;for(let j=1;j<r;j++){if(j===a||j===b)continue;let val=j<a?F[b][a][j]:j<b?F[b][j][a]:F[j][b][a];sum+=(qualifies(sign,r,j)?z:1)*val}let q=sum/(r-3);F[r][b][a]=q;A[r]+=q}}}
 else throw Error("checker supports K=2,3");
 const rr=[Math.floor(N/5),Math.floor(N/2),N];let checks=[];
 for(let r of rr){let lo=Infinity,hi=0;if(K===2){for(let a=1;a<r;a++){let q=F[r][a]/(f[r]*f[a]);lo=Math.min(lo,q);hi=Math.max(hi,q)}checks.push([r,lo,hi,F[r][r-1]/r**(K*lambda(z))])}
 else{for(let b=2;b<r;b++)for(let a=1;a<b;a++){let q=F[r][b][a]/(f[r]*f[b]*f[a]);lo=Math.min(lo,q);hi=Math.max(hi,q)}checks.push([r,lo,hi,F[r][r-1][r-2]/r**(K*lambda(z))])}}
 let g=[];for(const t of (K===2?[.16,.08,.04,.02]:[.25,.17,.12,.08])){let sum=0;for(let r=K;r<=N;r++)sum+=A[r]*t**K*(1-t)**(r-K);g.push([t,sum*t**(K*lambda(z))])}
 return {A,checks,g}
}
let out=[];
for(let K of [2,3]){let N=K===2?350:110;let zstar=1+2**(1/(2*K))/K;for(let mult of [.95,1,1.05]){let z=zstar*mult;let plus=calc(K,N,z,1),minus=calc(K,N,z,-1),pgf=[];let fac=1;for(let j=2;j<=2*K;j++)fac*=j;
for(const cutoff of [Math.floor(N/5),Math.floor(N/2),N]){let sum=0;for(let r=K;r<=cutoff;r++)for(let s=K;s<=cutoff;s++){let den=1;for(let j=r+s-2*K+1;j<=r+s+1;j++)den*=j;sum+=plus.A[r]*minus.A[s]*fac/den}pgf.push([cutoff,sum])}
out.push({K,N,zstar,z,lambda:lambda(z),twoKlambda:2*K*lambda(z),plus:{checks:plus.checks,g:plus.g},minus:{checks:minus.checks,g:minus.g},pgf})}}
function combs(n,k,start=1,a=[],out=[]){if(k===0){out.push(a.slice());return out}for(let i=start;i<=n-k+1;i++){a.push(i);combs(n,k-1,i+1,a,out);a.pop()}return out}
function perms(a,fn,i=0){if(i===a.length){fn(a);return}for(let j=i;j<a.length;j++){[a[i],a[j]]=[a[j],a[i]];perms(a,fn,i+1);[a[i],a[j]]=[a[j],a[i]]}}
let checked=0,maxerr=0,fail=[];
for(let K of [1,2,3])for(let sign of [1,-1]){let memo=new Map,z=1.5;
function rec(S){const key=S.join(",");if(memo.has(key))return memo.get(key);const R=S.at(-1);if(R===K)return 1;let sum=0;for(let j=1;j<R;j++)if(!S.includes(j)){let B=S.slice(0,-1).concat(j).sort((a,b)=>a-b);sum+=(qualifies(sign,R,j)?z:1)*rec(B)}let y=sum/(R-K);memo.set(key,y);return y}
for(let R=K;R<=8;R++)for(let A of combs(R-1,K-1)){let S=A.concat(R),missing=[];for(let j=1;j<R;j++)if(!S.includes(j))missing.push(j);let sum=0,count=0;perms(missing,order=>{let earlier=new Set(S),c=0;for(let j of order){let competitors=0;for(let k of earlier){if(k<= (sign===1?2*j-1:2*j))competitors++}if(competitors<K)c++;earlier.add(j)}sum+=z**c;count++});let d=Math.abs(sum/count-rec(S));checked++;maxerr=Math.max(maxerr,d);if(d>1e-10)fail.push({K,sign,S,d})}}
console.log(JSON.stringify({brute:{checked,maxerr,fail},out},null,2));
