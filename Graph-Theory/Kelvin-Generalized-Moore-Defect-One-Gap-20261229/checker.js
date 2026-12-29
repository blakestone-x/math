const assert=x=>{if(!x)throw Error("failure")};
let configurations=0,regular=0,comparisons=0,concentrated=0,t1=0,t2=0,bzero=0;
function test(C,B){
 let p=C.length,n=2*p,k=C[0].reduce((a,b)=>a+b,0);configurations++;if(k<2||k===n-1||C.some(r=>r.reduce((a,b)=>a+b,0)!==k))return;regular++;
 let A=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<p;i++)for(let j=0;j<p;j++){if(C[i][j]===2)for(let a=0;a<2;a++)for(let b=0;b<2;b++)A[2*i+a][2*j+b]=1;else if(C[i][j]===1)for(let a=0;a<2;a++)A[2*i+a][2*j+(B[i][j]===1?a:1-a)]=1}
 let square=M=>M.map((r,i)=>r.map((_,j)=>r.reduce((a,b,h)=>a+b*M[h][j],0)));
 let A2=square(A),C2=square(C),B2=square(B);
 for(let s=1;s<=k;s++){let t=k*(k-1)-s*(n-1-k);if(t<=0)continue;comparisons++;
 let direct=true,quo=true;
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){let D=A2[i][j]+s*A[i][j]-(i===j?k-s:0)-s;if(D!==(j===(i^1)?t:0))direct=false}
 for(let i=0;i<p;i++)for(let j=0;j<p;j++){if(C2[i][j]+s*C[i][j]!==((i===j?k-s+t:0)+2*s))quo=false;if(B2[i][j]+s*B[i][j]!==(i===j?k-s-t:0))quo=false}
 assert(direct===quo);
 if(direct){concentrated++;assert((s+t)%2===0&&k>=s+t);assert(t>=k*k-4*k-1||k<=t*t+1);if(t===1){t1++;assert(n===4&&k===2&&s===1)}if(t===2){t2++;assert(n===10&&k===4&&s===2)}if(B.every(r=>r.every(x=>x===0))){bzero++;assert(k===s+t);if(p>2)assert(s%2===0)}}
 }
}
for(let p=2;p<=5;p++){
 let pairs=[];for(let i=0;i<p;i++)for(let j=i+1;j<p;j++)pairs.push([i,j]);
 const C=Array.from({length:p},()=>Array(p).fill(0)),B=C.map(r=>r.slice());
 function dfs(h){if(h===pairs.length){test(C,B);return}let [i,j]=pairs[h];for(let w=0;w<4;w++){C[i][j]=C[j][i]=w===3?2:w?1:0;B[i][j]=B[j][i]=w===1?1:w===2?-1:0;dfs(h+1)}}dfs(0)
}
// Petersen base independent-pair blowup, test exact signed quotient and t4.
let pairs=[];for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)pairs.push([i,j]);let P=pairs.map(a=>pairs.map(b=>a.every(x=>!b.includes(x))?2:0));test(P,P.map(r=>r.map(()=>0)));
console.log({configurations,regular,comparisons,concentrated,t1,t2,bzero});
