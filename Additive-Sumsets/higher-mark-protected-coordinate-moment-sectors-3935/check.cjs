"use strict";
const guard=(x)=>{if(!x)throw Error("guard");};
const count=(m)=>{let z=0;for(;m;m&=m-1)z++;return z;};
let pairs=0, choices=0, ranks=0, shells=0;
for(let d=5;d<=9;d++){
 const k=d+2, all=(1<<k)-1;
 for(let J=1;J<all;J++){
  const a=count(J), b=k-a;if(a<2||b<2)continue;
  const h1=Math.max(d-b,0)+Math.max(d-a,0);
  const h2=Math.max(d-1-b,0)+Math.max(d-1-a,0);
  guard(h1>=d-2&&h2>=d-4); pairs++;
 }
 for(let fine=0;fine<=all;fine++)if(count(fine)===d-4)
  for(let coarse=0;coarse<=all;coarse++)if(count(coarse)===d-2){guard(count(coarse&~fine)>=2);choices++;}
 // Exact corner test for the shell exponent on 0<=log T<=log S<=log R.
 // Scale q by 1400, below both d/2 and 3.
 for(let q=1;q<Math.min(d*700,4200);q+=7)
 for(const [s,t] of [[0,0],[1,0],[1,1]]){
  guard((2*q-1400*d)*(1+s)+((d-4)*q-1400*d)*t<0);shells++;
 }
 const w=Array.from({length:k},(_,i)=>BigInt(i*(i+1)));
 const cols=Array.from({length:d},(_,i)=>Array.from({length:k},(_,j)=>j===0?w[i+1]-w[k-1]:j===i+1?w[k-1]:j===k-1?-w[i+1]:0n));
 const rank=(M)=>{M=M.map(r=>r.slice());let r=0;for(let j=0;j<M[0].length&&r<M.length;j++){let p=M.findIndex((v,i)=>i>=r&&v[j]!==0n);if(p<0)continue;[M[p],M[r]]=[M[r],M[p]];for(let i=r+1;i<M.length;i++)if(M[i][j]){const a=M[i][j],b=M[r][j];for(let t=j;t<M[i].length;t++)M[i][t]=b*M[i][t]-a*M[r][t];}r++;}return r;};
 for(let mask=1;mask<=all;mask++)if(count(mask)===d-1||count(mask)===d-2){
 const row=Array.from({length:k},(_,j)=>j).filter(j=>mask&(1<<j)).map(j=>cols.map(c=>c[j]));
 guard(rank(row)===row.length); ranks++;
 }
}
console.log({pairs,choices,ranks,shells});