let tests=0,pairs=0,reverse=0,choices=0;
function check(c){if(!c)throw Error('check failed')}
for(let L=1;L<=5;L++)for(let j=0;j<3;j++){
 const n=3,k=2,sets=[[[0,1],[1,2]],[[0],[1],[2]],[[0],[1,2]]][j].map(a=>a.slice());let K=Math.max(k+2,4*L);while(K%L)K++;
 for(let a=0;a<K-k;a++)sets.push([n+a]);
 if(sets.length%2===0)sets.push(sets[0].slice());
 const m=sets.length,N=n+K-k,t=K-1-L,g=[], node=()=>{g.push([]);return g.length-1};
 function arc(a,b,l){while(l>1){const x=node();g[a].push(x);a=x;l--}g[a].push(b)}
 const S=sets.map(node),R=Array.from({length:N},node),B=[],tail=[];
 for(let i=0;i<m;i++)for(let a=1;a<=(m-1)/2;a++)arc(S[i],S[(i+a)%m],L);
 for(let u=0;u<N;u++){for(let i=0;i<m;i++)if(!sets[i].includes(u))arc(S[i],R[u],L);
    const ids=[R[u]];let a=R[u];for(let v=0;v<t;v++){const b=node();g[a].push(b);ids.push(b);a=b}B.push(a);g[a].push(S[0]);tail.push(ids)}
 const core=g.map((_,i)=>i).filter(i=>!tail.some(A=>A.includes(i)));
 const D=g.map((_,a)=>{const d=Array(g.length).fill(Infinity),q=[a];d[a]=0;for(let v=0;v<q.length;v++)for(const b of g[q[v]])if(!isFinite(d[b])){d[b]=d[q[v]]+1;q.push(b)}return d});
 check(D.every(row=>row.every(isFinite)));for(let a=0;a<g.length;a++)for(const b of g[a])check(a!==b&&!g[b].includes(a));
 for(let i=0;i<m;i++){for(const v of core){check(D[S[i]][v]<=K-1);reverse++}for(let u=0;u<N;u++){check((D[S[i]][B[u]]<=K-1)===!sets[i].includes(u));pairs++;if(!sets[i].includes(u))for(const v of tail[u]){check(D[S[i]][v]<=K-1);reverse++}}}
 for(let w=0;w<N;w++){const H=Array.from({length:N},(_,i)=>i).filter(u=>u!==w);choices++;
 const yes=sets.every(A=>H.some(u=>A.includes(u)));let okay=true;for(let a=0;a<g.length;a++)for(let r=1;r<K;r++)if(H.filter(u=>D[a][B[u]]<=r).length>r)okay=false;
 check(yes===okay)}
 tests++;
}console.log({tests,pairs,reverse,choices});
