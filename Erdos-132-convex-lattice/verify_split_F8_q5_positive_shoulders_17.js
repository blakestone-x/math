'use strict';
const assert=require('node:assert/strict');
const X=Array.from({length:8},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&8)a^=11;b>>=1;}return z;}
const M=X.map(a=>X.map(b=>mul(a,b))), pr=([x,y],[a,b])=>M[x^a][y^b], ch=w=>w*(w-1)/2;
function sets(h,n=2,L=[1]){if(h===1)return [L];return X.slice(n).flatMap(x=>sets(h-1,x+1,[...L,x]));}
function alloc(h,n,min=1){if(!h)return n===0?[[]]:[];const L=[];for(let a=min;a<=n-(h-1)*min;a++)for(const A of alloc(h-1,n-a,min))L.push([a,...A]);return L;}
const palrep=h=>sets(h).filter(R=>{let Z=R;for(let i=0;i<2;i++){Z=Z.map(x=>M[x][x]).sort((a,b)=>a-b);if(Z.join('')<R.join(''))return false;}return true;});
function types(h,droot){
 const res=[];
 const ftotal=droot?4:5;
 for(const S of alloc(h,ftotal+(droot?1:0)))for(const di of droot?Array.from({length:h},(_,i)=>i):[-1]){
 const A=S.map((s,i)=>{const d=+(i===di),f=s-d;return {d,f,n:s,l:18*f+4*d,pc:s===1?(d?1:2):s===2?(d?7:8):99};});
 res.push(A);
 }
 return res;
}
function go(k,t,droot){
 let S={k,t,droot,palettes:0,seedSets:0,seeds:0,maxCandidates:0,initialPass:0,nodes:0,boards:0};
 const oldMax=droot?60:46,oldMin=droot?54:40,rMax=136-oldMin;
 for(const R of palrep(k)){
  S.palettes++;const C0=types(k,droot),ind=X.map(x=>R.indexOf(x)),sh=[];
  for(let m=0;m<1<<(k-1);m++)sh.push([1,...R.slice(1).filter((_,j)=>m>>j&1)]);
  for(const a of sh)for(const b of sh){
   if(a.join('')>b.join('')||a.some(x=>b.some(y=>ind[M[x][y]]<0)))continue;
   if(a.length+b.length>=17-t)continue;
   const B=[[0,0],...a.map(y=>[0,y]),...b.map(x=>[x,0])],O=[];
   for(let x=1;x<8;x++)for(let y=1;y<8;y++)if(B.every(P=>!pr(P,[x,y])||ind[pr(P,[x,y])]>=0))O.push([x,y]);
   S.seedSets++;S.maxCandidates=Math.max(S.maxCandidates,O.length);
   const V=[...B,...O],n=V.length,P=V.map(Q=>V.map(Y=>ind[pr(Q,Y)])),L0=O.map((_,i)=>i+B.length);
   if(O.length*6<t)continue;
   for(let w0=1;w0<=t-5;w0++)for(let p=Math.max(a.length,11-t);p<=6-w0;p++){
    const q=17-t-w0-p;if(q<Math.max(b.length,11-t)||q>6-w0)continue;
    for(const A of alloc(a.length,p))for(const F of alloc(b.length,q))seed([w0,...A,...F]);
   }
   function seed(W0){
    S.seeds++;
    const sel=B.map((_,i)=>i),W=Array(n).fill(0),row=X.map(()=>0),col=X.map(()=>0),E=Array(k).fill(0);
    let D=0;for(let i=0;i<B.length;i++){const w=W0[i],[x,y]=V[i];W[i]=w;row[x]+=w;col[y]+=w;D+=ch(w);
     for(let j=0;j<i;j++){const h=P[i][j];if(h>=0)E[h]+=w*W[j];else D+=w*W[j];}}
    if(D>oldMax||!deg())return;
    const opts=C0.filter(A=>A.every((a,r)=>E[r]<=a.l+Math.min(6,oldMax-D)));
    if(!opts.length)return;
    const U=pairCaps(),f=opts.filter(A=>A.every((a,i)=>U[i]<=a.pc));if(!f.length)return;
    S.initialPass++;walk(L0,t,D,f);
    function deg(){return sel.every(i=>{const [x,y]=V[i];return row[x]+col[y]-W[i]-1<=16-t;});}
    function pairCaps(){
     const Z=Array(k).fill(0),N=sel.length;
     for(let a=0;a<N;a++)for(let b=0;b<=a;b++){
      const i=sel[a],j=sel[b];if(i===j&&W[i]<2)continue;
      const R=Array(k).fill(0);
      for(const l of sel){const r=P[i][l];if(r>=0&&r===P[j][l])R[r]+=W[l];}
      for(let r=0;r<k;r++)if(R[r]>Z[r])Z[r]=R[r];
     }
     return Z;
    }
    function walk(L,left,d,opts){
     S.nodes++;
     if(!left){if(d>=oldMin)S.boards++;return;}
     if(L.length*6<left)return;
     const rx=X.map(()=>0),cy=X.map(()=>0),U=[];
     for(const j of L){const [x,y]=V[j],w=Math.min(6-row[x],6-col[y],left);if(w<=0)continue;U.push(j);rx[x]+=w;cy[y]+=w;}
     if(Math.min(rx.reduce((s,w,i)=>s+Math.min(w,6-row[i]),0),cy.reduce((s,w,i)=>s+Math.min(w,6-col[i]),0))<left)return;
     for(let i=0;i<U.length;i++){
      if((U.length-i)*6<left)break;
      const j=U[i],[x,y]=V[j],p=Math.min(6-row[x],6-col[y],left),delta=Array(k).fill(0),q=row[x]+col[y];
      for(const b of sel)if(P[j][b]>=0)delta[P[j][b]]+=W[b];
      const C=U.slice(i+1).filter(w=>P[j][w]>=0||!pr(V[j],V[w]));
      sel.push(j);
      for(let w=1;w<=p;w++){
       const d1=d+w*q+ch(w);if(d1>oldMax)break;
       const A=opts.filter(A=>A.every((a,r)=>E[r]+w*delta[r]<=a.l+Math.min(6,oldMax-d1)));if(!A.length)continue;
       W[j]=w;row[x]+=w;col[y]+=w;for(let r=0;r<k;r++)E[r]+=w*delta[r];
       if(deg()){
        const cap=pairCaps(),F=A.filter(a=>a.every((z,r)=>cap[r]<=z.pc));if(F.length)walk(C,left-w,d1,F);
       }
       for(let r=0;r<k;r++)E[r]-=w*delta[r];row[x]-=w;col[y]-=w;W[j]=0;
      }
      sel.pop();
     }
    }
   }
  }
 }
 return S;
}


