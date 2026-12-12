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
 const ftotal=droot?3:4;
 for(const S of alloc(h,ftotal+(droot?1:0)))for(const di of droot?Array.from({length:h},(_,i)=>i):[-1]){
 const A=S.map((s,i)=>{const d=+(i===di),f=s-d;return {d,f,n:s,l:18*f+4*d,pc:s===1?(d?1:2):s===2?(d?7:8):99};});
 res.push(A);
 }
 return res;
}
function go(k,t,droot){
 let S={k,t,droot,palettes:0,seedSets:0,seeds:0,maxCandidates:0,initialPass:0,nodes:0,boards:0};
 const oldMax=droot?78:64,oldMin=droot?72:58,rMax=136-oldMin;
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
   if(O.length*8<t)continue;
   for(let w0=1;w0<=t-1;w0++)for(let p=Math.max(a.length,9-t);p<=8-w0;p++){
    const q=17-t-w0-p;if(q<Math.max(b.length,9-t)||q>8-w0)continue;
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
     if(L.length*8<left)return;
     const rx=X.map(()=>0),cy=X.map(()=>0),U=[];
     for(const j of L){const [x,y]=V[j],w=Math.min(8-row[x],8-col[y],left);if(w<=0)continue;U.push(j);rx[x]+=w;cy[y]+=w;}
     if(Math.min(rx.reduce((s,w,i)=>s+Math.min(w,8-row[i]),0),cy.reduce((s,w,i)=>s+Math.min(w,8-col[i]),0))<left)return;
     for(let i=0;i<U.length;i++){
      if((U.length-i)*8<left)break;
      const j=U[i],[x,y]=V[j],p=Math.min(8-row[x],8-col[y],left),delta=Array(k).fill(0),q=row[x]+col[y];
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
 [1,2,true,1,1,1,1,1,1,0],
 [1,3,true,1,1,3,1,3,3,0],
 [1,4,true,1,1,6,1,6,6,0],
 [1,5,true,1,1,10,1,10,10,0],
 [1,6,true,1,1,15,1,15,15,0],
 [1,7,true,1,1,21,1,21,21,0],
 [2,2,true,2,4,2,1,2,2,0],
 [2,3,true,2,4,6,1,6,6,0],
 [2,4,true,2,4,12,1,12,12,0],
 [2,5,true,2,4,20,1,20,20,0],
 [2,6,true,2,4,30,1,30,30,0],
 [2,7,true,2,4,42,1,42,42,0],
 [3,2,true,5,23,44,5,11,11,0],
 [3,3,true,5,23,114,5,48,93,0],
 [3,4,true,5,23,195,5,96,250,0],
 [3,5,true,5,23,275,5,160,457,0],
 [3,6,true,5,23,345,5,230,708,0],
 [3,7,true,5,23,399,5,331,1006,0],
 [4,2,true,8,90,1427,11,0,0,0],
 [4,3,true,8,90,3248,11,0,0,0],
 [4,4,true,8,90,4784,11,0,0,0],
 [4,5,true,8,90,5656,11,41,70,0],
 [4,6,true,8,90,5731,11,430,988,0],
 [4,7,true,8,90,5068,11,1534,5415,0],
 [1,2,false,1,1,1,1,1,1,0],
 [1,3,false,1,1,3,1,3,3,0],
 [1,4,false,1,1,6,1,6,6,0],
 [1,5,false,1,1,10,1,10,10,0],
 [1,6,false,1,1,15,1,15,15,0],
 [1,7,false,1,1,21,1,21,21,0],
 [1,8,false,1,1,28,1,28,28,0],
 [1,9,false,1,1,0,1,0,0,0],
 [2,2,false,2,4,2,1,2,2,0],
 [2,3,false,2,4,6,1,6,6,0],
 [2,4,false,2,4,12,1,12,12,0],
 [2,5,false,2,4,20,1,20,20,0],
 [2,6,false,2,4,30,1,30,30,0],
 [2,7,false,2,4,42,1,42,42,0],
 [2,8,false,2,4,56,1,56,56,0],
 [2,9,false,2,4,0,1,0,0,0],
 [3,2,false,5,23,44,5,11,11,0],
 [3,3,false,5,23,114,5,48,85,0],
 [3,4,false,5,23,195,5,96,228,0],
 [3,5,false,5,23,275,5,160,419,0],
 [3,6,false,5,23,345,5,230,674,0],
 [3,7,false,5,23,399,5,331,1010,0],
 [3,8,false,5,23,434,5,411,1448,0],
 [3,9,false,5,23,210,5,208,752,0],
 [4,2,false,8,90,1427,11,0,0,0],
 [4,3,false,8,90,3248,11,0,0,0],
 [4,4,false,8,90,4784,11,0,0,0],
 [4,5,false,8,90,5656,11,57,90,0],
 [4,6,false,8,90,5731,11,446,1008,0],
 [4,7,false,8,90,5068,11,1544,5437,0],
 [4,8,false,8,90,3864,11,2240,12629,0],
 [4,9,false,8,90,1463,11,1015,8223,0]
];
const mode=process.argv[2]??'both';assert(['both','root','deeper'].includes(mode));
for(const row of expected){
 const [h,t,isRoot]=row;if(mode!=='both'&&(mode==='root')!==isRoot)continue;
 const actual=go(h,t,isRoot);assert.deepEqual(Object.values(actual),row);assert.equal(actual.boards,0);
 console.log(JSON.stringify(actual));
}
