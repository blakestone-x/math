let near=0,eq=0,graphCount=0,checks=0,regularStab=0;
function pc(x){let c=0;while(x){x&=x-1;c++}return c}
function test(adj,n){let ds=adj.map(pc),d=Math.max(...ds),l=Math.min(...ds);if(d-l>1)return;near++;let N=1<<n,dp=new Uint16Array(N);for(let i=0;i<n;i++)dp[1<<i]=1<<i;for(let s=1;s<N;s++){if((s&(s-1))===0)continue;for(let i=0;i<n;i++)if((s>>i&1)&& (dp[s^(1<<i)]&adj[i]))dp[s]|=1<<i;}let cov=new Uint8Array(N);cov.fill(99);cov[0]=0;for(let s=1;s<N;s++){if(dp[s]){cov[s]=1;continue}let b=s&-s;for(let t=s;t;t=(t-1)&s)if((t&b)&&dp[t])cov[s]=Math.min(cov[s],1+cov[s^t]);}
let den=d===0?1:d*(d+1),num=ds.reduce((x,y)=>x+den/(y+1),0);if(cov[N-1]*den>num)throw Error("upper");
let comp=true;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(adj[i]>>j&1){if((adj[i]|1<<i)!==(adj[j]|1<<j))comp=false;}
if((cov[N-1]*den===num)!==comp)throw Error("eq");if(comp)eq++;checks+=2;
if(d===l&&d>=2){let T=0;for(let i=0;i<n;i++){let clique=true;for(let j=0;j<n;j++)if(adj[i]>>j&1)if((adj[i]|1<<i)!==(adj[j]|1<<j))clique=false;if(!clique)T++}
let delta=n-(d+1)*cov[N-1],K=(1+d*d)*(d+3)*(1+d*(d+1));if(delta<0||T>K*delta)throw Error("stability");regularStab++}}
for(let n=1;n<=6;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);for(let x=0;x<(1<<pairs.length);x++){graphCount++;let adj=Array(n).fill(0);for(let k=0;k<pairs.length;k++)if(x>>k&1){let [i,j]=pairs[k];adj[i]|=1<<j;adj[j]|=1<<i}test(adj,n)}}
const result={graphCount,near,eq,checks,regularStab};let seed=130192,rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};let fixtures=0;
for(let n=7;n<=12;n++)for(let d=1;d<n;d++){if(n*d%2)continue;for(let k=0;k<12;k++){let adj=Array(n).fill(0),add=(a,b)=>{adj[a]|=1<<b;adj[b]|=1<<a},del=(a,b)=>{adj[a]&=~(1<<b);adj[b]&=~(1<<a)};for(let i=0;i<n;i++){for(let j=1;j<=Math.floor(d/2);j++)add(i,(i+j)%n);if(d%2)add(i,(i+n/2)%n)}for(let i=0;i<200;i++){let a=rand(n),b=rand(n),c=rand(n),e=rand(n);if(new Set([a,b,c,e]).size!==4)continue;if(!(adj[a]>>b&1)||!(adj[c]>>e&1)||(adj[a]>>c&1)||(adj[b]>>e&1))continue;del(a,b);del(c,e);add(a,c);add(b,e)}
if(k%2){let used=0;for(let i=0;i<2*n;i++){let a=rand(n),b=rand(n);if((used>>a&1)||(used>>b&1)||!(adj[a]>>b&1))continue;used|=(1<<a)|(1<<b);del(a,b)}}fixtures++;test(adj,n)}}
const result2={fixtures,near,eq,checks,regularStab};
console.log({result,result2});