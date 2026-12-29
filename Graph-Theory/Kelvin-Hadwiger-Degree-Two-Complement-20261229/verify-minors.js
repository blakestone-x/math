console.log(JSON.stringify((()=>{

function* templates(n,min=1){if(n===0){yield [];return}for(let id=min;id<=2*n;id++){let type=id%2?'P':'C',k=Math.ceil(id/2);if(k>n||type==='C'&&k<3)continue;for(let rest of templates(n-k,id))yield [[type,k],...rest]}}
function make(T){let n=T.reduce((s,x)=>s+x[1],0),H=Array(n).fill(0),u=0;function add(i,j){H[i]|=1<<j;H[j]|=1<<i}for(let [t,k] of T){for(let j=0;j+1<k;j++)add(u+j,u+j+1);if(t==='C')add(u,u+k-1);u+=k}return H}
const pop=x=>{let c=0;while(x){x&=x-1;c++}return c},low=x=>x&-x,idx=x=>31-Math.clz32(x);
function model(H,k){let n=H.length,all=(1<<n)-1,G=H.map((x,i)=>all&~(x|(1<<i))),connected=new Uint8Array(1<<n),touch=new Int32Array(1<<n);
 for(let s=1;s<=all;s++){let b=low(s),r=s^b;touch[s]=touch[r]|G[idx(b)];let seen=b;while(true){let x=seen|touch[seen]&s;if(x===seen)break;seen=x}connected[s]=seen===s?1:0}
 function rec(av,L,B){if(!L)return true;if(pop(av)<L)return false;
 // include or omit the least available vertex
 let b=low(av);if(rec(av^b,L,B))return true;for(let s=av;s;s=(s-1)&av)if((s&b)&&connected[s]&&pop(av^s)>=L-1&&B.every(t=>(touch[t]&s)!==0))if(rec(av^s,L-1,[...B,s]))return true;return false}
 return rec(all,k,[]);
}
function formula(T){let n=0,a=0,parts=[];for(let [t,k] of T){n+=k;a+=t==='P'?Math.ceil(k/2):Math.floor(k/2);if(k>1)parts.push(t+k)}parts.sort();let ex=parts.length===1&&["P4","P5","C3","C4"].includes(parts[0])||parts.length===2&&["C5","C6"].includes(parts[0])&&["P2","P3"].includes(parts[1]);return Math.floor((n+a)/2)-(ex?1:0)}
function chrom(H){let n=H.length,all=(1<<n)-1,dp=new Int8Array(1<<n).fill(n),cl=new Uint8Array(1<<n);dp[0]=0;cl[0]=1;for(let s=1;s<=all;s++){let b=low(s),r=s^b;cl[s]=cl[r]&&(r&~H[idx(b)])===0?1:0;for(let t=s;t;t=(t-1)&s)if((t&b)&&cl[t])dp[s]=Math.min(dp[s],1+dp[s^t])}return {chi:dp[all],crit:H.every((_,i)=>dp[all^(1<<i)]<dp[all])}}
let cases=0,critCases=0,sensCases=0,added=0;
for(let n=1;n<=11;n++)for(let T of templates(n)){let H=make(T),h=formula(T);if(!model(H,h)||model(H,h+1))throw Error("formula "+JSON.stringify(T));cases++;
 let {crit}=chrom(H),pred=T.every(([t,k])=>t==='P'&&k===1||t==='C'&&k>=5&&k%2===1);if(crit!==pred)throw Error("crit");if(crit){critCases++;let cycles=T.filter(([t])=>t==='C');if(!cycles.length)continue;let predSens=!(cycles.length===1&&cycles[0][1]===5)&&cycles.filter(([_,k])=>k%4===1).length%2===1;
 let actual=true;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(H[i]&(1<<j)){let Q=H.slice();Q[i]^=1<<j;Q[j]^=1<<i;let succ=model(Q,h+1);actual&&=succ;added++;}if(predSens!==actual)throw Error("sensitivity");if(actual)sensCases++}
}
return {cases,critCases,sensCases,added};


})()));
console.log(JSON.stringify((()=>{

function* templates(n,min=1){if(n===0){yield [];return}for(let id=min;id<=2*n;id++){let type=id%2?'P':'C',k=Math.ceil(id/2);if(k>n||type==='C'&&k<3)continue;for(let rest of templates(n-k,id))yield [[type,k],...rest]}}
function make(T){let n=T.reduce((s,x)=>s+x[1],0),H=Array(n).fill(0),u=0;function add(i,j){H[i]|=1<<j;H[j]|=1<<i}for(let [t,k] of T){for(let j=0;j+1<k;j++)add(u+j,u+j+1);if(t==='C')add(u,u+k-1);u+=k}return H}
const pop=x=>{let c=0;while(x){x&=x-1;c++}return c},low=x=>x&-x,idx=x=>31-Math.clz32(x);
function model(H,k){let n=H.length,all=(1<<n)-1,G=H.map((x,i)=>all&~(x|(1<<i))),connected=new Uint8Array(1<<n),touch=new Int32Array(1<<n);
 for(let s=1;s<=all;s++){let b=low(s),r=s^b;touch[s]=touch[r]|G[idx(b)];let seen=b;while(true){let x=seen|touch[seen]&s;if(x===seen)break;seen=x}connected[s]=seen===s?1:0}
 function rec(av,L,B){if(!L)return true;if(pop(av)<L)return false;
 // include or omit the least available vertex
 let b=low(av);if(rec(av^b,L,B))return true;for(let s=av;s;s=(s-1)&av)if((s&b)&&connected[s]&&pop(av^s)>=L-1&&B.every(t=>(touch[t]&s)!==0))if(rec(av^s,L-1,[...B,s]))return true;return false}
 return rec(all,k,[]);
}
function formula(T){let n=0,a=0,parts=[];for(let [t,k] of T){n+=k;a+=t==='P'?Math.ceil(k/2):Math.floor(k/2);if(k>1)parts.push(t+k)}parts.sort();let ex=parts.length===1&&["P4","P5","C3","C4"].includes(parts[0])||parts.length===2&&["C5","C6"].includes(parts[0])&&["P2","P3"].includes(parts[1]);return Math.floor((n+a)/2)-(ex?1:0)}
function chrom(H){let n=H.length,all=(1<<n)-1,dp=new Int8Array(1<<n).fill(n),cl=new Uint8Array(1<<n);dp[0]=0;cl[0]=1;for(let s=1;s<=all;s++){let b=low(s),r=s^b;cl[s]=cl[r]&&(r&~H[idx(b)])===0?1:0;for(let t=s;t;t=(t-1)&s)if((t&b)&&cl[t])dp[s]=Math.min(dp[s],1+dp[s^t])}return {chi:dp[all],crit:H.every((_,i)=>dp[all^(1<<i)]<dp[all])}}

function pred(T){let parts=T.filter(([t,k])=>k>1).map(([t,k])=>t+k).sort();let j=parts.join(",");
 if(!parts.length)return false;
 if(["P4","C3","C5,P2","C6,P2"].includes(j))return true;
 if(["P5","C4","C5,P3","C6,P3"].includes(j))return false;
 if(!T.every(([t,k])=>t==="P"&&(k===1||k===2)||t==="C"&&k%2===1))return false;
 let m=T.reduce((a,[t,k])=>a+(t==="P"?Math.floor(k/2):Math.ceil(k/2)),0);
 if(m%2===0)return false;
 return !["C5","C3,P2","C5,P2,P2","C3,C5"].includes(j)
}
let tests=0,yes=0,added=0,types=[];
for(let n=2;n<=11;n++)for(let T of templates(n)){let H=make(T),h=formula(T);if(!H.some(x=>x))continue;
 let a=true;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(H[i]&(1<<j)){let Q=H.slice();Q[i]^=1<<j;Q[j]^=1<<i;let succ=model(Q,h+1);a&&=succ;added++}if(pred(T)!==a)throw Error(JSON.stringify({T,a,pred:pred(T)}));tests++;if(a){yes++;types.push(T.filter(([t,k])=>k>1).map(([t,k])=>t+k).sort().join(","))}
}
return {tests,yes,added,types:[...new Set(types)]};


})()));

