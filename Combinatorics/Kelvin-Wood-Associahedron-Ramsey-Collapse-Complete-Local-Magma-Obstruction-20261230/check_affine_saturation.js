// Every length-six leaf word over Wood's four affine labels saturates root labels.
function Q(a,b){let a0=a&1,a1=a>>1,b0=b&1,b1=b>>1;return ((a0^a1^b0)&1)|((a1^b0^b1^1)<<1);}
let mul=[];for(let A=0;A<16;A++)for(let B=0;B<16;B++){let m=0;for(let a=0;a<4;a++)if(A>>a&1)for(let b=0;b<4;b++)if(B>>b&1)m|=1<<Q(a,b);mul[16*A+B]=m;}
let report=[];
for(let n=1;n<=6;n++){
 let counts=0;
 for(let k=0;k<4**n;k++){let x=[],z=k;for(let i=0;i<n;i++){x.push(z%4);z=Math.floor(z/4);}
 let dp=Array.from({length:n},()=>Array(n).fill(0));
 for(let i=0;i<n;i++)dp[i][i]=1<<x[i];for(let len=2;len<=n;len++)for(let i=0;i+len<=n;i++){let j=i+len-1,v=0;for(let a=i;a<j;a++)v|=mul[16*dp[i][a]+dp[a+1][j]];dp[i][j]=v;}if(dp[0][n-1]!==15)counts++;}
 report.push({n,words:4**n,unsaturated:counts});
}
if(report.at(-1).unsaturated!==0)throw Error("not saturated");
console.log(JSON.stringify(report));

