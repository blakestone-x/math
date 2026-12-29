// Reproducible exact arithmetic diagnostics. Run with Node.js.
// All coordinates are scaled integer numerators. No floating optimization.
{
let seed=921812;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n};
const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};
const I=1e9;
function analyze(E,z,ze,D,f) {
 let ids=E.map((_,i)=>i).filter(i=>i!==f),m=ids.length,V=Array.from({length:z.length},(_,i)=>i).filter(i=>E[f]>>i&1),k=V.length,N=m+k;
 let W=Array.from({length:m},()=>Array(m).fill(I));for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){let a=E[ids[i]]&E[ids[j]];if(a){let w=Math.min(...z.filter((_,x)=>a>>x&1));W[i][j]=W[j][i]=w}}
 let best=-I,valid=-I,subsets=0;for(let F=1;F<2**m;F++){let inds=Array.from({length:m},(_,i)=>i).filter(i=>F>>i&1),inTree=1<<inds[0],cost=0,ok=true;while(pop(inTree)<inds.length){let a=I,next=-1;for(let i of inds)if(inTree>>i&1)for(let j of inds)if(!(inTree>>j&1)&&W[i][j]<a){a=W[i][j];next=j}if(next<0){ok=false;break}cost+=a;inTree|=1<<next}if(!ok)continue;subsets++;
 let cover=inds.reduce((b,i)=>b|E[ids[i]],0),score=inds.reduce((s,i)=>s+ze[ids[i]],0)-cost-ze[f]-V.filter(v=>!(cover>>v&1)).reduce((s,v)=>s+D-z[v],0);best=Math.max(best,score);if(pop(cover&E[f])>=2)valid=Math.max(valid,score);}
 let dist=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>i===j?0:I));for(let i=0;i<m;i++){for(let j=0;j<m;j++)if(i!==j&&W[i][j]<I)dist[i][j]=W[i][j]-ze[ids[j]];for(let v=0;v<k;v++)dist[i][m+v]=(E[ids[i]]>>V[v]&1)?0:D-z[V[v]];}
 for(let h=0;h<N;h++)for(let i=0;i<N;i++)for(let j=0;j<N;j++)dist[i][j]=Math.min(dist[i][j],dist[i][h]+dist[h][j]);
 let dp=[Array(N).fill(0)];for(let S=1;S<2**k;S++){if(pop(S)===1){dp[S]=dist.map(row=>row[m+Math.log2(S)]);continue;}let h=Array(N).fill(I);for(let A=(S-1)&S;A;A=(A-1)&S){let B=S^A;if(A>B)continue;for(let v=0;v<N;v++)h[v]=Math.min(h[v],dp[A][v]+dp[B][v]);}dp[S]=dist.map(row=>Math.min(I,...row.map((d,v)=>d+h[v])));}
 let dmax=Math.max(-I,...ids.map((id,i)=>ze[id]-ze[f]-dp[2**k-1][i]));if(dmax!==best||Math.max(0,dmax)!==Math.max(0,valid))throw Error(JSON.stringify({E,z,ze,f,dmax,best,valid}));return subsets;
}
let generic=0,gcenters=0,gsubsets=0;
for(let t=0;t<1700;t++){let n=3+rnd(5),all=Array.from({length:2**n},(_,i)=>i).filter(i=>pop(i)>=2),E=[];for(let j=0,m=2+rnd(Math.min(8,all.length)-1);j<m;j++){E.push(all.splice(rnd(all.length),1)[0])}let D=20,z=Array.from({length:n},()=>rnd(D+1)),ze=E.map(e=>{let a=z.filter((_,i)=>e>>i&1),lo=Math.max(0,a.reduce((s,v)=>s+v,0)-(a.length-1)*D),hi=Math.min(...a);return lo+rnd(hi-lo+1)});for(let f=0;f<E.length;f++){gsubsets+=analyze(E,z,ze,D,f);gcenters++}generic++}
let reduction=0,rcenters=0,rsubsets=0,yes=0,no=0;
for(let t=0;t<1700;t++){let n=2+rnd(5),m=1+rnd(8),k=1+rnd(m),all=Array.from({length:2**n-1},(_,i)=>i+1),sets=[];for(let j=0;j<Math.min(m,all.length);j++)sets.push(all.splice(rnd(all.length),1)[0]);if(k>sets.length)k=sets.length;
 let tau=I;for(let F=1;F<2**sets.length;F++){let u=sets.reduce((x,s,i)=>x|((F>>i&1)?s:0),0);if(u===2**n-1)tau=Math.min(tau,pop(F));}
 // Full explicit vertex sets with BigInt for replicated coordinates.
 let blocks=Array.from({length:n},(_,i)=>((1n<<BigInt(k+1))-1n)<<BigInt(i*(k+1))),f=(1n<<BigInt(n*(k+1)))-1n,hub=1n<<BigInt(n*(k+1)),E=[f,...sets.map(s=>blocks.reduce((x,b,i)=>x|((s>>i&1)?b:0n),hub))];let D=4*k+8,z=D-2,ze=[D-(2*k+3),...sets.map(()=>D-4)];
 let count=x=>{let a=0;while(x){x&=x-1n;a++}return a};for(let i=0;i<E.length;i++)if(ze[i]<0||ze[i]>z||ze[i]<D-2*count(E[i]))throw Error("infeasible");
 let any=false;for(let fidx=0;fidx<E.length;fidx++){let ids=E.map((_,i)=>i).filter(i=>i!==fidx);for(let F=1;F<2**ids.length;F++){let idsF=ids.filter((_,i)=>F>>i&1),u=idsF.reduce((x,i)=>x|E[i],0n);if(count(u&E[fidx])<2)continue;let vis=new Set([idsF[0]]);while(true){let q=idsF.find(i=>!vis.has(i)&&[...vis].some(j=>E[i]&E[j]));if(q===undefined)break;vis.add(q)}if(vis.size!==idsF.length)continue;rsubsets++;let score=idsF.reduce((s,i)=>s+ze[i],0)-(idsF.length-1)*z-ze[fidx]-2*count(E[fidx]&~u);if(score>0){if(fidx!==0)throw Error("other center");any=true;}}
 rcenters++;}if(any!==(tau<=k))throw Error("set cover mismatch");reduction++;if(any)yes++;else no++}
