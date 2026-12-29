// Run with node checker.js. Exact discrete diagnostics, not a substitute for proof.
// Exhaustive local matching/PM gadget up to 5 vertices and deterministic ring hosts.
"use strict";
let cases=0,verts=0,fibers=0,pairs=0,pcases=0,pverts=0;
function allmatch(N,E,req=0n){
  let adj=Array.from({length:N},()=>[]);
  E.forEach(([a,b],i)=>{adj[a].push([b,i]);adj[b].push([a,i])});
  let out=[];
  function rec(mask,use){
    if(!mask){out.push(use);return}
    let i=0;while(!(mask&(1n<<BigInt(i))))i++;
    let ns=mask^(1n<<BigInt(i));
    if(!(req&(1n<<BigInt(i))))rec(ns,use);
    for(let [j,e] of adj[i])if(ns&(1n<<BigInt(j)))rec(ns^(1n<<BigInt(j)),use|(1n<<BigInt(e)));
  }
  rec((1n<<BigInt(N))-1n,0n);return out;
}
function build(n,E,dummy){
  let inc=Array.from({length:n},()=>[]);
  E.forEach(([a,b],i)=>{inc[a].push(i);inc[b].push(i)});
  if(!dummy&&inc.some(a=>!a.length))return null;
  let N=0,port=[],internal=[],extras=[],R=0n,paths=[];
  for(let v=0;v<n;v++){
    let r=inc[v].length+(dummy?1:0),ids=Array.from({length:2*r-1},()=>N++);
    for(let j of ids)R|=1n<<BigInt(j);
    port[v]=ids.filter((_,j)=>j%2===0);paths[v]=ids;
    for(let j=0;j+1<ids.length;j++)internal.push([ids[j],ids[j+1]]);
    if(dummy)extras.push([ids.at(-1),N++]);
  }
  let edges=E.map(([a,b],i)=>[port[a][inc[a].indexOf(i)],port[b][inc[b].indexOf(i)]]);
  edges.push(...extras,...internal);return {N,R,edges,inc,port,paths};
}
function graphs(n,cb){
  let Eall=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)Eall.push([i,j]);
  for(let g=0;g<(1<<Eall.length);g++)cb(Eall.filter((_,i)=>g&(1<<i)));
}
for(let n=1;n<=5;n++)graphs(n,E=>{
  let m=E.length;
  for(let dummy of [true,false]){
    let a=build(n,E,dummy);if(!a)continue;
    let L=allmatch(n,E,dummy?0n:(1n<<BigInt(n))-1n),U=allmatch(a.N,a.edges,a.R);
    let proj=x=>x&((1n<<BigInt(m))-1n),map=new Map(U.map(x=>[proj(x).toString(),x]));
    if(L.length!==U.length||map.size!==U.length||L.some(x=>!map.has(x.toString())))throw Error("bijection");
    if(dummy){cases++;verts+=L.length}else{pcases++;pverts+=L.length}
    for(let x of L){
      let y=map.get(x.toString());
      for(let v=0;v<n;v++){
        let chosen=a.inc[v].findIndex(e=>(x>>BigInt(e))&1n);
        if(chosen<0){if(!dummy)throw Error("perfect");chosen=a.inc[v].length}
        for(let i=0;i<a.paths[v].length-1;i++){
          let e=a.edges.findIndex(z=>z[0]===a.paths[v][i]&&z[1]===a.paths[v][i+1]);
          let expected=(i%2===0&&chosen>i/2)||(i%2===1&&chosen<=(i-1)/2);
          if(Boolean(y&(1n<<BigInt(e)))!==expected)throw Error("map");
        }
      }
    }
    if(dummy&&n<=4){
      let by1=new Map(),by2=new Map();
      let enc=(x,N)=>Array.from({length:N},(_,i)=>Number((x>>BigInt(i))&1n));
      for(let i=0;i<L.length;i++)for(let j=i;j<L.length;j++){
        let x=L[i],z=L[j],y=map.get(x.toString()),w=map.get(z.toString());
        let e1=enc(x,m),e2=enc(z,m),f1=enc(y,a.edges.length),f2=enc(w,a.edges.length);
        let k1=e1.map((v,t)=>v+e2[t]).join(""),k2=f1.map((v,t)=>v+f2[t]).join("");
        if(by1.has(k1)&&by1.get(k1)!==k2||by2.has(k2)&&by2.get(k2)!==k1)throw Error("fiber");
        by1.set(k1,k2);by2.set(k2,k1);pairs++;
      }
      fibers+=by1.size;
    }
  }
});
console.log({cases,verts,pcases,pverts,pairs,fibers});

