'use strict';
// Independent exhaustive search: enumerate the omitted literal vertices.  No use of
// connector/gate classification by the optimizer.  It only uses the visibly
// disjoint 8-cycles as a necessary pruning condition.
const assert = require('node:assert/strict');
function make(k, mode, colors) {
  const edges=[], rings=[], host=[]; let n=4*k;
  const pair=u=>{ edges.push([2*u,2*u+1]); };
  for(let i=0;i<k;i++) {
    const R=[];
    for(let h=0;h<4;h++) {
      const u=4*i+h,v=4*i+(h+1)%4;pair(u);
      R.push(2*u,2*u+1); edges.push([2*u+1,2*v]);host.push([u,v]);
    }
    rings.push(R);
  }
  for(let i=0;i<k;i++){
    const u=4*i+2,v=4*((i+1)%k),x=2*u+colors[i][1],y=2*v+colors[(i+1)%k][0];
    if(mode[i]==='D'){edges.push([x,y]);host.push([u,v]);}
    else {const w=n++;pair(w);edges.push([x,2*w],[2*w+(mode[i]==='T'?1:0),y]);host.push([u,w],[w,v]);}
  }
  const N=2*n,adj=Array.from({length:N},()=>[]);
  for(const [u,v] of edges){adj[u].push(v);adj[v].push(u);}
  assert(adj.every(a=>a.length<=3));
  return {n,N,adj,rings,host};
}
function girth(adj){
  let best=Infinity;
  for(let u=0;u<adj.length;u++) for(let v of adj[u]) if(u<v){
    let q=[u],d=new Int16Array(adj.length);d.fill(-1);d[u]=0;
    for(let t=0;t<q.length;t++){let x=q[t];for(let y of adj[x]){
      if((x===u&&y===v)||(x===v&&y===u)||d[y]!==-1)continue;
      d[y]=d[x]+1;q.push(y);
    }}if(d[v]>=0)best=Math.min(best,d[v]+1);
  }return best;
}
function exact(g){
  const {n,N,rings,adj}=g,R=rings.length,ring=new Int16Array(N);ring.fill(-1);
  rings.forEach((v,j)=>v.forEach(x=>ring[x]=j));
  const gone=new Uint8Array(N),hits=new Int16Array(R);let checked=0;
  const test=()=>{
    checked++;
    // First check induced acyclicity, separately from perfect matchability.
    const seen=new Uint8Array(N);
    const dfs=(x,p)=>{seen[x]=1;for(let y of adj[x])if(!gone[y]&&y!==p){
      if(seen[y]||!dfs(y,x))return false;
    }return true;};
    for(let v=0;v<N;v++)if(!gone[v]&&!seen[v]&&!dfs(v,-1))return false;
    // On a forest a leaf has a unique partner. Isolated retained vertices fail.
    const used=gone.slice();while(true) {
      let x=-1,y=-1,any=false;
      for(let v=0;v<N;v++)if(!used[v]){any=true;const ns=adj[v].filter(t=>!used[t]);
        if(!ns.length)return false;if(ns.length===1){x=v;y=ns[0];break;}
      }if(!any)return true;assert(x>=0);used[x]=used[y]=1;
    }
  };
  function holes(start,want,need){
    if(need>want||N-start<want)return false;
    for(let j=0;j<R;j++)if(!hits[j]&&rings[j][rings[j].length-1]<start)return false;
    if(!want)return test();
    for(let x=start;x<=N-want;x++){let j=ring[x],fresh=j>=0&&hits[j]===0;
      gone[x]=1;if(j>=0)hits[j]++;let ok=holes(x+1,want-1,need-(fresh?1:0));if(j>=0)hits[j]--;gone[x]=0;if(ok)return true;
    }return false;
  }
  for(let d=0;d<=n;d++)if(holes(0,2*d,R))return [n-d,checked];throw Error('empty induced forest was missed');
}
function run(){
  for(let mask=0;mask<8;mask++){
    let mode=Array.from({length:3},(_,i)=>mask>>i&1?'T':'B').join(''),g=make(3,mode,['00','00','00'].map(x=>[+x[0],+x[1]])),[score,checks]=exact(g);
    assert.equal(score,mask?13:12);assert(girth(g.adj)>=7);
    console.log(mode,'same-gates',g.n,girth(g.adj),score,checks);
  }
  for(let [mode,opposite,want] of [['DDDD',0,13],['DDDD',1,14],['TBTB',0,17],['TBTB',1,18],['TBBB',0,17]]){
    let colors=Array.from({length:4},(_,i)=>[0,+(!!opposite&&i===0)]),g=make(4,mode,colors),[v,checks]=exact(g);assert.equal(v,want);assert(girth(g.adj)>=7);
    console.log(mode,opposite?'one-opposite':'same-gates',g.n,girth(g.adj),v,checks);
  }
}
run();
