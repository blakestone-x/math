// Exact finite gadget and composition diagnostic (not used as proof).
"use strict";
const assert=(b,msg)=>{if(!b)throw Error(msg)};
const key=(a,b)=>a<b?a+","+b:b+","+a;
function greedy(edges){const adj=new Map(),bits=[];const N=v=>{if(!adj.has(v))adj.set(v,new Set());return adj.get(v)};
 for(const [a,b] of edges){const A=N(a),B=N(b);const ok=![...A].some(z=>B.has(z));bits.push(+ok);if(ok){A.add(b);B.add(a)}}return bits}
class Builder{
 constructor(){this.edges=[];this.adj=[];this.live=[];this.expected=[]}
 newV(){const v=this.adj.length;this.adj.push(new Set());return v}
 edge(a,b,x){assert(a!==b&&!this.adj[a].has(b),"duplicate");this.adj[a].add(b);this.adj[b].add(a);this.edges.push([a,b]);this.expected.push(x);assert(this.adj[a].size<=5&&this.adj[b].size<=5,"degree");return this.edges.length-1}
 dist(p,q){let set=new Set(p),fr=p;for(let d=0;fr.length;d++){if(fr.some(v=>q.includes(v)))return d;const next=[];for(const v of fr)for(const w of this.adj[v])if(!set.has(w)){set.add(w);next.push(w)}fr=next}return Infinity}
 check(){for(let j=0;j<this.live.length;j++){const {p}=this.live[j];assert(this.adj[p[0]].size===3&&this.adj[p[1]].size===2,"port degree");for(let k=0;k<j;k++)assert(this.dist(p,this.live[k].p)>=4,"port dist")}}
 retire(o){this.live=this.live.filter(q=>q!==o)}
 activate(p,x){const o={p,x};this.live.push(o);return o}
 relay(a,b,x,flip=false){assert(this.adj[a].size<=3&&this.adj[b].size<=4,"relay degrees");const c=this.newV(),d=this.newV();this.edge(b,c,1);this.edge(a,c,1-x);this.edge(a,d,1);this.edge(c,d,x);if(!flip)return [c,d];const f=this.newV();this.edge(c,f,1);this.edge(d,f,1-x);return[d,f]}
 initial(x){const a=this.newV(),b=this.newV();if(!x){const c=this.newV();this.edge(a,c,1);this.edge(b,c,1)}this.edge(a,b,x);const o=this.activate(this.relay(a,b,x),x);this.check();return o}
 split(o){this.retire(o);const [a,b]=o.p,x=o.x,c=this.newV(),d=this.newV(),e=this.newV(),f=this.newV();const query=[[e,f,1],[a,d,1],[a,c,1],[b,c,1-x],[b,f,1],[c,f,x],[b,d,1-x],[c,e,1-x],[d,f,x]];for(const edge of query)this.edge(...edge);const P=this.relay(e,c,1-x,true),Q=this.relay(d,f,x);const U=this.activate(this.relay(...P,x),x),V=this.activate(this.relay(...Q,x),x);this.check();return[U,V]}
 nand(o,r){assert(o!==r&&this.dist(o.p,r.p)>=4,"NAND input separation");this.retire(o);this.retire(r);const [a,b]=o.p,[c,d]=r.p,w=b,x=1-o.x*r.x;
 for(const e of this.edges){for(let j=0;j<2;j++)if(e[j]===c)e[j]=w}
 for(const v of this.adj[c]){assert(v!==w&&!this.adj[w].has(v),"identification");this.adj[w].add(v);this.adj[v].delete(c);this.adj[v].add(w)}this.adj[c].clear();assert(this.adj[w].size===5,"NAND merge degree");this.edge(a,d,x);const out=this.activate(this.relay(d,a,x),x);this.check();return out}
 finish(){assert(new Set(this.edges.map(e=>key(...e))).size===this.edges.length,"simple output");const bits=greedy(this.edges);assert(bits.every((x,i)=>x===this.expected[i]),"global statuses");return bits}
}
for(let x=0;x<2;x++){const B=new Builder(),p=B.initial(x),[u,v]=B.split(p);B.finish();assert(u.x===x&&v.x===x,"split")}
for(let x=0;x<2;x++)for(let y=0;y<2;y++){const B=new Builder();const u=B.initial(x),v=B.initial(y);const w=B.nand(u,v);B.finish();assert(w.x===1-x*y,"NAND")}
let seed=0x31ab47f9;function rand(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)/4294967296}
let trials=0,maxV=0,maxE=0;
for(let rep=0;rep<60;rep++){
 const m=3+Math.floor(rand()*3),n=m+8+Math.floor(rand()*9),g=[];
 for(let i=m;i<n;i++)g.push([Math.floor(rand()*i),Math.floor(rand()*i)]);
 const use=Array(n).fill(0);for(const a of g)for(const j of a)use[j]++;use[n-1]++;
 for(let X=0;X<2**m;X++){
  const B=new Builder(),P=Array.from({length:n},()=>[]),val=[];
  function distribute(i,p){for(let k=1;k<use[i];k++){let[a,b]=B.split(p);P[i].push(a);p=b}if(use[i])P[i].push(p);else B.retire(p)}
  for(let i=0;i<n;i++){if(i<m){val.push((X>>i)&1);distribute(i,B.initial(val[i]))}else{const[a,b]=g[i-m];val.push(1-val[a]*val[b]);distribute(i,B.nand(P[a].shift(),P[b].shift()))}}
  const target=P[n-1].shift(),bits=B.finish(),targetIdx=B.edges.findIndex(e=>key(...e)===key(...target.p));assert(bits[targetIdx]===val[n-1],"readout");trials++;maxV=Math.max(maxV,B.adj.length);maxE=Math.max(maxE,B.edges.length)
 }
}
console.log("PASS 2 split cases, 4 NAND cases, "+trials+" full circuits (all input assignments); max created vertices "+maxV+", max edges "+maxE+".");
// PASS 2 split cases, 4 NAND cases, 1128 full circuits (all input assignments); max created vertices 330, max edges 682.
