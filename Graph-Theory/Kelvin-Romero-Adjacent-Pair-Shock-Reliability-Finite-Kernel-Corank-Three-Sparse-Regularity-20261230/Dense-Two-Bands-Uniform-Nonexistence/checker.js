let checks=0,graphs=0,leafChoices=0;const g=(t,G)=>t*(2*G-t-1)/2;
for(let n=6;n<=200;n++){
 for(let band of [2,3]){if(band===3&&n<8)continue;
 let d=n-band,min=n-band-1,target=(n*n-5*n+(band===2?4:-2))/2;
 // all capped concave distributions of n-2 among n identical vertices using integer DP
 let dp=Array(n-1).fill(Infinity);dp[0]=0;for(let i=0;i<n;i++){let e=Array(n-1).fill(Infinity);for(let a=0;a<=n-2;a++)if(dp[a]<Infinity)for(let t=0;t<=min&&a+t<=n-2;t++)e[a+t]=Math.min(e[a+t],dp[a]+g(t,min));dp=e}
 if(dp[n-2]!==target)throw Error("pack "+[n,band,dp[n-2],target]);checks++;
 let sat=g(n-2,n-2);if(sat<target)throw Error("sat");
 if(band===3&&g(n-3,n-3)+g(1,n-4)<target)throw Error("one high");
 // test every admissible missing edge count and explicitly build complement leaf deletions, tree.
 let f0=band===2?3:Math.floor(n/2)+1,f1=band===2?Math.floor(n/2):n;
 for(let f=f0;f<=f1;f++){
 let del=new Set(),T=new Set(),key=(i,j)=>i<j?i*n+j:j*n+i;
 let va=band===2?[2,3]:[2,3,4],bd=band===2?[4]:[5,6];
 for(let a of va)del.add(key(0,a));for(let a of bd)del.add(key(1,a));
 for(let i=2;i<n&&del.size<f;i++)for(let j=i+1;j<n&&del.size<f;j++)del.add(key(i,j));
 if(del.size!==f)throw Error("capacity");
 T.add(key(0,1));for(let i=2;i<n;i++)T.add(key(va.includes(i)?1:0,i));
 if([...T].some(e=>del.has(e))||T.size!==n-1)throw Error("tree");
 let deg=Array(n).fill(n-1),td=Array(n).fill(0);for(let e of del){deg[e/n|0]--;deg[e%n]--;}for(let e of T){td[e/n|0]++;td[e%n]++;}
 let cost=td.reduce((r,t,i)=>r+g(t-1,deg[i]-1),0);if(cost!==target-(band===2?1:2))throw Error("cost "+[n,band,f,cost,target]);graphs++;
 }}
}
console.log({checks,graphs});