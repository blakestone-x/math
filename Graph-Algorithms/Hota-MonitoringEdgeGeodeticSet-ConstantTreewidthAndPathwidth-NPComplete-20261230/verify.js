// Exact finite diagnostic of the rectangle-visibility reduction.
// Run node verify.js. All graph edges are unit edges after actual subdivision.
// This test verifies the local visibility assertions, not the general theorem.
"use strict";
let seed=42;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let totals={instances:0,vertices:0,pointHubChecks:0,pointGuardChecks:0,pointTargetChecks:0,outsiderGuardChecks:0,slotAllGuardChecks:0,slotRoundingChecks:0,specialChecks:0};
function test(P,Q,k,R=4){
 let M=10*R+10,W=10*M,G=[],meta=[],term=[],slotGuards=[],rects=[],blocks=[],points=[];
 function add(m){let x=G.length;G.push([]);meta.push(m);return x}
 function link(a,b){G[a].push(b);G[b].push(a)}
 function path(a,b,len,m){let u=a;for(let t=1;t<len;t++){let v=add(m);link(u,v);u=v}link(u,b)}
 let h=Array.from({length:5},(_,j)=>add({kind:'hub',j})),b=add({kind:'special'}),z0=add({kind:'special'});term.push(z0);link(b,z0);
 let d=p=>[M,M+p[0],M-p[0],M+p[1],M-p[1]];
 for(let i=0;i<k;i++){
 let gs=Array.from({length:5},(_,j)=>add({kind:'guard',i,j})),zs=Array.from({length:5},(_,j)=>add({kind:'block',i,j}));
 term.push(...gs,...zs);blocks.push(...zs);slotGuards.push(gs);
 for(let j=0;j<5;j++){for(let l=0;l<5;l++)path(zs[j],h[l],l===j?1:M,{kind:'other'});link(zs[j],gs[j])}
 for(let p of P){let v=add({kind:'point',i,p});points.push(v);for(let j=0;j<5;j++){path(v,h[j],d(p)[j],{kind:'pointHub',i,v,j});path(v,gs[j],d(p)[j]+1,{kind:'pointGuard',i,v,j})}}
 }
 for(let q of Q){let a=add({kind:'target',q}),z=add({kind:'block'});term.push(a,z);blocks.push(z);rects.push(a);path(a,h[0],M,{kind:'other'});link(a,z);for(let j=1;j<5;j++){let w=[0,M-q[0],M+q[1],M-q[2],M+q[3]][j];path(z,h[j],w,{kind:'other'})}}
 for(let z of blocks)path(b,z,W,{kind:'special'});
 function bfs(s){let ds=new Int32Array(G.length);ds.fill(-1);let q=[s];ds[s]=0;for(let h=0;h<q.length;h++){let u=q[h];for(let v of G[u])if(ds[v]<0){ds[v]=ds[u]+1;q.push(v)}}return ds}
 let idx=new Map(term.map((x,i)=>[x,i])),D=term.map(bfs),HD=h.map(bfs),vis=Array.from({length:G.length},()=>new Uint8Array(term.length));
 for(let x=0;x<G.length;x++)for(let i=0;i<term.length;i++){let ok=true;for(let j=0;j<term.length;j++)if(i!==j&&D[j][x]+D[j][term[i]]===D[i][x]){ok=false;break}vis[x][i]=ok}
 const sees=(x,a)=>vis[x][idx.get(a)]===1;
 for(let v of points){let {p,i}=meta[v];for(let j=0;j<5;j++){if(HD[j][v]!==d(p)[j])throw Error("point hub");totals.pointHubChecks++;if(!sees(v,slotGuards[i][j]))throw Error("point guard");totals.pointGuardChecks++}
 for(let a of rects){let [l,u,L,U]=meta[a].q,inside=l<=p[0]&&p[0]<=u&&L<=p[1]&&p[1]<=U;if(sees(v,a)!==inside)throw Error("point target");totals.pointTargetChecks++}}
 for(let x=0;x<G.length;x++){let m=meta[x],inside=['point','pointHub','pointGuard','guard'].includes(m.kind);
 for(let i=0;i<k;i++){let gs=slotGuards[i];if(!inside||m.i!==i){for(let g of gs){if(sees(x,g))throw Error("outsider sees guard");totals.outsiderGuardChecks++}}else if(gs.every(g=>sees(x,g))){totals.slotAllGuardChecks++;if(m.kind!=='point'&&m.kind!=='pointGuard')throw Error("wrong selector");if(m.kind==='pointGuard')for(let a of rects){if(sees(x,a)&&!sees(m.v,a))throw Error("rounding");totals.slotRoundingChecks++}}}
 if(sees(x,z0)&&m.kind!=='special')throw Error("z0 outsider");
 if(m.kind==='special')for(let g of [...rects,...slotGuards.flat()]){if(sees(x,g))throw Error("special sees target");totals.specialChecks++}
 }
 for(let z of [...blocks,z0])if(!sees(b,z))throw Error("b coverage");
 totals.vertices+=G.length;totals.instances++;
}
for(let i=0;i<20;i++){let P=Array.from({length:2+rnd(3)},()=>[1+rnd(4),1+rnd(4)]);let Q=Array.from({length:2+rnd(3)},()=>{let a=1+rnd(4),b=1+rnd(4),c=1+rnd(4),d=1+rnd(4);return [Math.min(a,b),Math.max(a,b),Math.min(c,d),Math.max(c,d)]});test(P,Q,1+rnd(3))}
console.log(JSON.stringify(totals,null,2));
console.log("PASS: all exact finite visibility checks.");

