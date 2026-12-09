"use strict";
const pending=[];
function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(40);
"use strict";
const ceil=(a,b)=>Math.ceil(a/b),Ord=40,R=23,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,16,19];
for(const [d,t,z] of [[1,0,3],[1,1,2],[3,0,3],[3,1,2],[3,2,1],[5,0,0],[5,1,2],[5,2,1],[5,3,0],[5,4,0],[5,5,0],[7,2,0],[7,3,0],[7,4,0],[7,5,0],[7,6,0],[7,7,0],[3,3,0]]){
  const totalQ=d-t,totalS=R-totalQ;
  let all=0,fail=[];
function rec(O,D,S,Q,A,start){
if(!O){if(D||S||Q)return;if(A.length>Math.max(1,Math.floor((3*t+4*z)/2)))return;
let best=0;
for(const x of A){
const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=q;const rr=m-n+1;let f=Math.min(B[o][rr],Math.floor((o-1+rr)/5)); if(d===3&&t===0&&z===3&&!q&&rr===2&&o===12)f=Math.min(f,1);if(q&&rr===2&&o<=(q===1?13:12))f=Math.min(f,1); if(q>=2&&rr===3&&o<=(q>=3?19:18))f=Math.min(f,2);const ord=n-f;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
best+=tree?n:Math.max(ord,shi,amtExact,q===1?({29:9,56:16,60:17,67:19}[a]||0):0, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,64:18,68:19}[a]||0):0);
}
++all;if(best<21)fail.push({A,best});
return;}
if(A.length===Math.max(1,Math.floor((3*t+4*z)/2)))return;
for(let b=(t||z?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);if(!z&&o===1)continue;if(tree&&(z&&o<=3||t===2&&o<=2||t===3&&(o===2||o===3||o===1&&A.some(x=>x.o===1))))continue;if(!z&&t===3&&!tree&&o<=8)continue;if(!z&&(t===4||t===5)&&!tree&&o<=7)continue; if(!z&&tree&&o===1&&t<=5&&A.filter(a=>a.o===1).length>=(t===5?2:1))continue; if(!z&&tree&&t===4&&(o===1&&A.some(a=>a.o===2)||o===2&&A.some(a=>a.o===1)))continue;if(z&&!tree&&o===6)continue;if(z&&!tree&&o===7&&t<=1)continue;if(z&&t===2&&!tree&&o===b&&o<=8)continue;if(z&&t===2&&tree&&o===4)continue;
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue; if(q&&q!==totalQ&&totalQ!==2)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q])continue;if(!z&&t===4&&o===2&&s===0&&A.some(a=>a.o===2&&a.s===0))continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(B[o][m-n+1]<0||m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
rec(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

  rec(Ord-t-2*z,3*t+4*z,totalS,totalQ,[],0);
  
  console.log("ledger",d,t,z,all,fail.length);for(const {A,best} of fail)pending.push({d,t,z,A,best});
}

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
   layouts++;
   const E=[];
   for(let u=0;u<N;u++)for(let v=u+1;v<N;v++)if(adj[u][v])E.push([u,v]);
   const rings=[];
   function ring(V){let u=V.at(-1), a=V[0];if(V.length===6){if(adj[u][a]&&V[1]<u){rings.push(E.filter(([x,y])=>V.some((z,k)=>z===x&&(V[(k+1)%6]===y||V[(k+5)%6]===y))));}return;}
   for(let v=a+1;v<N;v++)if(adj[u][v]&&!V.includes(v))ring([...V,v]);}
   for(let a=0;a<N;a++)ring([a]);
   const ringMasks=rings.map(C=>C.reduce((M,e)=>M|(1<<E.indexOf(e)),0));
   const inc=Array.from({length:N},()=>[]);E.forEach(([u,v],i)=>{inc[u].push(i);inc[v].push(i);});
   const usedMarks=new Set();
   function match(i,d,S,P){
      if(!d){
         const U=Array.from({length:o},(_,i)=>i).filter(i=>!S.has(i));
         const usedUnits=[];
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
            const ext=Array.from({length:z},(_,i)=>3<<(o+t+2*i));
            const local=localPairs.reduce((a,b)=>a|b,0);
            for(let d=0;d<1<<z;d++){
              let nw=local, k=localPairs.length-target;
              for(let i=0;i<z;i++)if(d>>i&1){nw|=ext[i];k++}
              if(k<0||k>4)continue;
              function rate(i,l,mask){if(!l)return clean(mask);for(let j=i;j<=localPairs.length-l;j++)if(rate(j+1,l-1,mask^localPairs[j]))return true;return false;}
              if(rate(0,k,nw))return true;
            }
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
         function mark(i,M){
           if(i===U.length){
             if(usedMarks.has(M))return false;
             if(!ringMasks.every(R=>R&M))return false;
             usedMarks.add(M);marked++;
             if(solve(M))return false;
             bad++;witness={inner:edges,E,P,M,rings,total:layouts};return true;
           }
           for(const j of inc[U[i]])if(!(M&(1<<j))){usedUnits[i]=j;if(mark(i+1,M|(1<<j)))return true;}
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
if(kind===10){
 const edges=[];for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)edges.push([u,v]);
 const cycles=[[0,1,3],[0,2,4],[1,2,5],[3,4,5],[0,2,3,5],[0,1,4,5],[1,2,3,4]], L=[];
 const seen=new Set(), perm=[];
 for(let a=0;a<4;a++)for(let b=0;b<4;b++)for(let c=0;c<4;c++)for(let d=0;d<4;d++)if(new Set([a,b,c,d]).size===4){const t=[a,b,c,d];perm.push(edges.map(([u,v])=>edges.findIndex(([x,y])=>Math.min(t[u],t[v])===x&&Math.max(t[u],t[v])===y)));}
 function length(i,left){
  if(i===6){
   if(left||cycles.some(c=>c.reduce((s,k)=>s+L[k],0)<6))return;
   const sig=perm.map(P=>P.map(i=>L[i]).join()).sort()[0];if(seen.has(sig))return;seen.add(sig);
   let cur=4,G=[];for(let i=0;i<6;i++){let [u,v]=edges[i];for(let j=1;j<L[i];j++){G.push([u,cur]);u=cur++;}G.push([u,v]);}
   score(G);return;
  }
  for(let l=1;l<=left-(5-i);l++){L[i]=l;length(i+1,left-l);}
 }
 length(0,12);
}
return [o,r,t,z,is.size,answer,layouts,marked,bad,withWitness?witness:null]
}
const direct=new Set(), analytic=new Set(), profiles=new Set();
for(const {d,t,z,A,best} of pending){
 if(!z&&d-t===5){direct.add([d,t].join(","));continue;}
 if(A.length!==2||best!==20)throw Error(JSON.stringify({d,t,z,A,best}));
 const small=A.find(x=>x.q===0),big=A.find(x=>x.q>0);
 if(!small||!big)throw Error(JSON.stringify({d,t,z,A,best}));
 const {o,b,s}=small,r=1+(o-b)/2,n=(o+s)/2;
 if(o===12&&r===2&&t===0&&z===3){analytic.add([o,r,t,z,s,"n-1"].join(","));continue;}
 if(o===16&&r===4&&t===0&&z===3&&s===6){analytic.add([o,r,t,z,s,"n-2"].join(","));continue;}
 if(o===10&&r===3&&s===6){profiles.add([o,r,t,z,(o-s)/2,n-1,10].join(","));continue;}
 if(r===1&&(o===8&&t<=1||o===9&&t===1)){profiles.add([o,r,t,z,(o-s)/2,n,0].join(","));continue;}
 throw Error(JSON.stringify({d,t,z,A,best}));
}
if(direct.size!==2||analytic.size!==4||profiles.size!==11)throw Error([direct.size,analytic.size,profiles.size]);
for(const x of [...direct])console.log("exterior",x);
for(const x of [...analytic])console.log("analytic",x);
for(const [o,r,t,z] of [[7,1,0,3],[7,1,1,2],[7,1,2,1],[8,1,2,1],[4,0,2,1]]) {
 const x=stencil(o,r,t,z,false,0,0,0);
 if(x[6])throw Error(JSON.stringify(x));console.log("shape",o,r,t,z,x[4],x[6]);
}
for(const x of [...profiles].sort((p,q)=>p.localeCompare(q,"en",{numeric:true}))){
 const [o,r,t,z,p,target,kind]=x.split(",").map(Number);
 const v=stencil(o,r,t,z,true,p,target,kind);
 if(v[8])throw Error(JSON.stringify(v));
 console.log("local",x,v[4],v[6],v[7],v[8]);
}
for(const m of [9,10]){
 let minimum=Infinity;
 for(let e=0;e<=2*m-1;e++){
  const k=Math.floor(2*e/m),p=2*e-k*m,c=x=>x*(x-1)/2;
  const total=m*(m-1)*(m-2)/6-(m-2)*e+(m-p)*c(k)+p*c(k+1);
  minimum=Math.min(minimum,total-Math.floor((4*m-2*e)/3)-(m===9?Math.floor(4*m/3):2*m));
 }
 if(minimum<=0)throw Error(String(m));
 console.log("triple",m,minimum);
}
