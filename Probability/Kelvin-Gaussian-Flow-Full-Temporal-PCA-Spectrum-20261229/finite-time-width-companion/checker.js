// Exact real derivative bounds by rational parameterization. Node >=18.
let total=0,mid=0,late=0;const N=200n;
for(let B=0n;B<=N;B++)for(let F=1n;F<=N;F++){
  let T2=(N-B)*F*N+B*F*F, tden=N*N*N;
  let derivnum=F*(N-F),derivden=(N-B)*N+2n*B*F;
  if(derivnum>derivden)throw Error("global");
  if(T2*9n>=tden&&T2*9n<=4n*tden){mid++;if(54n*derivnum<derivden)throw Error("mid");}
  if(T2*216n*216n>=tden*215n*215n){late++;if(108n*derivnum>derivden)throw Error("late");}
  total++;
}
console.log({total,mid,late}); // 40200, 14598, 372

