"use strict";
// Induced ordinary-block caps and bounded shore profiles. No ambient graph enumeration.
function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(40);
"use strict";
let pending=[];
const ceil=(a,b)=>Math.ceil(a/b),Ord=40,R=21,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,17,19];
for(const [d,t,z] of [[1,0,3],[1,1,2],[3,0,3],[3,1,2],[3,2,1],[5,1,2],[5,2,1],[3,3,0],[5,3,0],[5,4,0],[5,5,0],[7,3,0],[7,4,0],[7,5,0],[7,6,0],[7,7,0]]){
  const totalQ=d-t,totalS=R-totalQ;
  let all=0,fail=[];
function rec(O,D,S,Q,A,start){
if(!O){if(D||S||Q)return;if(A.length>Math.max(1,Math.floor((3*t+4*z)/2)))return;
let best=0;
for(const x of A){
const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=q;const rr=m-n+1;let f=Math.min(B[o][rr],Math.floor((o-1+rr)/5)); if(t===0&&z===3&&!q&&rr===2&&o===12)f=Math.min(f,1);if(q&&rr===2&&o<=(q===1?13:12))f=Math.min(f,1); if(q>=2&&rr===3&&o<=(q>=3?19:18))f=Math.min(f,2);const ord=n-f;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
best+=tree?n:Math.max(ord,shi,amtExact,q===1?({29:9,56:16,60:17,67:19}[a]||0):0, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,64:18,68:19}[a]||0):0);
}
++all;if(best<20)fail.push({A,best});
return;}
if(A.length===Math.max(1,Math.floor((3*t+4*z)/2)))return;
for(let b=(t||z?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);if(tree&&(z&&o<=3||t===2&&o<=2||t===3&&(o===2||o===3||o===1&&A.some(x=>x.o===1))))continue;if(!z&&t===3&&!tree&&o<=8)continue;if(z&&!tree&&o===6)continue;if(z&&!tree&&o===7&&t<=1)continue;if(z&&t===2&&!tree&&o===b&&o<=8)continue;if(z&&t===2&&tree&&o===4)continue;
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue; if(q&&q!==totalQ)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q])continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(B[o][m-n+1]<0||m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
rec(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

  rec(Ord-t-2*z,3*t+4*z,totalS,totalQ,[],0);
  
    for(const {A,best} of fail){
    if(best!==19||A.length!==2)throw Error(JSON.stringify(A));
    const small=A.find(x=>x.q===0),big=A.find(x=>x.q>0);
    if(!small||!big||small.o!==small.b || !(
       t===0&&z===3&&small.o===8&&[0,2,4].includes(small.s) ||
       t===1&&z===2&&(small.o===8&&[0,2].includes(small.s)||small.o===9&&small.s===1)))
       throw Error(JSON.stringify(A));
    pending.push([small.o,t,z,(small.o-small.s)/2,(small.o+small.s)/2]);
  }
  console.log("ledger",d,t,z,all,fail.length);
}

// Connected cubic suppression kernels and their weighted expansions.
function run(j,maxMarks){
const n=2*j, degree=Array(n).fill(0), M=Array.from({length:n},()=>Array(n).fill(0));
let graphs=0, weighted=0, fail=0, minimum=9, first=null;
function kernel(){
 const E=[];
 for(let u=0;u<n;u++)for(let v=u;v<n;v++)for(let k=0;k<M[u][v];k++)E.push([u,v]);
 const incident=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{incident[u].push(i);if(v!==u)incident[v].push(i);});
 const check=new Set([0]);for(const u of check)for(const i of incident[u]){const [a,b]=E[i];check.add(a+b-u);}
 if(check.size!==n)return;graphs++;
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
 const len=Array(L).fill(0);
 const cuts=[];
 for(let mask=0;mask<1<<L;mask++){
  let k=0;for(let v=mask;v;v&=v-1)k++;
  if(k!==j)continue;
  const con=new Set([0]);
  for(const u of con)for(const i of incident[u])if(!(mask>>i&1)){
   const [a,b]=E[i];con.add(a+b-u);
  }
  if(con.size===n)cuts.push(mask);
 }
 function go(i,left){
  if(i===L){
   weighted++;
   let best=0;
   for(const mask of cuts){
    const bad=Array(n).fill(0);
    function discover(u,w,p){
      for(const x of incident[w])if(!(mask>>x&1)&&p+len[x]<3){
        const [a,b]=E[x],v=a+b-w;
        bad[u]|=1<<v;discover(u,v,p+len[x]);
      }
    }
    for(let u=0;u<n;u++){bad[u]|=1<<u;discover(u,u,0);}
    const choices=E.map(([u,v],i)=> !(mask>>i&1)?[0]:len[i]===1||u===v?[(1<<u)|(1<<v)]:[1<<u,1<<v]).filter(a=>a[0]);
    function independent(use,int){if(!use)return int;const lo=use&-use,u=31-Math.clz32(lo);return Math.max(independent(use&~bad[u],int+1),independent(use^lo,int));}
    function configs(i,use){if(i===choices.length){best=Math.max(best,independent(use,0));return;}for(const item of choices[i]){configs(i+1,use|item);if(best>=j)return;}}
    configs(0,0);
    if(best>=j)break;
   }
   minimum=Math.min(minimum,best);
   if(best<j){fail++;if(!first)first={E,len:[...len],best};}
   return;
  }
  const [u,v]=E[i], c=i&&E[i-1][0]===u&&E[i-1][1]===v;
  for(let a=u===v?7:c?len[i-1]:1;a<=left-(L-i-1);a++){
    len[i]=a;
    if(C[i].some(p=>p.reduce((s,i)=>s+len[i],0)<7))continue;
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
rows(0);return {j,graphs,weighted,minimum,fail,first};
}
for(let j=1;j<=4;j++){
 const r=run(j,21);
 if(!r.weighted||r.fail||r.minimum!==j)throw Error(JSON.stringify(r));
 console.log("kernel",j,r.graphs,r.weighted,r.minimum,r.fail);
}
// Local induced shore, exterior deletion categories, and optionally literal matching.
function stencil(o,r,t,z,withWitness=false,p=0,target=6){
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
 function rec(i,lo){
  if(i===queue.length){
   layouts++;
   const E=[];
   for(let u=0;u<N;u++)for(let v=u+1;v<N;v++)if(adj[u][v])E.push([u,v]);
   const rings=[];
   function ring(V){let u=V.at(-1), a=V[0];if(V.length===6){if(adj[u][a]&&V[1]<u){rings.push(E.filter(([x,y])=>V.some((z,k)=>z===x&&(V[(k+1)%6]===y||V[(k+5)%6]===y))));}return;}
   for(let v=a+1;v<N;v++)if(adj[u][v]&&!V.includes(v))ring([...V,v]);}
   for(let a=0;a<N;a++)ring([a]);
   function match(i,d,S,P){
      if(!d){
         const U=Array.from({length:o},(_,i)=>i).filter(i=>!S.has(i));
         function solve(M){
            const G=[],outside=[];
            let v=N;
            const ok=u=>u<o||u>=o+t;
            for (const e of E){if(M.has(e)){if(ok(e[0]))G.push([e[0],v]);if(ok(e[1]))G.push([e[1],v]);v++;}else if(ok(e[0])&&ok(e[1]))G.push(e);}
            for(let u=o+t;u<N;u++)for(let j=degree(adj,u);j<3;j++)outside.push([u,v]);
            const W=G.concat(outside), full=(1<<v)-1;
            function clean(T){
             const P=Array.from({length:v+1},(_,i)=>i);
             const root=x=>{while(P[x]!==x)x=P[x];return x};
             for(let [x,y] of W)if((T&(1<<x))&&(y===v||T&(1<<y))){x=root(x);y=root(y);if(x===y)return false;P[x]=y;}
             return true;
            }
            const adjMask=Array(v).fill(0);for (const [u,w] of G){adjMask[u]|=1<<w;adjMask[w]|=1<<u;}
            const no=new Set();
            function go(A,T,i,left){
             if(!i)return true;if(left<2*i)return false;
             if(no.has(A+T*(1<<v)))return false;
             const pivot=A&-A,x=31-Math.clz32(pivot);A^=pivot;
             for(let cand=A&adjMask[x];cand;cand&=cand-1){
               const p=cand&-cand,tt=T|pivot|p;
               if(clean(tt)&&go(A^p,tt,i-1,left-2))return true;
             }
             if(go(A,T,i,left-1))return true;
             no.add((A|pivot)+T*(1<<v));return false;
            }
            return go(full,0,target,v);
         }
         function mark(i,M){
           if(i===U.length){
             if(!rings.every(C=>C.some(e=>M.has(e))))return false;
             marked++;
             if(solve(M))return false;
             bad++;witness={inner:edges,E,P,M:[...M],rings,total:layouts};return true;
           }
           for(const e of E)if(e.includes(U[i])&&!M.has(e)&&mark(i+1,new Set([...M,e])))return true;
           return false;
         }
         return mark(0,new Set());
      }
      for(let j=i;j<edges.length;j++){const [u,v]=edges[j];if(!S.has(u)&&!S.has(v)&&match(j+1,d-1,new Set([...S,u,v]),P.concat([[u,v]])))return true;}
      return false;
   }
   return match(0,p,new Set(),[]);
  }
  const u=queue[i];
  for(let v=lo;v<N;v++)if(insertSafe(adj,u,v)){
   insert(adj,u,v);
   if(rec(i+1,queue[i+1]===u?v+1:o))return true;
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
return [o,r,t,z,is.size,answer,layouts,marked,bad,withWitness?witness:null]
}
for(const [o,r,t,z] of [[7,1,0,3],[7,1,1,2],[7,1,2,1],[8,1,2,1],[4,0,2,1]]) {
 const s=stencil(o,r,t,z,false,0,0);
 if(s[8]||s[6])throw Error(JSON.stringify(s));
 console.log("excluded",o,r,t,z,s[4],s[6]);
}
const profiles=new Set(pending.map(x=>x.join(",")));
for(const p of [...profiles].sort()){
 const [o,t,z,pairs,target]=p.split(",").map(Number);
 const s=stencil(o,1,t,z,false,pairs,target);
 if(s[8])throw Error(JSON.stringify(s));
 console.log("local",o,t,z,pairs,target,s[4],s[6],s[7],s[8]);
}
for(const m of [10,11]){
 let minimum=Infinity;
 for(let e=0;e<=2*m-1;e++){
  const k=Math.floor(2*e/m),p=2*e-k*m,choose2=x=>x*(x-1)/2;
  const total=m*(m-1)*(m-2)/6-(m-2)*e+(m-p)*choose2(k)+p*choose2(k+1);
  minimum=Math.min(minimum,total-Math.floor((4*m-2*e)/3)-2*m);
 }
 if(minimum<=0)throw Error(String(m));
 console.log("triple",m,minimum);
}
