function check(d){
 const c=2*d,N=d+1,mod=(x,n)=>(x%n+n)%n,us=Array.from({length:c},(_,u)=>u).filter(u=>mod(4*u-d-2,c)===0);let intervalCases=0,sharp=0;
 for(let u of us){
  for(let M=4;M<=N;M++){let R=N-M,S=new Set();for(let i=0;i<=M;i++)for(let j=0;j<=M;j++)for(let s=0;s<=R;s++)S.add(mod((i-j)*u+j+s,c)+c*mod(i-j,4));if(S.size!==4*c)throw Error("index2 coverage");intervalCases++;}
  let Q=new Set([0]),zeroBlocks=[];for(let i=0;i<=N;i++)for(let j=0;j<=N;j++){if(!i&&!j)continue;let x=mod((i-j)*u+j,c),z=mod(i-j,4);Q.add(x+c*z);if(z===0&&x%d===0){if(x!==d||i+j<2*d)throw Error("sharp fixture zero condition");zeroBlocks.push([i,j]);}}
  if(zeroBlocks.length!==1||zeroBlocks[0][0]!==d||zeroBlocks[0][1]!==d||Q.size!==4*c)throw Error("sharp fixture mismatch");sharp++;
 }return {d,c,coefficientSolutions:us.length,intervalCases,sharpExamples:sharp};
}
const results=[6,10,14,18,22,26,30].map(check);
console.log(JSON.stringify(results,null,2));
