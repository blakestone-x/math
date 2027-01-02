
let cases=0, checks=0, bad=[];
for(let n=1;n<=12;n++){
 let choices=[];
 for(let a=1;a<=n;a++)for(let d=1;a*d<=n;d++)choices.push([a,d]);
 function visit(rem,start,blocks){
  if(rem===0){
   cases++; let r=0,m=0,diag=0;
   for(let [a,d] of blocks){if(a%2){r+=d*d;diag+=d}else m+=d*d}
   let N=n*n,C=N-r-2*m;if(C<0||C%2)return bad.push({n,blocks,C});
   for(let e=1;e<=4;e++){
    let dp=Array(N+1).fill(Infinity);dp[0]=0;
    function add(opts){let q=Array(N+1).fill(Infinity);for(let j=0;j<=N;j++)if(Number.isFinite(dp[j]))for(let [sz,c] of opts)if(j+sz<=N)q[j+sz]=Math.min(q[j+sz],dp[j]+c);dp=q}
    for(let i=0;i<diag;i++)add([[0,0],[1,0]]);
    for(let i=0;i<(r-diag)/2;i++)add([[0,0],[2,0]]);
    for(let i=0;i<m;i++)add(i===0?[[0,0],[1,2*e],[2,2*e]]:[[0,0],[2,2*e]]);
    for(let i=0;i<C/2;i++)add([[0,0],[2,4*e]]);
    for(let k=1;k<=N;k++){
     checks++;let x=k-r;
     let M=e*Math.min(Math.max(x,0),2*m)+2*e*Math.max(0,x-2*m);
     let want=M+(x>0&&x%2===1?(x<=2*m?e:2*e):0);
     if(dp[k]!==want)bad.push({n,blocks,e,k,r,m,dp:dp[k],want});
    }
   }
   return;
  }
  for(let i=start;i<choices.length;i++){
   let [a,d]=choices[i];if(a*d<=rem)visit(rem-a*d,i,[...blocks,[a,d]]);
  }
 }
 visit(n,0,[]);
}
console.log({cases,checks,badCount:bad.length});

