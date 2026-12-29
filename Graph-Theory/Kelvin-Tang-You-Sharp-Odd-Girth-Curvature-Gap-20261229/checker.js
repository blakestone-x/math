// Exact Farey-chain diagnostic. Node.js, no dependencies.
// All products <= 80^3, well below Number.MAX_SAFE_INTEGER.
let totalF=0,totalPairs=0,failures=0;
function gcd(a,b) {return b ? gcd(b,a%b) : a;}
for (let D=2; D<=80; D++) {
  let f=[];
  for (let b=1;b<=D;b++) for(let a=0;a<=b;a++)
    if(gcd(a,b)===1) f.push([a,b]);
  f.sort((x,y)=>x[0]*y[1]-y[0]*x[1]);
  totalF+=f.length;
  let best=Array(f.length).fill(-Infinity), ways=Array(f.length).fill(0);
  best[0]=0; ways[0]=1;
  for(let i=1;i<f.length;i++) for(let j=0;j<i;j++) {
    totalPairs++;
    const [a,b]=f[i],[c,d]=f[j];
    if((a*d-c*b)*(D+1)<=b*d)continue;
    if(best[j]+1>best[i]){best[i]=best[j]+1;ways[i]=ways[j];}
    else if(best[j]+1===best[i]) ways[i]=Math.min(2,ways[i]+ways[j]);
  }
  if(best.at(-1)!==D || ways.at(-1)!==1) failures++;
}
console.log({dimensions:79,fractions:totalF,pairComparisons:totalPairs,failures});
if(totalF!==53935 || totalPairs!==32251916 || failures)throw Error("Unexpected result");
