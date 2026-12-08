// Exact replay of separator inequalities; no external packages.
"use strict";

function signature(A) {
  A=A.map(r=>r.map(BigInt));let s=0,b=1n;
  while(A.length) {
    const m=A.length;
    let i=A.findIndex((r,i)=>r[i]!==0n);
    if(i<0) {
      for(let u=0;u<m&&i<0;u++)for(let v=u+1;v<m;v++)if(A[u][v]!==0n) {
         const k=2n*A[u][v];
         for(let j=0;j<m;j++)if(j!==u) A[u][j]=A[j][u]=A[u][j]+A[v][j];
         A[u][u]=k;i=u;break;
      }
      if(i<0) break;
    }
    if(i) { [A[0],A[i]]=[A[i],A[0]];for(const r of A)[r[0],r[i]]=[r[i],r[0]]; }
    const p=A[0][0], a=p>0n?p:-p, sg=p>0n?1n:-1n;
    let Q=[];
    for(let i=1;i<m;i++) {
      const r=[];
      for(let j=1;j<m;j++) {
        const x=a*A[i][j]-sg*A[i][0]*A[0][j];
        if(x%b) throw Error('nonexact pivot');
        r.push(x/b);
      }
      Q.push(r);
    }
    s+=Number(sg); A=Q;b=a;
  }
  return s;
}
function lineSig(G) {
  return signature(G.edges.map(([x,y],i)=>G.edges.map(([u,v],j)=> (i!==j&&(x===u||x===v||y===u||y===v))?1:0)));
}
function leaf(G,u) { return {n:G.n+1,edges:[...G.edges,[u,G.n]]}; }
function rooted(G) { const s=lineSig(G); return Array.from({length:G.n},(_,u)=>({G,u,s,leaf:lineSig(leaf(G,u))})); }
function disjoint(G,H,edges) {
  return {n:G.n+H.n,edges:[...G.edges,...H.edges.map(([x,y])=>[x+G.n,y+G.n]),...edges.map(([u,v])=>[u,v+G.n])]};
}
function wedge(G,u,H,v) {
  const ins=x=>x===v?u:G.n+(x<v?x:x-1);
  return {n:G.n+H.n-1,edges:[...G.edges,...H.edges.map(([x,y])=>[ins(x),ins(y)])]};
}
function graphs(nmax) {
 const L=[];
 for(let n=1;n<=nmax;n++) {
   const P=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)P.push([i,j]);
   for(let mask=0;mask<1<<P.length;mask++) {
     const E=P.filter((_,i)=>mask>>i&1), seen=new Set([0]);
     for(let k=0;k<n;k++) for(const [u,v] of E) if(seen.has(u)||seen.has(v)) { seen.add(u);seen.add(v); }
     if(seen.size===n) L.push({n,edges:E});
   }
 }
 return L;
}
const raw=graphs(4), rootlist=raw.flatMap(rooted);
let counts={bridges:0,wedges:0,doubles:0}, equality={bridges:0,wedges:0,doubles:0};
for(const {G,u,s,leaf:l} of rootlist)for(const {G:H,u:v,s:t,leaf:k} of rootlist) {
 let v1=lineSig(disjoint(G,H,[[u,v]])), b1=Math.max(s+t,l+t,s+k);
 let v2=lineSig(wedge(G,u,H,v)), b2=Math.max(s,l)+Math.max(t,k);
 if(v1>b1||v2>b2) throw Error('FAIL one-separator');
 counts.bridges++;counts.wedges++;
 equality.bridges+=+(v1===b1); equality.wedges+=+(v2===b2);
}
for(const G of raw.filter(G=>G.n<=3))for(const H of raw.filter(G=>G.n<=3)) {
 const S=rooted(G), T=rooted(H), P=S.flatMap(({u})=>T.map(({u:v})=>[u,v]));
 for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){
   const [[u,v],[w,z]]=[P[i],P[j]], s=S[0].s,t=T[0].s;
   const u1=lineSig(disjoint(G,H,[P[i],P[j]])), b=Math.max(s,S[u].leaf,S[w].leaf)+Math.max(t,T[v].leaf,T[z].leaf)+1;
   if(u1>b)throw Error('FAIL two-cut');
   counts.doubles++;equality.doubles+=+(u1===b);
 }
}

console.log(JSON.stringify({connected:raw.length,rooted:rootlist.length,counts,equality},null,2));
