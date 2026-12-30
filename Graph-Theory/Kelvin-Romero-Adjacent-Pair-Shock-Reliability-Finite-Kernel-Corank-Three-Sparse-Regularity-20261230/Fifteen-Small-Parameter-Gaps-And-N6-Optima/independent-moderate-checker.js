console.log(JSON.stringify((()=> {
const cases=[[7,14,["01","02","03","04","45","46"],[]],[7,15,["01","02","03","04","45","46"],[]],[7,16,["01","02","03","04","45","46"],[]],[7,17,["01","02","03","04","45","46"],["14"]],[8,18,["01","02","03","04","45","56","57"],["14"]],[9,19,["01","02","03","34","45","46","67","68"],["13"]],[9,20,["01","02","03","04","45","46","67","68"],[]],[9,21,["01","02","03","04","45","46","67","68"],[]],[9,22,["01","02","03","04","45","46","67","68"],[]],[9,24,["01","02","03","04","45","56","57","58"],["14"]],[9,25,["01","02","03","04","45","56","57","58"],["14","24"]],[9,26,["01","02","03","04","05","56","57","58"],[]],[11,26,["01","02","03","34","45","56","57","48","89","8,10"],["13"]],[11,27,["01","02","03","04","45","56","57","48","89","8,10"],[]]];
const C=(x)=>x*(x-1)/2;const parse=s=>s.includes(",")?s.split(",").map(Number):s.split("").map(Number);
const outputs=[];
for(const [n,m,tree,extra] of cases){const T=tree.map(parse), E=T.concat(extra.map(parse)),t=Array(n).fill(-1);for(const [a,b]of T){t[a]++;t[b]++}let S=new Set(T.flat());if(S.size!==n||T.length!==n-1)throw Error("tree");
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(t[i]===0&&t[j]===0&&E.length<m)E.push([i,j]);if(E.length!==m||new Set(E.map(x=>x.join(","))).size!==m)throw Error("graph");
let d=Array(n).fill(0);for(let [a,b]of E){d[a]++;d[b]++}
let cost=t.reduce((s,u,i)=>s+u*(2*(d[i]-1)-u-1)/2,0);let D=Math.floor(2*m/n),g=Array.from({length:n},(_,i)=>D-1+(i<2*m-n*D));let dp=Array(n-1).fill(Infinity);dp[0]=0;
for(let v of g){let dp2=Array(n-1).fill(Infinity);for(let j=0;j<=n-2;j++)for(let u=0;u<=v&&u<=j;u++)dp2[j]=Math.min(dp2[j],dp[j-u]+u*(2*v-u-1)/2);dp=dp2}
if(!(cost<dp[n-2]))throw Error("nonseparation");outputs.push([n,m,cost,dp[n-2]])}
let gaps=[];for(let n=7;n<=11;n++)for(let m=n+3;m<=C(n)-3;m++){let D=Math.floor(2*m/n),c=m-n+1;if(2*m<=3*n||D===3||D===n-2||n>=8&&D===n-3||c<=C(n-Math.ceil((n-2)/(D-2))))continue;gaps.push([n,m])}
return {outputs,gaps};
})(),null,2));