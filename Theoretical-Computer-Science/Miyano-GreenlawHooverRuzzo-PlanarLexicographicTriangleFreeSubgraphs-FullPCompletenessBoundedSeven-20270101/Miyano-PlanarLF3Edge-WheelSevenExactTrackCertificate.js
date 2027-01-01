// Exact finite gadget and composition diagnostic (not used as proof).
"use strict";
const assert=(b,msg)=>{if(!b)throw Error(msg)};
const key=(a,b)=>a<b?a+","+b:b+","+a;
function greedy(edges){const adj=new Map(),bits=[];const N=v=>{if(!adj.has(v))adj.set(v,new Set());return adj.get(v)};
 for(const [a,b] of edges){const A=N(a),B=N(b);const ok=![...A].some(z=>B.has(z));bits.push(+ok);if(ok){A.add(b);B.add(a)}}return bits}
class Builder{
 constructor(){this.edges=[];this.adj=[];this.live=[];this.expected=[]}
 newV(){const v=this.adj.length;this.adj.push(new Set());return v}
 edge(a,b,x){assert(a!==b&&!this.adj[a].has(b),"duplicate");this.adj[a].add(b);this.adj[b].add(a);this.edges.push([a,b]);this.expected.push(x);assert(this.adj[a].size<=7&&this.adj[b].size<=7,"degree");return this.edges.length-1}
 dist(p,q){let set=new Set(p),fr=p;for(let d=0;fr.length&&d<4;d++){if(fr.some(v=>q.includes(v)))return d;const next=[];for(const v of fr)for(const w of this.adj[v])if(!set.has(w)){set.add(w);next.push(w)}fr=next}return Infinity}
 check(){for(let j=0;j<this.live.length;j++){const {p}=this.live[j];assert(this.adj[p[0]].size===3&&this.adj[p[1]].size===2,"port degree");for(let k=0;k<j;k++)assert(this.dist(p,this.live[k].p)>=4,"port dist")}}
 retire(o){this.live=this.live.filter(q=>q!==o)}
 activate(p,x){const o={p,x};this.live.push(o);return o}
 relay(a,b,x,flip=false){assert(this.adj[a].size<=5&&this.adj[b].size<=6,"relay degrees");const c=this.newV(),d=this.newV();this.edge(b,c,1);this.edge(a,c,1-x);this.edge(a,d,1);this.edge(c,d,x);if(!flip)return [c,d];const f=this.newV();this.edge(c,f,1);this.edge(d,f,1-x);return[d,f]}
 initial(x){const a=this.newV(),b=this.newV();if(!x){const c=this.newV();this.edge(a,c,1);this.edge(b,c,1)}this.edge(a,b,x);const o=this.activate(this.relay(a,b,x),x);this.check();return o}
 split(o){this.retire(o);const x=o.x,v=[o.p[1],o.p[0]];while(v.length<6)v.push(this.newV());const seq=[[1,3,1],[0,3,1-x],[3,4,1],[0,4,x],[4,5,1],[0,5,1-x],[5,2,1],[0,2,x],[1,2,1-x]];for(const[a,b,q]of seq)this.edge(v[a],v[b],q);const P=this.relay(v[2],v[0],x),Q=this.relay(v[2],v[1],1-x,true);const U=this.activate(this.relay(...P,x),x),V=this.activate(this.relay(...Q,x),x);this.check();return [U,V]}
 pass(o,flip=false){this.retire(o);let p=this.relay(...o.p,o.x,flip);let r=this.activate(p,flip?1-o.x:o.x);this.check();return r}

 nand(o,r){assert(o!==r&&this.dist(o.p,r.p)>=4,"NAND input separation");this.retire(o);this.retire(r);const [a,b]=o.p,[c,d]=r.p,w=b,x=1-o.x*r.x;
 for(const e of this.edges){for(let j=0;j<2;j++)if(e[j]===c)e[j]=w}
 for(const v of this.adj[c]){assert(v!==w&&!this.adj[w].has(v),"identification");this.adj[w].add(v);this.adj[v].delete(c);this.adj[v].add(w)}this.adj[c].clear();assert(this.adj[w].size<=6,"NAND merge degree");this.edge(a,d,x);const out=this.activate(this.relay(d,a,x),x);this.check();return out}
 finish(){assert(new Set(this.edges.map(e=>key(...e))).size===this.edges.length,"simple output");const bits=greedy(this.edges);assert(bits.every((x,i)=>x===this.expected[i]),"global statuses");return bits}
}

