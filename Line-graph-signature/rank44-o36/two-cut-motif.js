"use strict";
const N=6,P=[];for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)P.push([a,b]);
const tri=[];for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)for(let c=b+1;c<N;c++)tri.push([a,b,c]);
function key(A){
 const perm=[],seen=Array(N).fill(false);let best=Infinity;
 function go(){if(perm.length===N){let m=0,k=0;for(const[a,b]of P){m|=(A[perm[a]]>>perm[b]&1)<<k;k++;}best=Math.min(best,m);return;}
  for(let a=0;a<N;a++)if(!seen[a]){seen[a]=true;perm.push(a);go();perm.pop();seen[a]=false;}}
 go();return best;
}
let shapes=new Map(),accepted=0;
for(let m=0;m<1<<P.length;m++){
 const A=Array(6).fill(0),E=P.filter((_,i)=>m>>i&1);
 for(const[a,b]of E){A[a]|=1<<b;A[b]|=1<<a;}
 if(tri.some(([a,b,c])=>(A[a]>>b&1)&&(A[a]>>c&1)&&(A[b]>>c&1)))continue;
 const T=tri.filter(([a,b,c])=>!(A[a]>>b&1)&&!(A[a]>>c&1)&&!(A[b]>>c&1));
 if(24-2*E.length-3*T.length<2)continue;
 let d=Array(6).fill(0);for(const[a,b]of E){d[a]++;d[b]++;}for(const z of T)for(const a of z)d[a]++;
 if(d.some(z=>z>4))continue;
 accepted++;
 let c=key(A);if(!shapes.has(c))shapes.set(c,{A,E,T});
}
// Separate endpoint audit: ignore the search's union-find state, retain both port
// owners, and count edges in each induced endpoint component.
function independentAudit(A,M,ordinary,n){
  if(M.length!==7)return false;
  const degree=Array(n).fill(0),P=new Set();
  for(const[a,b]of ordinary){degree[a]++;degree[b]++;}
  for(let v=0;v<n;v++)if(degree[v]===2)P.add(v);
  for(const[a,b]of M){
    if(!A[a].includes(b)||P.has(a)||P.has(b))return false;
    P.add(a);P.add(b);
  }
  const seen=new Set();
  for(const s of P)if(!seen.has(s)){
    const Q=[s];seen.add(s);let sum=0;
    for(let j=0;j<Q.length;j++)for(const b of A[Q[j]])if(P.has(b)){
      sum++;
      if(!seen.has(b)){seen.add(b);Q.push(b);}
    }
    if(sum!==2*(Q.length-1))return false;
  }
  return true;
}
function realize({E,T}){
 const n=12+T.length,A=Array(n).fill(0),d=Array(n).fill(0),edges=[];
 function push(a,b){A[a]|=1<<b;A[b]|=1<<a;d[a]++;d[b]++;edges.push([a,b]);}
 function pop(a,b){A[a]^=1<<b;A[b]^=1<<a;d[a]--;d[b]--;edges.pop();}
 function possible(a,b){
  if(d[a]===3||d[b]===3||A[a]>>b&1)return false;
  let x=1<<a,F=x;
  for(let j=0;j<4&&F;j++){let L=0;for(let c=0;c<n;c++)if(F>>c&1)L|=A[c];F=L&~x;if(F>>b&1)return false;x|=F;}
  return true;
 }
 for(let j=0;j<6;j++)push(2*j,2*j+1);
 const done=Array(6).fill(0),ip=[];
 for(let j=0;j<T.length;j++)for(const a of T[j])ip.push([a,12+j]);
 let nodes=0,ends=0,tried=0;
 const outMain=[];
 function decorated(){
  const EE=edges.slice(),out=[];
  function rec(j){
    if(j===T.length){
      tried++;
      const n1=n+T.length,A1=Array.from({length:n1},()=>[]);
      for(let i=0;i<EE.length;i++){
        const [a,b]=EE[i],w=out.indexOf(i);
        if(w<0){A1[a].push(b);A1[b].push(a);}else{A1[a].push(n+w);A1[b].push(n+w);A1[n+w].push(a,b);}
      }
      for(let u=0;u<n1;u++){
        const dd=Array(n1).fill(-1),P=Array(n1).fill(-1),Q=[u];dd[u]=0;
        for(let k=0;k<Q.length;k++)for(const w of A1[Q[k]]){const v=Q[k];if(dd[w]<0){dd[w]=dd[v]+1;P[w]=v;Q.push(w);}else if(P[w]!==v&&P[v]!==w&&dd[v]+dd[w]+1<7)return false;}
      }
      const matches=(()=>{
        const D=Array(n).fill(0);for(const [a,b]of EE){D[a]++;D[b]++;}
        const forbidden=D.reduce((f,d,i)=>d===2?f|(1<<i):f,0),F=[];
        for(let a=0;a<n1;a++)for(const b of A1[a])if(a<b)F.push([a,b]);
        if(n!==16 || d.length!==16 || D.filter(x=>x===2).length!==2 || D.some(x=>x!==2&&x!==3)) throw Error("wrong two-cut motif");
        const choose=(i,V,k,W)=>{if(!k){V|=forbidden;const p=Array.from({length:n1},(_,x)=>x),r=x=>{while(p[x]!==x)x=p[x];return x;};for(const[a,b]of F)if((V>>a&1)&&(V>>b&1)){const u=r(a),v=r(b);if(u===v)return null;p[u]=v;}return W;}
          for(let j=i;j<F.length;j++){const [a,b]=F[j],x=(1<<a)|(1<<b);if(!(x&(V|forbidden))){const q=choose(j+1,V|x,k-1,[...W,F[j]]);if(q)return q;}}return null;};
        return choose(0,0,7,[]);
      })();
      if(!matches || !independentAudit(A1,matches,EE,n))throw Error("literal co-addable-port witness failed");
      outMain.push(matches);
      return false;
    }
    for(let i=EE.length-3*T.length+3*j;i<EE.length-3*T.length+3*j+3;i++){out.push(i);if(rec(j+1))return true;out.pop();}return false;
  }
  return rec(0);
 }
 function ports(i){
  if(i===ip.length){ends++;decorated();return false;}
  const [a,b]=ip[i];
  for(let x=0;x<2;x++){const u=2*a+x;if(!possible(u,b))continue;push(u,b);if(ports(i+1))return true;pop(u,b);}
  return false;
 }
 function finish(i){
  nodes++;
  if(i===E.length)return ports(0);
  const [a,b]=E[i],da=done[a]++,db=done[b]++;
  for(let x=0;x<(da?2:1);x++)for(let y=0;y<(db?2:1);y++){
    const u=2*a+x,v=2*b+y;
    if(!possible(u,v))continue;
    push(u,v);if(finish(i+1))return true;pop(u,v);
  }
  done[a]--;done[b]--;return false;
 }
 finish(0);return {nodes,ends,tried,decorated:outMain.length};
}

if(accepted!==1635||shapes.size!==8)throw Error("ordinary adjacency census");
const expected={692:[26,1,81,0],700:[69,5,135,0],920:[30,26,2106,88],922:[67,8,216,0],956:[163,4,36,0],1880:[94,20,180,0],1884:[150,8,72,0],2012:[256,6,54,0]};
console.log(JSON.stringify({accepted,shapes:shapes.size}));
for(const [key,J] of [...shapes].sort((a,b)=>a[0]-b[0])){
  const r=realize(J);
  if(JSON.stringify([r.nodes,r.ends,r.tried,r.decorated])!==JSON.stringify(expected[key]))throw Error("motif replay "+key+" "+JSON.stringify(r));
  console.log(JSON.stringify({key,mutual:J.E.length,triples:J.T.length,...r}));
}