function ring(n,E,even){
  let adj=Array.from({length:n},()=>[]);
  for(let [a,b] of E){adj[a].push(b);adj[b].push(a)}
  if(adj.some(x=>!x.length||x.length>3))return null;
  let seen=new Set([0]),stack=[0];
  while(stack.length){let x=stack.pop();for(let y of adj[x])if(!seen.has(y)){seen.add(y);stack.push(y)}}
  if(seen.size<n)return null;
  if(even&&n%2)throw Error("even order required");
  let p=even?8:6,origEdges=new Map(),N=n,B=[],next=new Map();
  for(let [a,b] of E){
    let A=[a,...Array.from({length:p},()=>N++),b];
    origEdges.set(a+","+b,A);origEdges.set(b+","+a,A.slice().reverse());
    for(let i=0;i<p+1;i++)B.push([A[i],A[i+1]]);
  }
  for(let v=0;v<n;v++)for(let i=0;i<adj[v].length;i++){
    let u=adj[v][i],w=adj[v][(i+1)%adj[v].length];next.set(u+","+v,v+","+w);
  }
  let darts=[...next.keys()],done=new Set(),F=[],faceOf=new Map(),oldUsed=new Set();
  for(let d of darts){
    if(done.has(d))continue;
    let st=d,X=[];
    do{
      done.add(d);faceOf.set(d,F.length);
      let [a,b]=d.split(",").map(Number),A=origEdges.get(d);
      for(let i=1;i<=p;i++)X.push({v:A[i],active:i%2===1});
      if(!oldUsed.has(b)){
        oldUsed.add(b);for(let z=adj[b].length;z<3;z++)X.push({v:b,active:true});
      }
      d=next.get(d);
    }while(d!==st);
    F.push(X);
  }
  const planar=n-E.length+F.length===2;
  let corrections=0;
  if(even){
    let dual=Array.from({length:F.length},()=>[]);
    for(let [a,b] of E){
      let x=a+","+b,y=b+","+a,i=faceOf.get(x),j=faceOf.get(y);
      if(i!==j){dual[i].push([j,x]);dual[j].push([i,y])}
    }
    let order=[0],parent=new Map([[0,null]]);
    for(let i=0;i<order.length;i++){let u=order[i];for(let [v,d] of dual[u])if(!parent.has(v)){parent.set(v,[u,d]);order.push(v)}}
    if(order.length!==F.length)throw Error("dual disconnected");
    for(let i=order.length-1;i>0;i--){
      let u=order[i];if(F[u].filter(x=>x.active).length%2){
        let [p,d]=parent.get(u),A=origEdges.get(d),v=A[2];
        let z=F[u].find(x=>x.v===v&&x.active),w=F[p].find(x=>x.v===v&&!x.active);
        if(!z||!w)throw Error("stub switch");
        z.active=false;w.active=true;corrections++;
      }
    }
  }
  F=F.map(A=>A.filter(x=>x.active).map(x=>x.v));
  if(F.some(x=>x.length<3||(even&&(x.length<4||x.length%2))))throw Error("face size/parity");
  for(let X of F){
    let Y=X.map(()=>N++);
    for(let i=0;i<X.length;i++){B.push([Y[i],Y[(i+1)%X.length]]);B.push([X[i],Y[i]])}
  }
  let H=Array.from({length:N},()=>[]);
  for(let [a,b] of B){H[a].push(b);H[b].push(a)}
  if(H.some(x=>x.length!==3||new Set(x).size!==3))throw Error("not simple cubic");
  let tests=0;
  function chk(a,b){
    let start=0;while(start===a||start===b)start++;
    let S=new Uint8Array(N),todo=[start],num=1;S[start]=1;
    while(todo.length){let v=todo.pop();for(let w of H[v])if(w!==a&&w!==b&&!S[w]){S[w]=1;num++;todo.push(w)}}
    if(num!==N-(a>=0?1:0)-(b>=0?1:0))throw Error("disconnect");
    tests++;
  }
  chk(-1,-1);
  for(let a=0;a<N;a++){chk(a,-1);for(let b=a+1;b<N;b++)chk(a,b)}
  return {planar,N,faces:F.length,tests,corrections};
}
let seed=1947;
function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
function randomGraph(n){
  let E=[],d=Array(n).fill(0);
  for(let i=1;i<n;i++){let a=rnd(i);while(d[a]>=3)a=rnd(i);E.push([a,i]);d[a]++;d[i]++}
  for(let i=0;i<20;i++){let a=rnd(n),b=rnd(n);if(a!==b&&d[a]<3&&d[b]<3&&!E.some(([x,y])=>(x===a&&y===b)||(x===b&&y===a))){E.push([a,b]);d[a]++;d[b]++}}
  return E;
}
function ringSuite(even){
  let count=0,planarCount=0,vertices=0,faces=0,delTests=0,corrections=0;
  const add=(n,E)=>{let r=ring(n,E,even);if(!r)return;count++;planarCount+=Number(r.planar);vertices+=r.N;faces+=r.faces;delTests+=r.tests;corrections+=r.corrections};
  for(let n=2;n<=(even?4:5);n++)if(!even||n%2===0)graphs(n,E=>add(n,E));
  seed=1947;
  for(let t=0;t<(even?50:150);t++){let n=even?6+2*(t%3):6+t%6;add(n,randomGraph(n))}
  console.log({even,count,planarCount,vertices,faces,delTests,corrections});
}
ringSuite(false);ringSuite(true);