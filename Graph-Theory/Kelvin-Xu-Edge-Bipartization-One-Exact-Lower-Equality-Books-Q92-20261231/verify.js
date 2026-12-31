// Exhaustive labeled connected graphs of edge bipartization number one through n=6.
function connBip(n,E,skip=-1){let c=Array(n).fill(-1),q=[0],bip=true;c[0]=0;for(let t=0;t<q.length;t++){let u=q[t];for(let i=0;i<E.length;i++)if(i!==skip){let[x,y]=E[i],v=x===u?y:y===u?x:-1;if(v<0)continue;if(c[v]<0){c[v]=1-c[u];q.push(v)}else if(c[v]===c[u])bip=false}}return{conn:q.length===n,bip}}
function exact(n,E){let F=Array(1<<n).fill(0);for(let S=1;S<F.length;S++){let cut=0;for(let[u,v]of E)cut+=((S>>u)&1)!==((S>>v)&1);let best=0;for(let j=0;j<n;j++)if(S>>j&1)best=Math.max(best,F[S^(1<<j)]);F[S]=cut+best}return F[F.length-1]}
let out=[];for(let n=3;n<=6;n++){let all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);let count=0,eq=0,cycles=0,paws=0,books=0;for(let z=0;z<(1<<all.length);z++){let E=all.filter((_,i)=>z>>i&1);let g=connBip(n,E);if(!g.conn||g.bip)continue;if(!E.some((_,i)=>{let h=connBip(n,E,i);return h.conn&&h.bip}))continue;count++;let D=Array(n).fill(0);for(let[u,v]of E){D[u]++;D[v]++}
let cycle=n%2&&D.every(d=>d===2),paw=n===4&&D.slice().sort((a,b)=>a-b).join()==='1,2,2,3',book=D.filter(d=>d===n-1).length>=2&&D.every(d=>d===2||d===n-1);
let val=exact(n,E),low=Math.ceil((E.length+1)*(n-1)/2);if(val<low||((val===low)!==!!(cycle||paw||book)))throw Error(JSON.stringify({n,E,val,low,D}));if(val===low){eq++;if(cycle)cycles++;else if(paw)paws++;else if(book)books++;}}
out.push({n,count,eq,cycles,paws,books})}
console.log(out);

