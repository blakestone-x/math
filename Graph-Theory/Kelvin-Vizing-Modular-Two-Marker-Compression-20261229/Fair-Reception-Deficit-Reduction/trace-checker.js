"use strict";
const T=11, seg=[3,3,3,2], shore=[], C=[], same=[];let a=0;
for(let i=0;i<seg.length;i++){for(let j=0;j<seg[i];j++){shore.push(i%2);if(j+1<seg[i])same.push([a+j,a+j+1]);}C.push([a+seg[i]-1,(a+seg[i])%T]);a+=seg[i]}
const N=T+same.length, H=Array.from({length:N},()=>Array(N).fill(0));const add=(i,j)=>{H[i][j]=H[j][i]=1};for(let [i,j] of C)add(i,j);
same.forEach(([i,j],k)=>{shore.push(1-shore[i]);add(i,T+k);add(j,T+k)});
for(let i=T;i<N;i++)for(let j=i+1;j<N;j++)if(shore[i]!==shore[j])add(i,j);
let inducedCycles={};function dfs(path,mask){const start=path[0],last=path.at(-1);if(path.length>=3&&H[last][start]){if(path[1]<last)inducedCycles[path.length]=(inducedCycles[path.length]||0)+1;return;}
for(let u=start+1;u<N;u++)if(!(mask>>u&1)&&H[last][u]){if(path.slice(1,-1).some(v=>H[u][v]))continue;dfs([...path,u],mask|1<<u)}}
for(let v=0;v<N;v++)dfs([v],1<<v);
const tr=H.map((r,i)=>r.slice(0,T).reduce((m,x,j)=>m|((x||i===j)?1<<j:0),0));const F=Array.from({length:T},()=>Array(T).fill(0));for(let i=0;i<T;i++)for(let j=i+1;j<T;j++)if(tr.some(m=>(m>>i&1)&&(m>>j&1)))F[i][j]=F[j][i]=1;
let match=m=>{if(!m)return 0;let i=31-Math.clz32(m&-m),r=m^(1<<i),v=match(r);for(let j=i+1;j<T;j++)if((r>>j&1)&&F[i][j])v=Math.max(v,1+match(r^(1<<j)));return v};let full=(1<<T)-1, cm=C.flat().reduce((m,v)=>m|1<<v,0);
const singles=Array.from({length:T},(_,i)=>i).filter(i=>!(cm>>i&1));
let fairness=[];for(let r=0;r<3;r++){let groups=[...C.map(([i,j])=>(1<<i)|(1<<j)),1<<singles[r],singles.filter((_,j)=>j!==r).reduce((m,v)=>m|1<<v,0)];let violations=0,example=null;
let cover=new Uint32Array(1<<N),size=new Uint8Array(1<<N);
for(let d=1;d<1<<N;d++){let l=d&-d,idx=31-Math.clz32(l);cover[d]=cover[d^l]|tr[idx];size[d]=size[d^l]+1;let sat=groups.filter(g=>(d&g)||((cover[d]&g)===g)).length;if(sat>size[d]){violations++;if(example===null)example=d;}}
fairness.push({groups,violations,example});}
console.log(JSON.stringify({T,N,shore,C,same,inducedCycles,tr,F:F.map(r=>r.reduce((s,x,i)=>s|(x<<i),0)),nu:match(full),removed:Array.from({length:T},(_,i)=>match(full^(1<<i))),forced:C.length+match(full^cm),singles,fairness}));
