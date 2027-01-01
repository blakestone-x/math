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

// Force long inter-module wires, then reject any K3,3 in the full graph.
for(let X=0;X<4;X++){
 const B=new Builder(),a=B.initial(X&1),b=B.initial((X>>1)&1),[a1,a2]=B.split(a);
 function stretch(p){for(let j=0;j<72;j++)p=B.pass(p);return p}
 const u=B.nand(stretch(a1),stretch(b)),[u1,u2]=B.split(u),v=B.nand(stretch(a2),stretch(u1)),[v1,v2]=B.split(v),w=B.nand(stretch(u2),stretch(v1));B.retire(v2);B.finish();
 const trip=new Map();for(let i=0;i<B.adj.length;i++){const ns=[...B.adj[i]].sort((a,b)=>a-b);for(let a=0;a<ns.length;a++)for(let b=a+1;b<ns.length;b++)for(let c=b+1;c<ns.length;c++){let k=[ns[a],ns[b],ns[c]].join(",");trip.set(k,(trip.get(k)||0)+1);assert(trip.get(k)<=2,"K3,3")}}
}
console.log("PASS 4 long-wire core circuits; no K3,3 subgraph, exact all edge statuses.");

// PASS 4 long-wire core circuits; no K3,3 subgraph, exact all edge statuses.
