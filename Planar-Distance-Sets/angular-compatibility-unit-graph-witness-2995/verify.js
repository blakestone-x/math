let seed=2995;const rnd=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;const sub=(a,b)=>[a[0]-b[0],a[1]-b[1]],add=(a,b)=>[a[0]+b[0],a[1]+b[1]],mul=(a,b)=>[a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0]],z=a=>a[0]===0&&a[1]===0;
const dot=(u,v)=>add(mul(u[0],v[0]),mul(u[1],v[1])), cross=(u,v)=>sub(mul(u[0],v[1]),mul(u[1],v[0]));
function rank(rows){rows=rows.map(a=>a.map(BigInt));let k=0;for(let j=0;j<4&&k<rows.length;j++){const h=rows.findIndex((r,i)=>i>=k&&r[j]);if(h<0)continue;[rows[k],rows[h]]=[rows[h],rows[k]];for(let i=k+1;i<rows.length;i++)if(rows[i][j]){const y=rows[i][j],x=rows[k][j];rows[i]=rows[i].map((a,l)=>a*x-rows[k][l]*y);}k++;}return k}
let counts=[0,0,0,0];
for(let it=0;it<1000;it++){
  const n=3+rnd(13), P=[], seen=new Set;
  while(P.length<n){const x=[[rnd(7)-3,it%3?rnd(3)-1:0],[rnd(7)-3,it%3?rnd(3)-1:0]],s=x.join();if(!seen.has(s)){P.push(x);seen.add(s)}}
  const d=(p,q)=>[sub(q[0],p[0]),sub(q[1],p[1])];
  const q=n-1-rank(P.slice(1).map(p=>d(P[0],p).flat()));const groups=new Map;let N=n*(n-1),E=0,T=0,C=0,A=2*(q+1),m=2+q;
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){const v=d(P[i],P[j]),s=dot(v,v);let g=groups.get(s.join());if(!g)groups.set(s.join(),g=[]);g.push({i,j,v,s,t:rnd(3)});}
  for(const g of groups.values()){
    const J=g.map(({v,s,t})=>g.map(({v:w})=>{const p=dot(v,w), k=t===1?s:mul(s,[0,1]);return t===0?z(p):p[0]*k[1]===p[1]*k[0];}));E+=g.length*g.length;T+=J.reduce((a,r)=>a+r.filter(Boolean).length,0);
    for(let i=0;i<g.length;i++){
      if(g.filter(h=>z(cross(g[i].v,h.v))).length>A)throw Error("parallel");
      for(let j=0;j<i;j++)if(!z(cross(g[i].v,g[j].v))){
        const R=g.filter((_,k)=>J[i][k]&&J[j][k]);C=Math.max(C,R.length);if(!R.length)continue;
        const ur=new Set(R.map(({i,j})=>i<j?i*n+j:j*n+i)),V=new Set(),parent=Array.from({length:n},(_,i)=>i);const get=x=>parent[x]===x?x:get(parent[x]);for(const h of R){V.add(h.i);V.add(h.j);parent[get(h.i)]=get(h.j);}
        const r=V.size-new Set([...V].map(get)).size;
        if(r>m||ur.size>r*(r+1)/2||R.length>2*ur.size)throw Error("glued witness");
        if(rank(R.map(({v})=>v.flat()))>2)throw Error("response vector rank");
        counts[3]++;
      }
    }
  }
  if(Math.max(0,T-A*N)**2>C*N*E)throw Error("Cauchy");counts[0]++;counts[1]+=N;counts[2]+=E;
}
console.log(JSON.stringify(counts));
