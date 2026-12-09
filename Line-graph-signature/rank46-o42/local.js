"use strict";
// No host graph census: rank-five core kernels on eight branch vertices,
// bounded ordinary shore patterns, and literal matchings on those patterns.
function rankShapeKernel(j,maxMarks){
const profile=[]; const n=2*j, degree=Array(n).fill(0), M=Array.from({length:n},()=>Array(n).fill(0));
let graphs=0, weighted=0, fail=0, minimum=9, first=null;
function kernel(){
 const E=[];
 for(let u=0;u<n;u++)for(let v=u;v<n;v++)for(let k=0;k<M[u][v];k++)E.push([u,v]);
 const incident=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{incident[u].push(i);if(v!==u)incident[v].push(i);});
 const check=new Set([0]);for(const u of check)for(const i of incident[u]){const [a,b]=E[i];check.add(a+b-u);}
 if(check.size!==n)return; if(E.some(([u,v])=>u===v))return; for(let ban=0;ban<E.length;ban++){const z=new Set([0]);for(const u of z)for(const i of incident[u])if(i!==ban){const [a,b]=E[i];z.add(a+b-u);}if(z.size!==n)return;} graphs++;
 const cyc=new Map();
 function cycle(v,S,P){const a=S[0];for(const i of incident[v]){
   if(P.includes(i))continue;
   const [u,w]=E[i], y=u+w-v;
   if(y===a){const ids=[...P,i].sort((a,b)=>a-b);cyc.set(ids.join(),ids);continue;}
   if(y<a||S.includes(y))continue;
   cycle(y,[...S,y],[...P,i]);
 }}
 for(let a=0;a<n;a++)cycle(a,[a],[]);
 const L=E.length,C=Array.from({length:L},()=>[]),cycles=[...cyc.values()];
 for(const c of cycles)C[c.at(-1)].push(c);
 const len=Array(L).fill(0); const base=E.map(([u,v])=>u===v?6:1);const extra=base.reduce((a,b)=>a+b,0);if(extra>maxMarks)return;const positives=cycles.filter(c=>c.reduce((p,i)=>p+base[i],0)<6);const rem=Array(L+1).fill(0);for(let i=L-1;i>=0;i--)rem[i]=rem[i+1]+base[i];
 let cuts=null;
 function getCuts(){const cuts=[];
 for(let mask=0;mask<1<<L;mask++){
  let k=0;for(let v=mask;v;v&=v-1)k++;
  if(k!==j)continue;
  const con=new Set([0]);
  for(const u of con)for(const i of incident[u])if(!(mask>>i&1)){
   const [a,b]=E[i];con.add(a+b-u);
  }
  if(con.size===n)cuts.push(mask);
 }return cuts;}
 function go(i,left){
  const avail=left-rem[i];if(avail<0)return;
  const work=[];for(const c of positives){let m=0,tot=0;for(const k of c){tot+=k<i?len[k]:base[k];if(k>=i)m|=1<<k;}if(tot<6){if(!m||6-tot>avail)return;work.push([m,6-tot]);}}work.sort((x,y)=>y[1]-x[1]);let chosen=0,cost=0;for(const [m,c] of work)if(!(m&chosen)){chosen|=m;cost+=c;if(cost>avail)return;}
  if(i===L){

   const ord=maxMarks-left-j;
   if(ord<[12,13][0])return;
   weighted++;
   const G=[]; let cur=n;
   for(let i=0;i<L;i++){let [u,v]=E[i];for(let x=1;x<len[i];x++){G.push([u,cur]);u=cur++;}G.push([u,v]);}
   if(cur!==ord)throw Error([cur,ord]);
   if(cur===12)profile.push(G);
   return;
  }
  const [u,v]=E[i], c=i&&E[i-1][0]===u&&E[i-1][1]===v;
  for(let a=u===v?6:c?len[i-1]:1;a<=left-rem[i+1];a++){
    len[i]=a;
    if(C[i].some(p=>p.reduce((s,i)=>s+len[i],0)<6))continue;
    go(i+1,left-a);
  }
 }
 go(0,maxMarks);
}
function rows(u){
 if(u===n){kernel();return;}
 let available=3-degree[u];
 function links(v,d,prior){
  if(v===n){if(!d)rows(u+1);return;}
  const same=v>u+1&&degree[v]===degree[v-1]-prior&&M.slice(0,u).every(r=>r[v]===r[v-1]);
  for(let j=0;j<=Math.min(d,3-degree[v],same?prior:3);j++){
   M[u][v]=M[v][u]=j;degree[v]+=j;
   links(v+1,d-j,j);
   degree[v]-=j;M[u][v]=M[v][u]=0;
  }
 }
 for(let k=0;k<=Math.floor(available/2);k++){M[u][u]=k;links(u+1,available-2*k,0);M[u][u]=0;}
}
rows(0);return {j,graphs,weighted,minimum,fail,first,profile};
}
function distinctShapes(L,o){
 function data(E){
  const A=Array(o).fill(0);for(const [u,v] of E){A[u]|=1<<v;A[v]|=1<<u;}
  let c=A.map(m=>{let z=0;for(;m;m&=m-1)z++;return z});
  for(let j=0;j<o;j++){
   const all=A.map((m,u)=>{const s=[];for(;m;m&=m-1)s.push(c[31-Math.clz32(m&-m)]);return c[u]+"/"+s.sort((a,b)=>a-b).join(",");});
   const keys=[...new Set(all)].sort();c=all.map(x=>keys.indexOf(x));
  }
  return {A,c,key:[...c].sort((a,b)=>a-b).join(",")};
 }
 function iso(P,Q){
  if(P.key!==Q.key)return false;
  const f=Array(o).fill(-1);
  function go(U,S,k){
   if(!k)return true;
   let u0=-1,L=[];
   for(let m=U;m;m&=m-1){
    const u=31-Math.clz32(m&-m),C=[];
    for(let z=S;z;z&=z-1){
      const v=31-Math.clz32(z&-z);if(P.c[u]!==Q.c[v])continue;
      let valid=true;
      for(let w=0;w<o;w++)if(f[w]>=0&&((P.A[u]>>w&1)!==(Q.A[v]>>f[w]&1))){valid=false;break;}
      if(valid)C.push(v);
    }
    if(!C.length)return false;if(u0<0||C.length<L.length){u0=u;L=C;}
   }
   for(const v of L){f[u0]=v;if(go(U^(1<<u0),S^(1<<v),k-1))return true;f[u0]=-1;}
   return false;
  }
  return go((1<<o)-1,(1<<o)-1,o);
 }
 const refs=[];for(const E of L){const D=data(E);if(!refs.some(x=>iso(x.D,D)))refs.push({E,D});}return refs.map(x=>x.E);
}
function automorphisms(E,o){const A=Array(o).fill(0);for(const [u,v] of E){A[u]|=1<<v;A[v]|=1<<u;}
 let c=A.map(m=>{let z=0;for(;m;m&=m-1)z++;return z});
 for(let j=0;j<o;j++){const all=A.map((m,u)=>{const a=[];for(;m;m&=m-1)a.push(c[31-Math.clz32(m&-m)]);return c[u]+"/"+a.sort((a,b)=>a-b).join(",");});const keys=[...new Set(all)].sort();c=all.map(x=>keys.indexOf(x));}
 const f=Array(o).fill(-1), maps=[];
 function go(U,S,k){if(!k){maps.push([...f]);return;}
 let u0=-1,L=[];
 for(let m=U;m;m&=m-1){const u=31-Math.clz32(m&-m),C=[];for(let z=S;z;z&=z-1){const v=31-Math.clz32(z&-z);if(c[u]!==c[v])continue;let yes=true;for(let w=0;w<o;w++)if(f[w]>=0&&((A[u]>>w&1)!==(A[v]>>f[w]&1))){yes=false;break;}if(yes)C.push(v);}if(!C.length)return;if(u0<0||C.length<L.length){u0=u;L=C;}}
 for(const v of L){f[u0]=v;go(U^(1<<u0),S^(1<<v),k-1);f[u0]=-1;}}
 go((1<<o)-1,(1<<o)-1,o);return maps;
}

