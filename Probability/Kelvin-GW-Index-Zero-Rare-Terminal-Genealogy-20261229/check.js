
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(!a)return [0n,1n];if(b<0n){a=-a;b=-b;}let d=gcd(a,b);return [a/d,b/d]}
function plus(a,b){return R(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}
function times(a,b){return R(a[0]*b[0],a[1]*b[1])}
function div(a,b){return R(a[0]*b[1],a[1]*b[0])}
function minus(a,b){return plus(a,[-b[0],b[1]])}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1]}
const N=18;
function kernel(k){let s=Array.from({length:N+1},()=>R(0));s[1]=k;for(let j=2;j<=N;j++)s[j]=times(s[j-1],div(minus(R(j-1),k),R(j)));
 let pp=[Array.from({length:N+1},(_,j)=>R(j===0?1:0))],rows=[];
 for(let i=1;i<=N;i++){let last=pp[i-1],cur=Array.from({length:N+1},()=>R(0));for(let j=i;j<=N;j++)for(let l=1;l<=j;l++)cur[j]=plus(cur[j],times(last[j-l],s[l]));pp.push(cur);}
 for(let j=1;j<=N;j++){rows[j]=Array.from({length:j+1},()=>R(0));for(let i=1;i<=j;i++)rows[j][i]=times(div(R(j,i),k),pp[i][j]);}
 return rows;
}
let ks=[R(1,4),R(1,3),R(1,2),R(2,3),R(3,4),R(4,5),R(1)];let norm=0,semi=0;
for(let k of ks){let A=kernel(k);for(let j=1;j<=N;j++){let sum=R(0);for(let i=1;i<=j;i++){if(A[j][i][0]<0n)throw Error("negative");sum=plus(sum,A[j][i]);}if(!eq(sum,R(1)))throw Error("norm");norm++;}}
for(let k of ks)for(let l of ks){let A=kernel(k),B=kernel(l),C=kernel(times(k,l));for(let j=1;j<=N;j++)for(let i=1;i<=j;i++){let s=R(0);for(let b=i;b<=j;b++)s=plus(s,times(A[j][b],B[b][i]));if(!eq(s,C[j][i]))throw Error("semigroup");semi++;}}
console.log({norm,semi});

