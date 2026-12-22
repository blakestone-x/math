// Independent subset partition certificate, flat signed RP2 example.
const f=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){const v=[a,b,c];if(v.find(x=>x!==0)===1)f.push(v)}
const le=(a,b)=>a.every((x,i)=>x===0||x===b[i]),comp=(a,b)=>le(a,b)||le(b,a);
const n=f.length, U=(1<<n)-1;const adj=Array.from({length:n},()=>[]);const ed=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let s=comp(f[i],f[j]),t=comp(f[i],f[j].map(x=>-x));if(s||t){if(s&&t)throw Error();ed.push([i,j,+t]);adj[i].push([j,+t]);adj[j].push([i,+t])}}
const W=Array(U+1).fill(0n),ind=Array(U+1).fill(true);W[0]=1n;
for(let mask=1;mask<=U;mask++){
 const lab=Array(n).fill(-1);let k=0,ok=true;
 for(const [i,j] of ed)if((mask&(1<<i))&&(mask&(1<<j)))ind[mask]=false;
 for(let i=0;i<n;i++)if((mask&(1<<i))&&lab[i]<0){k++;lab[i]=0;const Q=[i];for(let h=0;h<Q.length;h++){const u=Q[h];for(const [v,s] of adj[u])if(mask&(1<<v)){let val=lab[u]^s^1;if(lab[v]<0){lab[v]=val;Q.push(v)}else if(lab[v]!==val)ok=false}}}
 if(ok)W[mask]=1n<<BigInt(k);
}
const dp=Array.from({length:U+1},()=>Array(n+1).fill(0n));dp[0][0]=1n;
for(let m=1;m<=U;m++){
 const a=m&-m,rest=m^a;
 for(let t=rest;;t=(t-1)&rest){const s=t|a, w=W[s];if(w){const v=dp[m^s];for(let k=0;k<n;k++)if(v[k])dp[m][k+1]+=w*v[k]}if(t===0)break}
}
function polynomial(cnt,shift){let ans=Array(n+1).fill(0n),prod=[1n];
 for(let k=0;k<=n;k++){const den=1n<<BigInt(k);if(cnt[k]%den)throw Error("nonintegral");for(let j=0;j<prod.length;j++)ans[j]+=cnt[k]/den*prod[j];const next=Array(prod.length+1).fill(0n);for(let j=0;j<prod.length;j++){next[j]-=BigInt(2*k+shift)*prod[j];next[j+1]+=prod[j]}prod=next}
 return ans.map(String);
}
const odd=Array(n+1).fill(0n);for(let s=0;s<=U;s++)if(ind[s])for(let k=0;k<=n;k++)odd[k]+=dp[U^s][k];
const ev=polynomial(dp[U],0),od=polynomial(odd,1);
const diff=od.map((x,i)=>(BigInt(x)-BigInt(ev[i])).toString());if(diff[9]!=="33"||diff.slice(10).some(x=>x!=="0"))throw Error("poly discrepancy");
console.log(JSON.stringify({even:ev,odd:od,difference:diff}));
