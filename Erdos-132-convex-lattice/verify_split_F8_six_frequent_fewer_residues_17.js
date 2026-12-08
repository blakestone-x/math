'use strict';
const assert=require('node:assert/strict');
const F=Array.from({length:8},(_,i)=>i),N=8;
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&8)a^=11;b>>=1;}return z;}
const M=F.map(x=>F.map(y=>mul(x,y))),q=(A,B)=>M[A[0]^B[0]][A[1]^B[1]],sq=w=>w.length===1&&w[0]===4||w.length===2&&w.every(a=>a===2),bin=w=>w*(w-1)/2,k=X=>X.join('');
function sets(h,n=2,L=[1]){if(h===1)return [L];return F.slice(n).flatMap(x=>sets(h-1,x+1,[...L,x]));}
function compositions(h,m){if(!h)return m===0?[[]]:[];return Array.from({length:Math.max(m-h+1,0)},(_,i)=>i+1).flatMap(x=>compositions(h-1,m-x).map(L=>[x,...L]));}
const shores=[1,2,3].flatMap(h=>sets(h));
function run(h,t){
 const S={h,t,palettes:0,seeds:0,nodes:0,weights:0,windows:0,mono:0,mixed:0,maxCand:0},hist={};
 for(const R of sets(h)){
  let P=R,canonical=true;for(let i=0;i<2;i++){P=P.map(x=>M[x][x]).sort((a,b)=>a-b);if(k(P)<k(R))canonical=false;}if(!canonical)continue;S.palettes++;
  const ind=F.map(x=>R.indexOf(x)),A0=compositions(h,6);
  function seed(B,L,kind){
   S.seeds++;
   const O=F.slice(1).flatMap(x=>F.slice(1).map(y=>[x,y])).filter(([x,y])=>(kind!==1||y!==B[1][1])&&!B.some(([p,r])=>p===x&&r===y))
      .filter(P=>B.every(Q=>!q(P,Q)||ind[q(P,Q)]>=0));
   S.maxCand=Math.max(S.maxCand,O.length);
   const V=[...B,...O],Q=V.map(P=>V.map(T=>q(P,T))),W=Array(V.length).fill(0),H=B.map((_,i)=>i),r=F.map(()=>0),c=r.slice(),rw=F.map(()=>[]),cw=F.map(()=>[]),E=Array(h).fill(0);let D=0;
   for(const i of H){const [x,y]=V[i],w=L[i];W[i]=w;r[x]+=w;c[y]+=w;rw[x].push(w);cw[y].push(w);D+=bin(w);
    for(let j=0;j<i;j++)if(Q[i][j])E[ind[Q[i][j]]]+=w*W[j];else D+=w*W[j];}
   if(r.some((w,i)=>w>4||w===4&&!sq(rw[i]))||c.some((w,i)=>w>4||w===4&&!sq(cw[i])))return;
   function staticTest(){
    for(const i of H){const [x,y]=V[i];if(r[x]+c[y]-W[i]-1>16-t)return false;
     if(W[i]===2&&r[x]===4&&c[y]===4)return false;}
    return true;
   }
   function check(d,Y){
    if(d<22)return;S.weights++;
    for(const A of Y){
     if(A.some((a,i)=>E[i]<18*a||E[i]>18*a+28-d))continue;S.windows++;
     let ok=true;
     for(let i=0;i<h;i++)if(A[i]===1){
      const Z=H.map(v=>H.filter(u=>Q[v][u]===R[i]));
      for(let j=0;j<H.length;j++){
       if(W[H[j]]>=2&&Z[j].reduce((u,v)=>u+W[v],0)>2)ok=false;
       for(let l=0;l<j;l++)if(Z[j].filter(v=>Z[l].includes(v)).reduce((u,v)=>u+W[v],0)>2)ok=false;
      }
     }
     if(!ok)continue;S.mono++;
     for(let i=0;i<h;i++)if(A[i]===2){
      const Z=H.map(v=>H.filter(u=>Q[v][u]===R[i]));
      for(let j=0;j<H.length;j++){
       if(W[H[j]]>=2&&Z[j].reduce((u,v)=>u+W[v],0)>8)ok=false;
       for(let l=0;l<j;l++)if(Z[j].filter(v=>Z[l].includes(v)).reduce((u,v)=>u+W[v],0)>8)ok=false;
      }
     }
     if(!ok)continue;S.mixed++;
     assert(t===13&&h===3&&L[0]===4&&A.every(x=>x===2));
     const weights=H.map(i=>W[i]).sort((a,b)=>b-a).join(',');
     assert((d===24&&weights==='4,4,4,4,1')||(d===22&&weights==='4,4,4,3,2'));
     assert(2*H.filter(i=>W[i]===4).length>d-18);
     const tag=d+':'+weights;hist[tag]=(hist[tag]||0)+1;
    }
   }
   function add(C,left,d,Y){
    S.nodes++;if(!left){check(d,Y);return;}
    if(C.length*4<left)return;
    const U=[],rx=F.map(()=>0),cy=F.map(()=>0);
    for(const i of C){const [x,y]=V[i],w=Math.min(4-r[x],4-c[y],left);if(w<1)continue;
     U.push(i);rx[x]+=w;cy[y]+=w;}
    if(U.length*4<left||Math.min(rx.reduce((s,w,i)=>s+Math.min(w,4-r[i]),0),cy.reduce((s,w,i)=>s+Math.min(w,4-c[i]),0))<left)return;
    for(let j=0;j<U.length;j++){
     if((U.length-j)*4<left)break;
     const i=U[j],[x,y]=V[i],C1=U.slice(j+1).filter(h=>!Q[i][h]||ind[Q[i][h]]>=0),l=Math.min(4-r[x],4-c[y],left),
      delta=Array(h).fill(0),D0=r[x]+c[y];
     for(const b of H)if(Q[i][b])delta[ind[Q[i][b]]]+=W[b];
     H.push(i);
     for(let w=1;w<=l;w++){
      const d1=d+w*D0+bin(w);if(d1>28)continue;
      if(r[x]+w===4&&!sq([...rw[x],w])||c[y]+w===4&&!sq([...cw[y],w]))continue;
      const Z=Y.filter(A=>A.every((a,i)=>E[i]+w*delta[i]<=18*a+Math.min(6,28-d1)));
      if(!Z.length)continue;
      W[i]=w;r[x]+=w;c[y]+=w;rw[x].push(w);cw[y].push(w);E.forEach((_,i)=>{E[i]+=w*delta[i];});
      if(staticTest())add(C1,left-w,d1,Z);
      E.forEach((_,i)=>{E[i]-=w*delta[i];});cw[y].pop();rw[x].pop();c[y]-=w;r[x]-=w;W[i]=0;
     }
     H.pop();
    }
   }
   if(staticTest())add(O.map((_,i)=>i+B.length),17-L.reduce((a,b)=>a+b,0),D,A0);
  }
  for(const A of shores)for(const B of shores){
   if(k(A)>k(B)||A.some(x=>B.some(y=>ind[M[x][y]]<0)))continue;
   const V=[[0,0],...A.map(y=>[0,y]),...B.map(x=>[x,0])];
   for(let z=1;z<=3;z++)for(let i=A.length;i<=4-z;i++){
    const j=17-t-z-i;if(j<B.length||j>4-z)continue;
    for(const a of compositions(A.length,i))for(const b of compositions(B.length,j))seed(V,[z,...a,...b],0);
   }
  }
  if(t===13){
   for(let w=1;w<=4;w++)seed([[0,0],[1,1]],[4,w],2);
   for(const r of R)if(r!==1)for(let w=1;w<=4;w++)seed([[0,0],[0,r^1],[1,1]],[2,2,w],1);
  }
 }
 return {S,hist};
}


