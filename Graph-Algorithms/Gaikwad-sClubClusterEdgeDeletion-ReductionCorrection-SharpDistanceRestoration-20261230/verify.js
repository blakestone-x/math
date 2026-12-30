'use strict';
const assert=require('assert');
class Graph {
 constructor(){this.adj=[];this.es=[];}
 v(){this.adj.push([]);return this.adj.length-1;}
 edge(u,v){const i=this.es.length;this.es.push([u,v]);this.adj[u].push([v,i]);this.adj[v].push([u,i]);return i;}
 path(u,v,L){let prev=u;const vs=[u];for(let j=1;j<L;j++){let w=this.v();this.edge(prev,w);vs.push(w);prev=w;}this.edge(prev,v);vs.push(v);return vs;}
 bfs(s,F=new Set()){const d=new Int32Array(this.adj.length).fill(-1),q=new Int32Array(this.adj.length);let l=0,r=1;q[0]=s;d[s]=0;while(l<r){const u=q[l++];for(const [v,i] of this.adj[u])if(!F.has(i)&&d[v]<0){d[v]=d[u]+1;q[r++]=v;}}return d;}
}
function build(n,edges,p,r,old,merge){
 const G=new Graph(),K=2*edges.length,alpha=old?2*(n*r)**2:2*n+4,W=Math.max(...edges.map(e=>e[2])),B=alpha*r+2*n,D=2*(n+1)*(alpha*W+2)+8,
 L2=2*D,L1=old?100*(n*r)**4-(alpha*r+2*n+2):L2+2*B,S=old?100*(n*r)**4:L1+L2+B;
 assert(!old||!merge);
 function robust(u,v,L){
   if(old){const vs=G.path(u,v,L);assert(L%2===0);for(let i=0;i<L;i+=2)for(let j=0;j<K+1;j++)G.path(vs[i],vs[i+2],2);return vs;}
   let first;for(let j=0;j<K+1;j++){const x=G.path(u,v,L);if(j===0)first=x;}return first;
 }
 const w=Array.from({length:n},()=>Array(n).fill(0));for(const [u,v,a] of edges)w[u][v]=w[v][u]=a;
 const group=merge&&p<n?G.v():null;
 const roots=[],tips=[],end=[],rtips=[],portal=Array.from({length:n},()=>Array(n).fill(null)),attach=Array.from({length:n},()=>Array(n).fill(null)),mid=Array.from({length:n},()=>Array(n).fill(null));
 const groupTip=group===null?null:G.v();if(group!==null)robust(group,groupTip,L1);
 for(let u=0;u<n;u++){
  const root=merge&&u>=p?group:G.v();roots.push(root);
  const tip=merge&&u>=p?groupTip:G.v();tips.push(tip);if(!(merge&&u>=p))robust(root,tip,L1);
  let x=root;
  for(let v=0;v<(u<p?n:p);v++){
   const y=G.v(),W=w[u][v];
   if(old||W){const z=G.v();portal[u][v]=z;attach[u][v]=[G.edge(x,z),G.edge(z,y)];}
   const q=robust(x,y,W?alpha*W:2);if(W)mid[u][v]=q[q.length>>1];x=y;
  }
  end.push(x);if(!old){let a=G.v();rtips.push(a);robust(x,a,L2);}
 }
 for(const [u,v] of edges)robust(portal[u][v],portal[v][u],2);
 return {G,attach,tips,rtips,mid,end,S,K,B,L1,L2,alpha};
}
function oriented(F,edges,A,m){const vals=Array(A.attach.length).fill(0);for(let i=0;i<edges.length;i++){const [x,y,w]=edges[i],u=m>>i&1?y:x,v=u===x?y:x;vals[u]+=w;for(const j of A.attach[u][v])F.add(j);}return vals;}
const es=[[0,1,1],[0,2,1],[1,2,1]],A=build(3,es,2,1,true,false);
let yesOrient=0, allBad=0, minPeak=Infinity;
for(let m=0;m<8;m++){
 const F=new Set(),vals=oriented(F,es,A,m);assert.strictEqual(F.size,6);
 let peak=0;for(let u=0;u<3;u++){const d=A.G.bfs(A.tips[u],F);peak=Math.max(peak,d[A.end[u]],...d.filter(x=>x>=0));}
 assert(peak>A.S);allBad++;
 if(vals.every(x=>x<=1)){yesOrient++;minPeak=Math.min(minPeak,peak);}
}
assert.strictEqual(yesOrient,2);assert.strictEqual(allBad,8);
console.log('Literal v5 triangle vertices:',A.G.adj.length);
console.log('All saturated orientations rejected:',allBad);
console.log('Valid MMO orientations:',yesOrient,'minimum left-tip eccentricity maximum:',minPeak,'threshold:',A.S);
let corrected=0;
for(const [n,edges,p,r] of [[2,[[0,1,1]],1,1],[3,es,2,1],[3,[[0,1,2],[0,2,1]],1,1],[3,[[0,1,2],[0,2,1]],1,2],[4,[[0,2,2],[0,3,1],[1,2,1],[1,3,2]],2,2]]){
 for(const merge of [false,true]){
  const C=build(n,edges,p,r,false,merge);
  for(let m=0;m<1<<edges.length;m++){
   const F=new Set(),vals=oriented(F,edges,C,m),good=vals.every(x=>x<=r);let ok=true;
   // Exact tip-tail inequalities enforce the reverse; test all endpoints and all actual core vertices from both types of tips.
   for(let u=0;u<n;u++){
    const dl=C.G.bfs(C.tips[u],F),dr=C.G.bfs(C.rtips[u],F);
    assert(dl[C.rtips[u]]>=0);
    let dm=0;for(const d of dl)dm=Math.max(dm,d);for(const d of dr)dm=Math.max(dm,d);
    if(dm>C.S)ok=false;
   }
   assert.strictEqual(ok,good);corrected++;
  }
 }
}
console.log('Corrected ordinary/merged orientation checks:',corrected);
function dists(n,es,mask){const a=Array.from({length:n},()=>[]);for(let i=0;i<es.length;i++)if(mask>>i&1){let [u,v]=es[i];a[u].push(v);a[v].push(u);}
 const D=[];let c=0;for(let x=0;x<n;x++){let d=Array(n).fill(-1),q=[x];d[x]=0;for(const u of q)for(const v of a[u])if(d[v]<0){d[v]=d[u]+1;q.push(v);}D.push(d);if(!d.slice(0,x).some(y=>y>=0))c++;}return [D,c];}
