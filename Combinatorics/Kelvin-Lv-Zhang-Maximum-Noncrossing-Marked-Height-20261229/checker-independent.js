// Independent exact strip-state DP vs continuant expansion; run Node or V8.
const N=30;
const conv=(a,b)=>{let c=Array(N+1).fill(0n);for(let i=0;i<=N;i++)for(let j=0;j<=N-i;j++)c[i+j]+=(a[i]??0n)*(b[j]??0n);return c};
let fs=[[1n],[1n]];
for(let j=2;j<=N+1;j++){let c=Array(j+1).fill(0n);for(let i=0;i<c.length;i++)c[i]=(fs[j-1][i]??0n)-(i?fs[j-2][i-1]??0n:0n);fs.push(c)}
let counts=0,total=Array(N+1).fill(0n);total[0]=1n;
for(let h=1;h<=N;h++){
 let A=Array.from({length:h+1},()=>Array(h+1).fill(0n));A[0][0]=1n;let nums=[0n];
 for(let t=1;t<=2*N;t++){let B=Array.from({length:h+1},()=>Array(h+1).fill(0n));
 for(let l=0;l<=h;l++)for(let m=0;m<=h;m++){let a=A[l][m];if(l>0)B[l-1][m]+=a;if(l<h){B[l+1][m]+=a;if(m===l)B[l+1][m+1]+=a}}
 A=B;if(t%2===0)nums.push(A[0][h])}
 let num=[1n],den=[1n];for(let r=0;r<h;r++)num=conv(num,conv(fs[r],fs[h-r]));for(let r=0;r<h+1;r++)den=conv(den,fs[h+1]);
 let a=[];for(let n=0;n<=N-h;n++){let v=num[n];for(let j=1;j<=n;j++)v-=den[j]*a[n-j];a.push(v);if(v!==nums[n+h])throw Error("coefficient mismatch");total[n+h]+=v;counts++}
}
console.log(JSON.stringify({counts,first:total.slice(0,12).map(String),last:String(total[N])}));
// output {"counts":465,"first":["1","1","3","9","31","116","452","1806","7359","30473","127831","541765"],"last":"915187099473494646"}

