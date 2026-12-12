'use strict';
const assert=require('node:assert/strict');
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&16)a^=19;b>>=1;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const n=n=>Array.from({length:n},(_,i)=>i);const tr=a=>{const b=M[a][a],c=M[b][b],d=M[c][c];return a^b^c^d;};
const prod=(p,q)=>M[p[0]^q[0]][p[1]^q[1]];
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const sums=P=>new Set(P.reduce((Q,x)=>[...Q,...Q.map(y=>y^x)],[0])).size;
const key=X=>X.map(x=>x.toString(16)).join('');
function check(h){
 const s={h,pal:0,profiles:0,big:0,maxCand:0,best:0},cases=[];
 for(const P of pals(h)){
  const R=new Set(P);
  let X=P.slice(),ok=true;for(let j=0;j<3;j++){X=X.map(x=>M[x][x]).sort((a,b)=>a-b);if(key(X)<key(P))ok=false;}if(!ok)continue;
  if(sums(P)<16||n(16).slice(1).some(l=>P.every(x=>tr(M[l][x])===1)))continue;s.pal++;
  for(const a of P.slice(1)){
   const B=[[0,0],[0,1],[0,a],[1,0]],O=[];
   for(let x=2;x<16;x++)for(let y=1;y<16;y++){
    const Q=[x,y];if(B.every(T=>!prod(Q,T)||R.has(prod(Q,T))))O.push(Q);
   }
   s.profiles++;s.maxCand=Math.max(s.maxCand,O.length);
   let best=0,BEST=[];
   function go(V,C){
    if(V.length>best){best=V.length;BEST=V;}
    if(V.length+C.length<=best)return;
    if(best>=13)return;
    for(let i=0;i<C.length;i++){
     if(V.length+C.length-i<=best)break;
     go([...V,C[i]],C.slice(i+1).filter(Q=>R.has(prod(C[i],Q))));
    }
   }
   go([],O);s.best=Math.max(s.best,best);
   if(best>=13){s.big++;if(cases.length<20)cases.push({P,a,BEST});}
  }
 }
 return {s,cases};
}


function t14(h){
 let stats={h,palettes:0,maxCandidates:0,visits:0,complete:0,windows:0,};let types=[];
 function allocate(L){if(L.length===h){if(L.reduce((a,b)=>a+b,0)===7)types.push(L);return;}for(let z=1;z+L.reduce((a,b)=>a+b,0)+h-L.length-1<=7;z++)allocate([...L,z]);}allocate([]);
 for(const P of pals(h)){
  const R=new Set(P),idx=Array(16).fill(-1);P.forEach((r,i)=>idx[r]=i);
  let X=P.slice(),ok=true;for(let j=0;j<3;j++){X=X.map(x=>M[x][x]).sort((a,b)=>a-b);if(key(X)<key(P))ok=false;}if(!ok)continue;
  if(sums(P)<16||n(16).slice(1).some(l=>P.every(x=>tr(M[l][x])===1)))continue;stats.palettes++;
  const B=[[0,0],[0,1],[1,0]],O=[];
  for(let x=1;x<16;x++)for(let y=1;y<16;y++){
   const Q=[x,y];if(B.every(T=>!prod(Q,T)||R.has(prod(Q,T))))O.push(Q);
  }
  stats.maxCandidates=Math.max(stats.maxCandidates,O.length);
  const all=[...B,...O],ps=all.map(A=>all.map(B=>prod(A,B))),weights=[1,1,1],selected=[0,1,2];
  const row=[2,1,...Array(14).fill(0)],col=row.slice(),E=Array(h).fill(0);E[0]=1;
  const os=Array.from({length:O.length},(_,i)=>i+3);
  function finish(d){
   stats.complete++;
   const opts=types.filter(A=>A.every((a,k)=>E[k]>=18*a&&E[k]<=18*a+10-d));
   stats.windows+=opts.length;
  }
  function go(C,t,d){
   stats.visits++;
   if(t===0){if(d>=4)finish(d);return;}
   if(C.length*2<t||d>10)return;
   const rs=Array(16).fill(0),cs=rs.slice();for(let j of C){const [x,y]=all[j];if(row[x]>=2||col[y]>=2)continue;rs[x]+=col[y]?1:2;cs[y]+=row[x]?1:2;}
   if(Math.min(rs.reduce((s,v,i)=>s+Math.min(v,2-row[i]),0),cs.reduce((s,v,i)=>s+Math.min(v,2-col[i]),0))<t)return;
   for(let z=0;z<C.length;z++){
    if((C.length-z)*2<t)break;
    const j=C[z],[x,y]=all[j];if(row[x]>=2||col[y]>=2)continue;
    const delta=Array(h).fill(0);for(let i=0;i<selected.length;i++){const q=idx[ps[j][selected[i]]];if(q>=0)delta[q]+=weights[i];}
    const D=C.slice(z+1).filter(k=>!ps[j][k]||idx[ps[j][k]]>=0);const D0=row[x]+col[y];
    selected.push(j);
    for(let w=1;w<=Math.min(t,2-row[x],2-col[y]);w++){
     const d2=d+w*D0+(w-1);if(d2>10)continue;
     weights.push(w);row[x]+=w;col[y]+=w;for(let i=0;i<h;i++)E[i]+=w*delta[i];
     go(D,t-w,d2);
     for(let i=0;i<h;i++)E[i]-=w*delta[i];row[x]-=w;col[y]-=w;weights.pop();
    }
    selected.pop();
   }
  }
  go(os,14,2);
 }
 return stats;
}


for(let a=0;a<16;a++)for(let b=0;b<16;b++)for(let c=0;c<16;c++){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(let a=1;a<16;a++){assert.equal(M[a][1],a);assert(M[a].includes(1));}
const triangles=[5,6,7].map(h=>check(h).s),paths=[5,6,7].map(t14);
assert.deepEqual(triangles,[{h:5,pal:158,profiles:632,big:0,maxCand:8,best:4},{h:6,pal:454,profiles:2270,big:0,maxCand:12,best:7},{h:7,pal:744,profiles:4464,big:0,maxCand:18,best:10}]);
assert.deepEqual(paths,[{h:5,palettes:158,maxCandidates:15,visits:558,complete:2,windows:0},{h:6,palettes:454,maxCandidates:24,visits:20669,complete:2011,windows:0},{h:7,palettes:744,maxCandidates:34,visits:1135873,complete:244713,windows:0}]);
console.log(JSON.stringify({triangles,paths}));