const pop=x=>x.toString(2).replace(/0/g,'').length;
let graphcuts=0, pairchecks=0,equalities=0;
for(let n=1;n<=5;n++){
 const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
 const pairmask=Array(1<<n).fill(0);
 for(let S=0;S<1<<n;S++)for(let i=0;i<es.length;i++){const [u,v]=es[i];if((S>>u&1)&&(S>>v&1))pairmask[S]|=1<<i;}
 for(let G=0;G<1<<es.length;G++){
  const [DG,cG]=dists(n,es,G);let t=4;
  for(let S=0;S<1<<n;S++)if(pop(S)>=4){
   const M=pairmask[S]&G;let deg=Array(n).fill(0);
   for(let i=0;i<es.length;i++)if(M>>i&1){const [u,v]=es[i];deg[u]++;deg[v]++;}
   if(deg.every((d,i)=>d===((S>>i&1)?2:0))){
    const [D]=dists(n,es,M),i=31-Math.clz32(S&-S);if(D[i].filter(v=>v>=0).length===pop(S))t=Math.max(t,pop(S)+1);
   }
  }
  for(let R=G;;R=(R-1)&G){const [DR,cR]=dists(n,es,R),bound=(t-3)*(pop(G^R)-cR+cG);assert(bound>=0);graphcuts++;
   for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(DR[u][v]>=0){assert(DR[u][v]-DG[u][v]<=bound);pairchecks++;if(bound>0&&DR[u][v]-DG[u][v]===bound)equalities++;}
   if(R===0)break;
  }
 }
}
console.log('All labeled graph/subgraph pairs n<=5:',graphcuts);
console.log('Connected-pair sharp inflation inequalities:',pairchecks);
console.log('Nonzero-bound equality cases:',equalities);
console.log('PASS');