for(const a of F)for(const b of F)for(const c of F){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of F.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
const expected = [
 [1,10,1,1,0,0,0,0,0,1],
 [1,11,1,3,0,0,0,0,0,1],
 [1,12,1,6,3,0,0,0,0,1],
 [1,13,1,7,7,0,0,0,0,1],
 [2,10,2,6,0,0,0,0,0,1],
 [2,11,2,14,0,0,0,0,0,1],
 [2,12,2,20,8,0,0,0,0,1],
 [2,13,2,24,72,0,0,0,0,6],
 [3,10,5,42,0,0,0,0,0,5],
 [3,11,5,75,0,0,0,0,0,5],
 [3,12,5,78,64,0,0,0,0,5],
 [3,13,5,85,10912,80,56,56,56,14],
 [4,10,8,172,0,0,0,0,0,11],
 [4,11,8,250,0,0,0,0,0,11],
 [4,12,8,188,21402,189,12,0,0,11],
 [4,13,8,176,459940,4994,376,0,0,22],
 [5,10,5,273,0,0,0,0,0,20],
 [5,11,5,311,0,0,0,0,0,20],
 [5,12,5,170,2334586,17642,96,0,0,20],
 [5,13,5,135,10524690,34385,298,0,0,30]
];
const filter=process.argv.slice(2).map(Number);
assert(filter.length===0||filter.length===2&&[1,2,3,4,5].includes(filter[0])&&[10,11,12,13].includes(filter[1]));
for(const row of expected){
 const [h,t]=row;if(filter.length&&(h!==filter[0]||t!==filter[1]))continue;
 const {S,hist}=run(h,t);
 assert.deepEqual(Object.values(S),row);
 assert.deepEqual(hist,h===3&&t===13?{'24:4,4,4,4,1':32,'22:4,4,4,3,2':24}:{});
 console.log(JSON.stringify({S,hist}));
}