for(const a of X)for(const b of X)for(const c of X){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of X.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
const expected=[
 [1,6,true,1,1,1,1,1,1,0],
 [1,7,true,1,1,0,1,0,0,0],
 [1,8,true,1,1,0,1,0,0,0],
 [1,9,true,1,1,0,1,0,0,0],
 [2,6,true,2,4,2,1,2,2,0],
 [2,7,true,2,4,0,1,0,0,0],
 [2,8,true,2,4,0,1,0,0,0],
 [2,9,true,2,4,0,1,0,0,0],
 [3,6,true,5,23,27,5,27,59,0],
 [3,7,true,5,23,47,5,47,103,0],
 [3,8,true,5,23,77,5,77,226,0],
 [3,9,true,5,23,105,5,105,385,0],
 [4,6,true,8,90,566,11,191,989,0],
 [4,7,true,8,90,575,11,325,2550,0],
 [4,8,true,8,90,805,11,667,5494,0],
 [4,9,true,8,90,875,11,855,9900,0],
 [5,6,true,5,160,2038,20,59,129,0],
 [5,7,true,5,160,3511,20,536,2153,0],
 [5,8,true,5,160,3718,20,1536,12580,0],
 [5,9,true,5,160,2924,20,2199,42383,0],
 [1,6,false,1,1,1,1,1,1,0],
 [1,7,false,1,1,0,1,0,0,0],
 [1,8,false,1,1,0,1,0,0,0],
 [1,9,false,1,1,0,1,0,0,0],
 [1,10,false,1,1,0,1,0,0,0],
 [1,11,false,1,1,0,1,0,0,0],
 [2,6,false,2,4,2,1,2,2,0],
 [2,7,false,2,4,0,1,0,0,0],
 [2,8,false,2,4,0,1,0,0,0],
 [2,9,false,2,4,0,1,0,0,0],
 [2,10,false,2,4,0,1,0,0,0],
 [2,11,false,2,4,0,1,0,0,0],
 [3,6,false,5,23,27,5,27,59,0],
 [3,7,false,5,23,47,5,47,103,0],
 [3,8,false,5,23,77,5,77,221,0],
 [3,9,false,5,23,105,5,105,385,0],
 [3,10,false,5,23,130,5,130,818,0],
 [3,11,false,5,23,75,5,75,575,0],
 [4,6,false,8,90,566,11,191,994,0],
 [4,7,false,8,90,575,11,325,2544,0],
 [4,8,false,8,90,805,11,667,5442,0],
 [4,9,false,8,90,875,11,855,9909,0],
 [4,10,false,8,90,775,11,775,16066,0],
 [4,11,false,8,90,365,11,365,11474,0],
 [5,6,false,5,160,2038,20,59,153,0],
 [5,7,false,5,160,3511,20,536,2236,0],
 [5,8,false,5,160,3718,20,1536,12698,0],
 [5,9,false,5,160,2924,20,2199,42578,0],
 [5,10,false,5,160,1725,20,1620,72283,0],
 [5,11,false,5,141,606,20,596,55625,0]
];
const mode=process.argv[2]??'both';assert(['both','root','deeper'].includes(mode));
for(const row of expected){
 const [h,t,isRoot]=row;if(mode!=='both'&&(mode==='root')!==isRoot)continue;
 const actual=go(h,t,isRoot);assert.deepEqual(Object.values(actual),row);assert.equal(actual.boards,0);
 console.log(JSON.stringify(actual));
}
