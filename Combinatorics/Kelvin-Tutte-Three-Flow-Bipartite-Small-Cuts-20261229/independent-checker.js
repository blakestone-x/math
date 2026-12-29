let seed=427;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n};const shuffle=a=>{for(let i=a.length-1;i>0;i--){let j=rand(i+1);[a[i],a[j]]=[a[j],a[i]]}return a};const pop=x=>{let c=0;while(x)x&=x-1,c++;return c};
let result={};
for(const cut of [4,5,6,7])for(const k of [4,5]){if(cut<k)continue;let fixtures=0,rejected=0,checks=0,rep=0,skip=0,subsets=0;
for(let n=1;n<=5;n++)for(let z=0;z<250;z++){let a=n+(cut%2),b=n,cx=cut===4?2:cut===5?5:cut===6?3:6,cy=cut-cx;
const X=shuffle(Array.from({length:5*a},(_,i)=>Math.floor(i/5))),Y=shuffle(Array.from({length:5*b},(_,i)=>a+Math.floor(i/5)));const st=[...X.splice(0,cx),...Y.splice(0,cy)];if(X.length!==Y.length)throw Error("degree");shuffle(Y);const edges=X.map((x,i)=>[x,Y[i]]),N=a+b;
let okay=true;for(let m=1;m<(1<<N);m++){let D=0;for(const [u,v] of edges)D+=((m>>u)^(m>>v))&1;for(const u of st)D+=m>>u&1;subsets++;if(D<k||(cut===6&&D===4)||(cut===7&&(D===4||D===5&&pop(m)>1))){okay=false;break}}
if(!okay){rejected++;continue;}fixtures++;if(new Set(st).size<cut)rep++;
for(let mask=0;mask<1<<cut;mask++){const outward=pop(mask);if(cut===4&&outward!==2||cut===5&&outward!==1&&outward!==4||cut===6&&outward!==3||cut===7&&outward!==5)continue;
if(cut===7&&(mask>>cx&1)&&new Set(st.slice(0,cx).filter((_,i)=>!(mask>>i&1))).size<2){skip++;continue;}
const ext=Array(N).fill(0);st.forEach((v,i)=>ext[v]+=mask>>i&1);
const deg=Array(N).fill(0);edges.forEach(([u,v])=>{deg[u]++;deg[v]++});
const adj=Array.from({length:a},()=>[]);edges.forEach(([u,v],i)=>adj[u].push([v,i]));
// Direct exact DP across X vertices, choose all outgoing internal arcs from its incident edge slots,
// then track Y outgoing counts; not the author's matching algorithm.
const powers=Array.from({length:b},(_,i)=>6**i);let states=new Set([0]);
for(let u=0;u<a;u++){const ne=new Set,es=adj[u];for(let m=0;m<1<<es.length;m++){let od=ext[u]+pop(m);if(od!==1&&od!==4)continue;let add=0;for(let j=0;j<es.length;j++)if(!(m>>j&1))add+=powers[es[j][0]-a];for(const state of states)ne.add(state+add);}states=ne;}
let yes=false;for(const state of states){let pass=true;for(let j=0;j<b;j++){let od=ext[a+j]+Math.floor(state/powers[j])%6;if(od!==1&&od!==4){pass=false;break}}if(pass){yes=true;break}}
if(!yes)throw Error(JSON.stringify({cut,k,a,b,st,edges,mask}));checks++;}
}result[cut+"/"+k]={fixtures,rejected,checks,rep,skip,subsets};}
console.log(JSON.stringify(result))
