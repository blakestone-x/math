'use strict';
// Arithmetic audit only. Unbounded statements are proved analytically in the manuscript.
const g=a=>Math.ceil(5*(a+1)/19),raw=a=>Math.max(Math.ceil(5*a/19),Math.ceil((a+1)/4));
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const small=[];
for(let a=3;a<=23;a++)if(g(a)>raw(a)){
 const feasible=[];
 for(let n=1;2*n<=a+1;n++){
  const m=4*n-a-1;
  if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))feasible.push([n,m]);
 }
 small.push([a,g(a),feasible]);
}
const smallExpected=[[3,2,[[1,0]]],[7,3,[]],[11,4,[[4,4]]],[15,5,[[5,4],[6,8],[7,12],[8,16]]],[19,6,[[7,8],[8,12],[9,16],[10,20]]],[22,7,[[8,9],[9,13],[10,17],[11,21]]]];
if(!eq(small,smallExpected))throw Error(JSON.stringify(small));
console.log('small',JSON.stringify(small));

const changes=[[3,1],[11,3],[10,3]];
for(const [x,s] of changes)for(let r=0;r<19;r++){
 const a=38+r+x;
 if(g(a)-g(a-x)>s)throw Error([x,s,a]);
}
console.log('ceiling-shifts',JSON.stringify(changes),'19 residues each');

const N=84,R=43;
const U=-999,C=Array.from({length:N+1},()=>Array(R+1).fill(U)),B=C.map(row=>row.slice());
const missed=[];
for(let n=0;n<=N;n++){
 B[n][0]=C[n][0]=0;
 for(let r=1;r<=R;r++){
  const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
  if(n>=min){
   const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
   C[n][r]=Math.max(basic,n>=4&&r>=3&&B[n-4][r-2]>=0?1+B[n-4][r-2]:U);
  }
  if(n)C[n][r]=Math.max(C[n][r],C[n-1][r]);
  B[n][r]=C[n][r];
  for(let j=1;j<r;j++)for(let v=4;v<=n-4;v++)
   if(C[v][j]>=0&&B[n-v][r-j]>=0)B[n][r]=Math.max(B[n][r],C[v][j]+B[n-v][r-j]);
  if(19*B[n][r]>4*n+5*r)throw Error(['weak',n,r,C[n][r],B[n][r]]);
  if(C[n][r]>=0&&19*C[n][r]>4*n+5*r-5)missed.push([n,r,3*n-r]);
 }
}
const missedExpected=[[4,1,11],[6,3,15],[8,5,19],[9,5,22]];
if(!eq(missed,missedExpected))throw Error(JSON.stringify(missed));
console.log('subcubic',N,R,JSON.stringify(missed));
for(const r of [42,76,78,80,100,166,200,1000]){
 let direct=0;
 while(5*(direct+1+Math.floor((direct+1)/3))<r+56)direct++;
 const transfer=Math.floor((r+55)/5);
 console.log('rank',r,'decorated-direct',direct,'zero-excess-or-transfer',transfer);
}