// Exact integer straight-line planar drawing of the raw wheel splitter.
const raw=[[0,1],[1,3],[0,3],[3,4],[0,4],[4,5],[0,5],[5,2],[0,2],[1,2]];
const pos=[[0,0],[243,0],[0,243],[81,81],[27,108],[9,117]];
const ori=(a,b,c)=>(pos[b][0]-pos[a][0])*(pos[c][1]-pos[a][1])-(pos[b][1]-pos[a][1])*(pos[c][0]-pos[a][0]);
function on(a,b,c){return ori(a,b,c)===0&&[0,1].every(j=>Math.min(pos[a][j],pos[b][j])<=pos[c][j]&&pos[c][j]<=Math.max(pos[a][j],pos[b][j]))}
for(const[a,b]of raw)for(let c=0;c<6;c++)if(c!==a&&c!==b)assert(!on(a,b,c),"spurious point-edge incidence");
for(let i=0;i<raw.length;i++)for(let j=0;j<i;j++){const[a,b]=raw[i],[c,d]=raw[j];if(new Set([a,b,c,d]).size===4)assert(!(ori(a,b,c)*ori(a,b,d)<0&&ori(c,d,a)*ori(c,d,b)<0),"crossing")}
function xor(B,a,b){const [a1,a2]=B.split(a),[b1,b2]=B.split(b),u=B.nand(a1,b1),[u1,u2]=B.split(u),v=B.nand(a2,u1),w=B.nand(b2,u2);return B.nand(v,w)}
function ctop(B,a,b){const [p,q]=B.split(a);return [p,xor(B,q,b)]}
function cbot(B,a,b){const [q,p]=B.split(b);return [xor(B,a,q),p]}
function swap(B,a,b){[a,b]=ctop(B,a,b);[a,b]=cbot(B,a,b);return ctop(B,a,b)}
function overwrite(B,a,b,z){B.retire(z);const [a0,a1]=B.split(a),[b0,b1]=B.split(b),g=B.nand(a1,b1),[p,q]=swap(B,g,b0);return[a0,p,q]}
for(let x=0;x<2;x++){const B=new Builder(),[u,v]=B.split(B.initial(x));B.finish();assert(u.x===x&&v.x===x,"split")}
for(let x=0;x<2;x++)for(let y=0;y<2;y++){const B=new Builder(),[u,v]=swap(B,B.initial(x),B.initial(y));B.finish();assert(u.x===y&&v.x===x,"swap")}
const circuits=[[[0,1]],[[1,0],[2,1]],[[0,0],[1,2],[3,0]],[[1,0],[2,2],[0,3],[4,1]]];
let trials=0,maxV=0,maxE=0;
for(const g of circuits){const m=2,n=m+g.length;
 for(let X=0;X<2**m;X++){const B=new Builder(),P=[],val=[];for(let i=0;i<n;i++){val[i]=i<m?(X>>i)&1:0;P[i]=B.initial(val[i])}
 const lists=[];
 function adjacent(k){[P[k],P[k+1]]=swap(B,P[k],P[k+1]);for(let i=0;i<n;i++)if(i!==k&&i!==k+1)P[i]=B.pass(P[i])}
 function move(from,to){for(let k=from-1;k>=to;k--){adjacent(k);lists.push(k)}}
 for(let j=m;j<n;j++){let[a,b]=g[j-m];val[j]=1-val[a]*val[b];lists.length=0;
 if(a===b){move(a,0);move(j,1);B.retire(P[1]);let[u,v]=B.split(P[0]);P[0]=u;P[1]=B.pass(v,true);for(let i=2;i<n;i++)P[i]=B.pass(P[i])}
 else {move(a,0);move(b<a?b+1:b,1);move(j,2);[P[0],P[1],P[2]]=overwrite(B,P[0],P[1],P[2]);for(let i=3;i<n;i++)P[i]=B.pass(P[i])}
 for(let k=lists.length-1;k>=0;k--)adjacent(lists[k]);
 assert(P.every((p,i)=>p.x===val[i]),"track state");
 }
 const bits=B.finish();assert(P.every((p,i)=>bits[B.edges.findIndex(e=>key(...e)===key(...p.p))]===val[i]),"final readout");trials++;maxV=Math.max(maxV,B.adj.length);maxE=Math.max(maxE,B.edges.length)
 }
}
console.log("PASS raw wheel planar integer embedding, 2 splitter and 4 swap assignments, "+trials+" full track circuits; max created vertices "+maxV+", max edges "+maxE+".");

// PASS raw wheel planar integer embedding, 2 splitter and 4 swap assignments, 16 full track circuits; max created vertices 7088, max edges 15056.
