const f=kind=>{const n=8, E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!(i===0&&j===1)&&!(kind==="M"?i===2&&j===3:i===0&&j===2))E.push([i,j]);const m=E.length,Nmask=1<<m,all=Nmask-1,w=new Int32Array(Nmask);w.fill(1);let writes=0;
for(let S=1;S<128;S++){let cut=0;for(let i=0;i<m;i++)if(((S>>E[i][0])^(S>>E[i][1]))&1)cut|=1<<i;let free=all^cut;for(let X=free;;X=(X-1)&free){w[X|cut]=0;writes++;if(!X)break;}}
let connected=0;for(let i=0;i<Nmask;i++)connected+=w[i];
for(let b=1;b<Nmask;b<<=1)for(let i=0;i<Nmask;i+=2*b)for(let j=i;j<i+b;j++)w[j]-=w[j+b];
let adj=E.map(([u,v],i)=>E.reduce((s,[a,b],j)=>s|((i!==j&&(a===u||a===v||b===u||b===v))?(1<<j):0),0));
function pop(v){v-=((v>>>1)&0x55555555);v=(v&0x33333333)+((v>>>2)&0x33333333);return (((v+(v>>>4))&0x0f0f0f0f)*0x01010101)>>>24;}
const max=adj.reduce((s,x)=>s+pop(x),0)/2;let sums=Array(max+1).fill(0),a=0,g=0,maxw=0,nonzero=0;for(let i=0;i<Nmask;i++){if(i){let bit=i&-i,idx=31-Math.clz32(bit);a+=(g&bit?-1:1)*pop(g&adj[idx]);g^=bit;}const x=w[g];sums[a]+=x;if(x)nonzero++;maxw=Math.max(maxw,Math.abs(x));}let Q=Array(max+1).fill(0n);for(let k=0;k<=max;k++){let c=1n;for(let j=0;j<=k;j++){Q[j]+=BigInt(sums[k])*c;c=c*BigInt(k-j)/BigInt(j+1);}}while(Q.length>1&&!Q.at(-1))Q.pop();return {kind,N:max,writes,connected,maxw,nonzero,sums,Q:Q.map(String)};};
const M=f("M"), S=f("S");
const D=Array.from({length:Math.max(M.Q.length+1,S.Q.length)},(_,j)=>BigInt(M.Q[j]||0)+BigInt(M.Q[j-1]||0)-BigInt(S.Q[j]||0));
if(D.slice(0,3).some(x=>x!==0n)||D.slice(3).some(x=>x<=0n))throw Error("dominance failed");
console.log(JSON.stringify({M,S,D:D.map(String)}));