console.log({generic,gcenters,gsubsets,reduction,rcenters,rsubsets,yes,no});
}
{
let seed=32061;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>10)%n};const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};let cases=0,centers=0,checks=0,yes=0,no=0;
for(let t=0;t<2100;t++){let k=2+rnd(3),n=3*k,sets=Array.from({length:2**n},(_,s)=>s).filter(s=>pop(s)===3),m=1+rnd(10),S=[];for(let j=0;j<m;j++)S.push(sets.splice(rnd(sets.length),1)[0]);if(t%3===0){let partition=Array.from({length:k},(_,j)=>7<<(3*j));S=[...new Set([...S,...partition])]}
 let U=(1<<n)-1,hub=1<<n,E=[U|hub,...S.map(s=>s|hub)],D=8*(k+1),z=D/2,ze=[z-(2*k+1),...S.map(()=>z-2)],possible=false;
 for(let i=0;i<E.length;i++){if(ze[i]<0||ze[i]>z||ze[i]<D-(D-z)*pop(E[i]))throw Error("infeasible");}
 let cover=false;for(let F=1;F<2**S.length;F++)if(pop(F)<=k&&S.reduce((a,s,j)=> (F>>j&1)?a|s:a,0)===U){cover=true;break;}
 for(let f=0;f<E.length;f++){let ids=E.map((_,i)=>i).filter(i=>i!==f);for(let F=1;F<2**ids.length;F++){let a=0,v=0,c=0;for(let j=0;j<ids.length;j++)if(F>>j&1){a|=E[ids[j]];v+=ze[ids[j]];c++;}if(pop(a&E[f])<2)continue;let score=v-(c-1)*z-ze[f]-(D-z)*pop(E[f]&~a);checks++;if(score>0){if(f!==0)throw Error("spurious center");possible=true;}}centers++;}
 if(cover!==possible)throw Error("X3C mismatch");cases++;if(cover)yes++;else no++;
}console.log({cases,centers,checks,yes,no});
}