const raw=rankShapeKernel(4,16);
const rank5_12=distinctShapes(raw.profile,12);
if(rank5_12.length!==1)throw Error("rank-five shape count");
const autos12=automorphisms(rank5_12[0],12);
console.log("ordinary rank-five",raw.graphs,raw.weighted,rank5_12.length,autos12.length);
function stencil(o,r,t,z,withWitness=false,p=0,target=6,kind=0){
const N=o+t+2*z,D=t+2*z,is=new Set();
let answer=0,witness=null, layouts=0,bad=0,marked=0;
function insert(adj,u,v){adj[u][v]=adj[v][u]=1}
function remove(adj,u,v){adj[u][v]=adj[v][u]=0}
function degree(adj,u){return adj[u].reduce((a,x)=>a+x,0)}
function insertSafe(adj,u,v){
 if(adj[u][v]||degree(adj,v)>=3)return false;
 let vis=new Set([u]),front=[u];
 for(let i=0;i<4;i++){let f=[];for(let u0 of front)for(let v0=0;v0<N;v0++)if(adj[u0][v0]&&!vis.has(v0)){if(v0===v)return false;vis.add(v0);f.push(v0);}front=f;}return true;
}
function score(edges){
 const key=edges.map(x=>[...x].sort((a,b)=>a-b)).sort().join(";");
 if(is.has(key))return;is.add(key);
 const adj=Array.from({length:N},()=>Array(N).fill(0));
 for(let i=0;i<z;i++)insert(adj,o+t+2*i,o+t+2*i+1);
 for(const [u,v] of edges)insert(adj,u,v);
 const queue=[];for(let i=0;i<o;i++)for(let k=degree(adj,i);k<3;k++)queue.push(i);
 function canonical(last){
  let old=-1;
  for(let a=o;a<o+t;a++){
   let word=0;for(let i=0;i<=last;i++)word=2*word+adj[a][i];
   if(word<old)return false;old=word;
  }
  old=-1;
  for(let a=o+t;a<N;a+=2){
   let x=0,y=0,word=0;for(let i=0;i<=last;i++){x=2*x+adj[a][i];y=2*y+adj[a+1][i];word=4*word+2*adj[a][i]+adj[a+1][i];}
   if(x>y||word<old)return false;old=word;
  }
  return true;
 }
 function rec(i,lo){
  if(i===queue.length){
   if(kind===125){
    function key(Q){const ds=[];for(let u=o;u<N;u+=2){let x=0,y=0,a=0,b=0;for(let i=0;i<o;i++){const p=adj[u][Q[i]],q=adj[u+1][Q[i]];x=2*x+p;y=2*y+q;a=4*a+2*p+q;b=4*b+p+2*q;}ds.push(x<=y?a:b);}return ds.sort((a,b)=>a-b);}
    const old=key(Array.from({length:o},(_,i)=>i));
    for(const Q of autos12){const v=key(Q);for(let i=0;i<v.length;i++){if(v[i]<old[i])return false;if(v[i]>old[i])break;}}
   }
   layouts++;
   if(kind===125){for(let u=o+t;u<N;u++)if(adj[u].slice(0,o).reduce((a,b)=>a+b,0)===1)return false;}
   const E=[];
   for(let u=0;u<N;u++)for(let v=u+1;v<N;v++)if(adj[u][v])E.push([u,v]);
   const rings=[];
   function ring(V){let u=V.at(-1), a=V[0];if(V.length===6){if(adj[u][a]&&V[1]<u){rings.push(E.filter(([x,y])=>V.some((z,k)=>z===x&&(V[(k+1)%6]===y||V[(k+5)%6]===y))));}return;}
   for(let v=a+1;v<N;v++)if(adj[u][v]&&!V.includes(v))ring([...V,v]);}
   for(let a=0;a<N;a++)ring([a]);
   const ringMasks=rings.map(C=>C.reduce((M,e)=>M|(1<<E.indexOf(e)),0));
   const inc=Array.from({length:N},()=>[]);E.forEach(([u,v],i)=>{inc[u].push(i);inc[v].push(i);});
   const usedMarks=new Set(), ringOwners=rings.map(C=>C.reduce((M,e)=>M|(e[0]<o?1<<e[0]:0)|(e[1]<o?1<<e[1]:0),0));
   function match(i,d,S,P){
      let bs=0;for(const v of S)bs|=1<<v;if(ringOwners.some(R=>!(R&~bs)))return false;
      if(!d){
         const U=Array.from({length:o},(_,i)=>i).filter(i=>!S.has(i));
         const usedUnits=[],possible=Array(U.length+1).fill(0);
         for(let i=U.length-1;i>=0;i--)possible[i]=inc[U[i]].reduce((a,j)=>a|(1<<j),possible[i+1]);
         function solve(M){
            const G=[],outside=[];
            let v=N;const indices=[];
            const ok=u=>u<o||u>=o+t;
            for (let j=0;j<E.length;j++){const e=E[j];if((M>>j)&1){indices[j]=v;if(ok(e[0]))G.push([e[0],v]);if(ok(e[1]))G.push([e[1],v]);v++;}else if(ok(e[0])&&ok(e[1]))G.push(e);}
            for(let u=o+t;u<N;u++)for(let j=degree(adj,u);j<3;j++)outside.push([u,v]);
            const W=G.concat(outside), full=(1<<v)-1,E1=W.map(e=>e[0]),E2=W.map(e=>e[1]),checks=W.map(([x,y])=>(1<<x)|(1<<y)),dsu=new Uint8Array(v+1);
            function clean(T){
             T|=1<<v;
             for(let k=0;k<=v;k++)dsu[k]=k;
             for(let k=0;k<checks.length;k++)if((T&checks[k])===checks[k]){
              let x=E1[k],y=E2[k];while(dsu[x]!==x)x=dsu[x];while(dsu[y]!==y)y=dsu[y];
              if(x===y)return false;dsu[x]=y;
             }
             return true;
            }
            const localPairs=P.slice().map(([u,w])=>(1<<u)|(1<<w)).concat(usedUnits.map((j,i)=>(1<<U[i])|(1<<indices[j])));
            const groups=localPairs.concat(Array.from({length:z},(_,i)=>3<<(o+t+2*i)),1<<v);
            const cnt=groups.length,hub=cnt-1,group=Array(v+1).fill(-1);
            groups.forEach((m,i)=>{for(;m;m&=m-1)group[31-Math.clz32(m&-m)]=i;});
            const fixedEdges=W.map(([x,y])=>[group[x],group[y]]).filter(([x,y])=>x>=0&&y>=0&&x!==y);
            const fixedSeen=new Set(), dsu2=new Uint8Array(cnt), B=Array(cnt).fill(0);
            function fixed(A,k){
              if(fixedSeen.has(A))return false;
              for(let i=0;i<cnt;i++){dsu2[i]=i;B[i]=0;}
              for(const [u,w] of fixedEdges)if((A&(1<<u))&&(A&(1<<w))){
                 let x=u,y=w;while(dsu2[x]!==x)x=dsu2[x];while(dsu2[y]!==y)y=dsu2[y];
                 if(x!==y){dsu2[x]=y; B[u]|=1<<w;B[w]|=1<<u;continue;}
                 if(k===0)return false;
                 function path(u,x,seen,p){
                    if(u===x)return p;
                    for(let m=B[u]&~seen;m;m&=m-1){const lo=m&-m,v=31-Math.clz32(lo),r=path(v,x,seen|lo,p|lo);if(r)return r;}return 0;
                 }
                 const cyc=path(u,w,1<<u,1<<u)&~(1<<hub);
                 for(let m=cyc;m;m&=m-1)if(fixed(A^(m&-m),k-1))return true;
                 fixedSeen.add(A);return false;
              }
              return true;
            }
            if(fixed((1<<cnt)-1,cnt-1-target))return true;
            const adjMask=Array(v).fill(0);for (const [u,w] of G){adjMask[u]|=1<<w;adjMask[w]|=1<<u;}
            const no=new Set();
            function go(A,T,i,left){
             if(!i)return true;if(left<2*i)return false;
             if(no.has(A+":"+T))return false;
             const pivot=A&-A,x=31-Math.clz32(pivot);A^=pivot;
             for(let cand=A&adjMask[x];cand;cand&=cand-1){
               const p=cand&-cand,tt=T|pivot|p;
               if(clean(tt)&&go(A^p,tt,i-1,left-2))return true;
             }
             if(go(A,T,i,left-1))return true;
             no.add((A|pivot)+":"+T);return false;
            }
            return go(full,0,target,v);
         }
         function mark(i,M){if(ringMasks.some(R=>!(R&(M|possible[i]))))return false;
           if(i===U.length){
             if(usedMarks.has(M))return false;
             if(!ringMasks.every(R=>R&M))return false;
             usedMarks.add(M);marked++;
             if(solve(M))return false;
             bad++;witness={inner:edges,E,P,M,rings,total:layouts};return true;
           }
           for(const j of inc[U[i]])if(!(M&(1<<j))&&(kind!==125||E[j][1]<o)){usedUnits[i]=j;if(mark(i+1,M|(1<<j)))return true;}
           return false;
         }
         return mark(0,0);
      }
      for(let j=i;j<edges.length;j++){const [u,v]=edges[j];if(!S.has(u)&&!S.has(v)&&match(j+1,d-1,new Set([...S,u,v]),P.concat([[u,v]])))return true;}
      return false;
   }
   return match(0,p,new Set(),[]);
  }
  const u=queue[i];
  for(let v=lo;v<N;v++)if(insertSafe(adj,u,v)){
   insert(adj,u,v);
   if((queue[i+1]===u||canonical(u))&&rec(i+1,queue[i+1]===u?v+1:o))return true;
   remove(adj,u,v);
  }
  return false;
 }
 if(rec(0,o))answer++;
}
function grow(edges,v){
 if(v===o){score(edges);return;}
 const d=Array(v).fill(0);for(let [u,w] of edges){d[u]++;d[w]++}
 for(let i=0;i<v;i++)if(d[i]<3)grow([...edges,[i,v]],v+1);
}
if(r===0)grow([],1);

if(r===1)for(let i=6;i<=o;i++)grow(Array.from({length:i},(_,k)=>[k,(k+1)%i]),i);
if(kind===125)for(const g of rank5_12)score(g);
const ring0=(off)=>Array.from({length:6},(_,k)=>[k+off,(k+1)%6+off]);
if(kind===12)score(ring0(0).concat(ring0(6),[[0,6]]));
if(kind===10||kind===11||kind===16){
 const edges=[];for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)edges.push([u,v]);
 const cycles=[[0,1,3],[0,2,4],[1,2,5],[3,4,5],[0,2,3,5],[0,1,4,5],[1,2,3,4]], L=[];
 const seen=new Set(), perm=[];
 for(let a=0;a<4;a++)for(let b=0;b<4;b++)for(let c=0;c<4;c++)for(let d=0;d<4;d++)if(new Set([a,b,c,d]).size===4){const t=[a,b,c,d];perm.push(edges.map(([u,v])=>edges.findIndex(([x,y])=>Math.min(t[u],t[v])===x&&Math.max(t[u],t[v])===y)));}
 function length(i,left,ord){
  if(i===6){
   if(left||cycles.some(c=>c.reduce((s,k)=>s+L[k],0)<6))return;
   const sig=perm.map(P=>P.map(i=>L[i]).join()).sort()[0];if(seen.has(sig))return;seen.add(sig);
   let cur=4,G=[],reps=new Map();for(let i=0;i<6;i++){let [u,v]=edges[i];for(let j=1;j<L[i];j++){const id=L[i]+','+Math.min(j,L[i]-j);if(!reps.has(id))reps.set(id,cur);G.push([u,cur]);u=cur++;}G.push([u,v]);}
   if(kind===10||kind===11){if(cur===o)score(G);else if(cur===o-1)for(let x=4;x<cur;x++)score(G.concat([[x,cur]]));return;}
   for(const x of reps.values())score(G.concat(ring0(10),[[x,10]]));
   return;
  }
  for(let l=1;l<=left-(5-i);l++){L[i]=l;length(i+1,left-l,ord);}
 }
 length(0,12,10);if(kind===11){seen.clear();length(0,13,11);}
}
return [o,r,t,z,is.size,answer,layouts,marked,bad,withWitness?witness:null]
}
for(const [o,r,t,z] of [[4,0,0,3],[4,0,1,2],[5,0,1,2],[7,1,0,3],[7,1,1,2],[7,1,2,1],[8,1,2,1],[4,0,2,1]]){
 const a=stencil(o,r,t,z,true,0,0,0);
 if(a[6])throw Error(JSON.stringify(a));
 console.log("excluded",o,r,t,z,a[4],a[6]);
}
for(const [o,r,t,z,p,n,k] of [[8,1,0,3,1,7,0],[8,1,0,3,2,6,0],[8,1,0,3,3,5,0],[8,1,0,3,4,4,0],[8,1,1,2,2,6,0],[8,1,1,2,3,5,0],[8,1,1,2,4,4,0],[9,1,0,3,2,7,0],[9,1,0,3,3,6,0],[9,1,0,3,4,5,0],[9,1,1,2,3,6,0],[9,1,1,2,4,5,0],[10,1,0,3,3,7,0],[10,1,0,3,4,6,0],[10,1,0,3,5,5,0],[10,3,0,3,2,7,10],[10,3,1,2,2,7,10],[11,3,1,2,3,7,11],[12,5,0,3,2,8,125]]){
 const a=stencil(o,r,t,z,true,p,n,k);
 if(a[8])throw Error(JSON.stringify(a));
 console.log("local",o,r,t,z,p,n,k,a[4],a[6],a[7],a[8]);
}
