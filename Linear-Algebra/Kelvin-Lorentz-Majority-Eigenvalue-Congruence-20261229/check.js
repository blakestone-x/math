// Node.js, no external dependencies. Exact diagonal and integer rank-two fixture checks.
// The analytic proof is independent of these finite diagnostics.
{
let checked=0,yes=0,no=0,bad=[];
for(let b1=1;b1<=16;b1++)for(let b2=1;b2<=16;b2++)for(let b3=1;b3<=16;b3++)for(let neg=0;neg<3;neg++){
 const B=[b1,b2,b3].map((x,i)=>i===neg?-x:x), A=[1,1,-1], roots=[...new Set(B.map((x,i)=>x*A[i]).filter(x=>x>0))];
 let pass=false;
 for(let t of roots){const C=B.map((x,i)=>x-t*A[i]);const pos=C.flatMap((x,i)=>x>0?[i]:[]),negative=C.flatMap((x,i)=>x<0?[i]:[]),rank=pos.length+negative.length;
 if(rank===0){pass=true;break}
 if(rank===1){let i=(pos[0]??negative[0]);if(A[i]<0)pass=true}
 if(rank===2&&pos.length===1&&negative.length===1){let a=C[pos[0]]*A[pos[0]],b=-C[negative[0]]*A[negative[0]];if(a+b<0||a<-t)pass=true}
 }
 let expected=neg!==2||b1===b2&&b2===b3||b3<Math.min(b1,b2)||b3>Math.max(b1,b2);
 if(pass!==expected)bad.push({B,roots,pass,expected});
 checked++;if(pass)yes++;else no++;
}
console.log({checked,yes,no,bad:bad.length});
if(bad.length||checked!==12288||yes!==10688||no!==1600)throw Error("diagonal mismatch");
}
{
let seed=174883921;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}function det(A){let a=A.map(r=>r.slice()),n=a.length,s=1n,prev=1n;for(let k=0;k<n-1;k++){let p=k;while(p<n&&!a[p][k])p++;if(p===n)return 0n;if(p!==k){[a[p],a[k]]=[a[k],a[p]];s=-s}let d=a[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let b=a[i][j]*d-a[i][k]*a[k][j];if(b%prev)throw Error("Bareiss");a[i][j]=b/prev}for(let i=k+1;i<n;i++)a[i][k]=0n;prev=d}return s*a[n-1][n-1]}function dot(p,q){return p.reduce((s,x,i)=>s+x*q[i]*(i===p.length-1?-1n:1n),0n)}function independent(p,q){return p.some((x,i)=>q.some((y,j)=>x*y!==q[i]*p[j]))}let checked=0,pass=0,fail=0,nonattaining=0,unbounded=0,boundary=0,discard=0,failures=0;for(let cse=0;cse<30000;cse++){let n=3+rnd(5),t=BigInt(1+rnd(9)),p=Array.from({length:n},()=>BigInt(rnd(15)-7)),q=Array.from({length:n},()=>BigInt(rnd(15)-7));if(!independent(p,q)){discard++;continue}let B=p.map((x,i)=>p.map((y,j)=>x*y-q[i]*q[j]+(i===j?t*(i===n-1?-1n:1n):0n)));if(det(B)>=0n){discard++;continue}let a=dot(p,p),b=dot(q,q),c=dot(p,q),S=a+b,H=-(a-b+2n*t);let abs=c<0n?-c:c;let expected=S<2n*abs || (H>0n && H*H>S*S-4n*c*c);let aa=S+2n*c,bb=-2n*H,cc=S-2n*c;let actual;if(aa<0n||cc<0n){actual=true;unbounded++}else if(bb>=0n){actual=false}else if(aa===0n){actual=true}else {actual=bb*bb>4n*aa*cc}if((aa===0n||cc===0n)&&aa>=0n&&cc>=0n)nonattaining++;if(aa>=0n&&cc>=0n&&bb<0n&&bb*bb===4n*aa*cc)boundary++;checked++;if(actual)pass++;else fail++;if(expected!==actual)failures++}if(failures!==0||checked!==11170||pass!==8794||fail!==2376)throw Error("rank-two fixture mismatch");console.log({checked,pass,fail,nonattaining,unbounded,boundary,discard,failures,seed});
}
