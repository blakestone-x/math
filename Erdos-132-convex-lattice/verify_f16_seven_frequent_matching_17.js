'use strict';
const assert=require('node:assert/strict');
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&16)a^=19;b>>=1;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const n=n=>Array.from({length:n},(_,i)=>i);const tr=a=>{const b=M[a][a],c=M[b][b],d=M[c][c];return a^b^c^d;};
const prod=(p,q)=>M[p[0]^q[0]][p[1]^q[1]];
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const sums=P=>new Set(P.reduce((Q,x)=>[...Q,...Q.map(y=>y^x)],[0])).size;
const key=X=>X.map(x=>x.toString(16)).join('');
function matching(h,mode){
 let stats={h,mode,palettes:0,anchors:0,maxCand:0,visits:0,complete:0,windows:0};
 const types=[];function alloc(L,f){if(L.length===h){if(!f)types.push(L);return;}
 for(let a=1;a<=f-(h-L.length-1);a++)alloc([...L,a],f-a);}alloc([],7);
 for(const P of pals(h)){
  const idx=Array(16).fill(-1);P.forEach((r,i)=>idx[r]=i);
  let X=P.slice(),ok=true;for(let j=0;j<3;j++){X=X.map(x=>M[x][x]).sort((a,b)=>a-b);if(key(X)<key(P))ok=false;}if(!ok)continue;
  if(sums(P)<16||n(16).slice(1).some(l=>P.every(x=>tr(M[l][x])===1)))continue;stats.palettes++;
  const anchors=mode===0?P.slice(1).map(r=>r^1):[null];
  for(const a of anchors){
   stats.anchors++;
   const B=mode===0?[[0,0],[0,a],[1,1]]:[[0,0],[1,1]],
         init=mode===0?[1,1,1]:mode===1?[2,1]:[2,2],O=[];
   for(let x=1;x<16;x++)for(let y=1;y<16;y++){
    if(x===1&&y===1||mode===0&&y===a)continue;
    const Q=[x,y];
    if(B.every((T,i)=>prod(Q,T)?idx[prod(Q,T)]>=0:init[i]===1&&(mode!==0||i===2)))O.push(Q);
   }
   stats.maxCand=Math.max(stats.maxCand,O.length);
   const V=[...B,...O],Pp=V.map(X=>V.map(Y=>prod(X,Y))),W=Array(V.length).fill(0),Dg=W.slice(),sel=B.map((_,i)=>i),rows=Array(16).fill(0),cols=rows.slice(),rowid=rows.slice().fill(-1),colid=rowid.slice();
   for(let i=0;i<B.length;i++){const [x,y]=B[i];W[i]=init[i];Dg[i]=mode===0?+(i<2):init[i]-1;rows[x]+=W[i];cols[y]+=W[i];rowid[x]=colid[y]=i;}
   const os=Array.from({length:O.length},(_,i)=>i+B.length),E=Array(h).fill(0);
   for(let i=0;i<B.length;i++)for(let j=0;j<i;j++)if(Pp[i][j])E[idx[Pp[i][j]]]+=W[i]*W[j];
   const kind=mode===2?types.filter(A=>A[0]>=2):types;
   function finish(d,opts){
    stats.complete++;
    opts=opts.filter(A=>A.every((f,i)=>E[i]>=18*f&&E[i]<=18*f+10-d));
    stats.windows+=opts.length;
   }
   const maxw=mode===2?2:1;
   function go(C,t,d,opts){
    stats.visits++;
    if(!t){if(d>=4)finish(d,opts);return;}
    if(C.length*maxw<t||d>10)return;
    const U=[];const rs=Array(16).fill(0),cs=rs.slice();
    for(let j of C){
     const [x,y]=V[j],rc=rows[x]+cols[y],prev=rows[x]?rowid[x]:cols[y]?colid[y]:-1;
     if(rc>1||(prev>=0&&Dg[prev]))continue;
     U.push(j);let w=rc?1:maxw;rs[x]+=w;cs[y]+=w;
    }
    if(U.length*maxw<t||Math.min(rs.reduce((s,v,i)=>s+Math.min(v,2-rows[i]),0),cs.reduce((s,v,i)=>s+Math.min(v,2-cols[i]),0))<t)return;
    for(let z=0;z<U.length;z++){
     if((U.length-z)*maxw<t)break;
     const j=U[z],[x,y]=V[j],rc=rows[x]+cols[y],prev=rows[x]?rowid[x]:cols[y]?colid[y]:-1,row0=rowid[x],col0=colid[y],delta=Array(h).fill(0);
     for(const i of sel){const r=idx[Pp[j][i]];if(r>=0)delta[r]+=W[i];}
     const C2=U.slice(z+1).filter(i=>!Pp[i][j]||idx[Pp[i][j]]>=0);
     for(let w=1;w<=Math.min(rc?1:maxw,t);w++){
      const d2=d+rc+w-1;if(d2>10)continue;
      const T=opts.filter(A=>A.every((f,r)=>E[r]+w*delta[r]<=18*f+10-d2)&&(w===1||sel.every(i=>W[i]!==2||A[idx[Pp[i][j]]]>=2)));
      if(!T.length)continue;
      sel.push(j);W[j]=w;Dg[j]=rc+w-1;if(prev>=0)Dg[prev]++;rows[x]+=w;cols[y]+=w;rowid[x]=colid[y]=j;for(let r=0;r<h;r++)E[r]+=w*delta[r];
      go(C2,t-w,d2,T);
      for(let r=0;r<h;r++)E[r]-=w*delta[r];rows[x]-=w;cols[y]-=w;rowid[x]=row0;colid[y]=col0;if(prev>=0)Dg[prev]--;Dg[j]=W[j]=0;sel.pop();
     }
    }
   }
   go(os,17-init.reduce((a,b)=>a+b,0),mode===2?2:1,kind);
  }
 }
 return stats;
}

for(let a=0;a<16;a++)for(let b=0;b<16;b++)for(let c=0;c<16;c++){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(let a=1;a<16;a++){assert.equal(M[a][1],a);assert(M[a].includes(1));}
const report=[matching(5,0),matching(6,0),matching(7,0),matching(5,1),matching(5,2)];
assert.deepEqual(report,[
 {h:5,mode:0,palettes:158,anchors:632,maxCand:16,visits:646,complete:0,windows:0},
 {h:6,mode:0,palettes:454,anchors:2270,maxCand:25,visits:5703,complete:0,windows:0},
 {h:7,mode:0,palettes:744,anchors:4464,maxCand:35,visits:56984,complete:0,windows:0},
 {h:5,mode:1,palettes:158,anchors:158,maxCand:46,visits:4586,complete:0,windows:0},
 {h:5,mode:2,palettes:158,anchors:158,maxCand:38,visits:668907,complete:184,windows:0}
]);
console.log(JSON.stringify(report));
