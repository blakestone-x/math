'use strict';const assert=require('node:assert/strict');const n=9,m=8,N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=1), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
const ids=new Map(edges.map((e,i)=>[key(...e),i])),bit=i=>1n<<BigInt(i),bits=edges.map((_,i)=>bit(i)),mc=(e,f)=>!dis(e,f)||cross(e,f),di=seq(2*n).map(a=>edges.map(([x,y])=>ids.get(key(mod(a+(a<n?x:-x)),mod(a+(a<n?y:-y))))));
function nbs(r){return seq(n).map(a=>r.U.reduce((z,e)=>e.includes(a)?z|(1<<(e[0]+e[1]-a)):z,0));}
function runs(mask){let rr=[];for(let i=0;i<n;i++)if((mask>>i&1)&&!(mask>>mod(i-1)&1)){let x=i,k=[];while(mask>>x&1){k.push(x);x=mod(x+1);}rr.push(k);}return rr;}
function profiles(r){let N=nbs(r),active=seq(n).filter(a=>N[a]),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?1:-1,cones={};for(let a of active){let v=r.U.filter(e=>!e.includes(a)).map(e=>e.map(x=>ord(a,x)).sort((a,b)=>a-b));let lo=Math.max(1,...v.map(p=>p[0])),hi=Math.min(n-1,...v.map(p=>p[1]));let wedge=[a,...seq(Math.max(0,hi-lo+1)).map(j=>mod(a+lo+j))];if(lo>hi){cones[a]=[];continue;}
cones[a]=runs(N[a]).map(run=>{let p=mod(run[0]-1),q=mod(run.at(-1)+1),ear=[p,...run,q];return pairs.map(([i,j])=>{let m=7;for(let vs of [ear,wedge]){let s=vs.map(k=>sign(i,j,k)),v=(s.includes(-1)?1:0)|(s.includes(1)?4:0);if(v==5||s.filter(x=>x==0).length>=2)v|=2;m&=v;}if(key(i,j)==key(p,q))m&=sign(i,j,run[0])==1?4:1;return m;});});}
let masks=new Set();function go(i,marks,sigs){if(i==active.length){masks.add(marks);return;}go(i+1,marks,sigs);let a=active[i],next=marks|(1<<a);if(N.some(z=>pc(z&next)>2))return;for(let row of cones[a]){let common=row.map((v,j)=>v&sigs[j]);if(common.every(v=>v))go(i+1,next,common);}}go(0,0,pairs.map(()=>7));return [...masks];}
function im(r,k){let U=r.U;function go(st,j){if(st.length==k)return true;for(;j<U.length;j++){let e=U[j];if(st.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...st,e],j+1))return true;}return false;}return go([],0);}
function dprofiles(r){let nbsA=nbs(r),has=im(r,2),rows=profiles(r);return rows.filter(s=>{if(pc(s)!=2||!has)return true;let [a,b]=seq(n).filter(i=>s>>i&1),common=nbsA[a]&nbsA[b];if(!common)return true;let P=seq(n).find(i=>common>>i&1),v=seq(n).map(i=>mod(i+P+1)).filter(i=>nbsA[P]>>i&1);return (v[0]==a||v[0]==b)&&(v.at(-1)==a||v.at(-1)==b);});}

const shapes=[
[[0,3],[0,4],[0,5],[0,6],[1,6],[2,6],[2,7],[3,8]],
[[0,3],[0,4],[0,5],[1,5],[2,5],[2,6],[2,7],[3,8]]];
const expected=[{adj:[[0,8],[2,3],[6,7],[7,8]],hull:[[1,5],[1,7],[2,8],[3,7],[4,8]],bound:17},
{adj:[[0,8],[2,3],[7,8]],hull:[[1,4],[1,6],[2,8],[3,7],[4,8]],bound:16}];
for(let index=0;index<shapes.length;index++){
 const r={U:shapes[index]}, U=r.U, unit=(a,b)=>U.some(e=>key(...e)==key(a,b));
 assert(im(r,2)); assert.equal(Math.max(...profiles(r).map(pc)),2);
 const adj=dprofiles(r).filter(x=>pc(x)==2).map(x=>seq(n).filter(i=>x>>i&1)).filter(([a,b])=>Math.min(ord(a,b),ord(b,a))==1).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
 const hull=pairs.filter(e=>!unit(...e)&&U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(g=>unit(...g))));
 const bound=hull.length+8+adj.length;
 assert.deepEqual(adj,expected[index].adj);assert.deepEqual(hull,expected[index].hull);assert.equal(bound,expected[index].bound);
 console.log(JSON.stringify({type:index+1,maximumInteriorDegree:2,inducedDiameterMatching:2,adjacentDoubles:adj,hullCandidates:hull,secondDistanceBound:bound}));
}
