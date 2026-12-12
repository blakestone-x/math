'use strict';
const assert=require('node:assert/strict');
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&16)a^=19;b>>=1;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const n=n=>Array.from({length:n},(_,i)=>i);const tr=a=>{const b=M[a][a],c=M[b][b],d=M[c][c];return a^b^c^d;};
const prod=(p,q)=>M[p[0]^q[0]][p[1]^q[1]];
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const sums=P=>new Set(P.reduce((Q,x)=>[...Q,...Q.map(y=>y^x)],[0])).size;
const key=X=>X.map(x=>x.toString(16)).join('');
function run(t,h){
 const s={t,h,palettes:0,seeds:0,maxCandidates:0,visits:0,completeWeights:0,oldPass:0,completions:0,windows:0},types=[];
 function alloc(L,f,d){if(L.length===h){if(f===0&&d===0)types.push(L);return;}for(let b=0;b<=d;b++)for(let a=1-b;a<=f;a++)alloc([...L,{f:a,d:b,l:18*a+4*b}],f-a,d-b);}alloc([],6,1);
 for(const P of pals(h)){
  const idx=Array(16).fill(-1);P.forEach((r,i)=>idx[r]=i);
  let X=P.slice(),ok=true;for(let j=0;j<3;j++){X=X.map(x=>M[x][x]).sort((a,b)=>a-b);if(key(X)<key(P))ok=false;}if(!ok)continue;s.palettes++;
  for(const a of [6,7])for(const b of t===12?[6,7]:[0]){
   const B=[[0,0],[0,1],[0,a],[1,0],...(b?[[b,0]]:[])];
   if(B.some((Q,i)=>B.slice(i+1).some(T=>prod(Q,T)&&idx[prod(Q,T)]<0)))continue;s.seeds++;
   const O=[];for(let x=1;x<16;x++)for(let y=1;y<16;y++)if(B.every(Q=>!prod(Q,[x,y])||idx[prod(Q,[x,y])]>=0))O.push([x,y]);
   s.maxCandidates=Math.max(s.maxCandidates,O.length);
   const V=[...B,...O],pp=V.map(A=>V.map(B=>prod(A,B))),sel=B.map((_,i)=>i),W=Array(V.length).fill(0),rows=Array(16).fill(0),cols=rows.slice(),rm=rows.slice(),cm=rows.slice(),E=Array(h).fill(0);
   let D=0;for(const i of sel){W[i]=1;const [x,y]=V[i];rows[x]++;cols[y]++;for(let j=0;j<i;j++){let p=pp[i][j];if(p)E[idx[p]]++;else D++;}}
   const os=Array.from({length:O.length},(_,i)=>i+B.length);
   function finish(D,T){
    s.completeWeights++;
    if(D<18)return;s.oldPass++;
    if(sel.some(i=>{const [x,y]=V[i];return rows[x]+cols[y]-W[i]-1>16-t;}))return;s.completions++;
    for(const A of T)if(A.every((z,r)=>E[r]>=z.l&&E[r]<=z.l+24-D)){
     s.windows++;}
   }
   function go(L,left,D,T){
    s.visits++;
    if(left===0){finish(D,T);return;}
    if(L.length*3<left)return;
    const U=[],rs=Array(16).fill(0),cs=rs.slice();
    for(const i of L){const [x,y]=V[i];if(rm[x]||cm[y]||rows[x]>=3||cols[y]>=3)continue;
     U.push(i);const w=rows[x]||cols[y]?1:3;rs[x]+=w;cs[y]+=w;
    }
    if(U.length*3<left||Math.min(rs.reduce((a,b,i)=>a+Math.min(b,3-rows[i]),0),cs.reduce((a,b,i)=>a+Math.min(b,3-cols[i]),0))<left)return;
    for(let k=0;k<U.length;k++){
     if((U.length-k)*3<left)break;
     const i=U[k],[x,y]=V[i],C=U.slice(k+1).filter(j=>!pp[i][j]||idx[pp[i][j]]>=0),max=Math.min(left,rows[x]||cols[y]?1:3),delta=Array(h).fill(0),dp=rows[x]+cols[y];
     for(const j of sel)if(pp[i][j])delta[idx[pp[i][j]]]+=W[j];
     sel.push(i);
     for(let w=1;w<=max;w++){
      const d=D+w*dp+w*(w-1)/2;if(d>24)continue;
      const Q=T.filter(A=>A.every((z,r)=>E[r]+w*delta[r]<=z.l+Math.min(6,24-d)));
      if(!Q.length)continue;
      W[i]=w;rows[x]+=w;cols[y]+=w;if(w>1)rm[x]=cm[y]=1;for(let r=0;r<h;r++)E[r]+=w*delta[r];
      go(C,left-w,d,Q);
      for(let r=0;r<h;r++)E[r]-=w*delta[r];if(w>1)rm[x]=cm[y]=0;rows[x]-=w;cols[y]-=w;W[i]=0;
     }
     sel.pop();
    }
   }
   go(os,t,D,types);
  }
 }
 return s;
}

for(let a=0;a<16;a++)for(let b=0;b<16;b++)for(let c=0;c<16;c++){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(let a=1;a<16;a++){assert.equal(M[a][1],a);assert(M[a].includes(1));}
assert.deepEqual(n(16).filter(a=>(M[a][a]^a^1)===0),[6,7]);
const report=[12,13].flatMap(t=>[2,3,4,5,6,7].map(h=>run(t,h)));
const rows=report.map(z=>[z.t,z.h,z.palettes,z.seeds,z.maxCandidates,z.visits,z.completeWeights,z.oldPass,z.completions,z.windows]);
assert.deepEqual(rows,[
 [12,2,4,0,0,0,0,0,0,0],[12,3,25,4,9,4,0,0,0,0],[12,4,94,12,9,12,0,0,0,0],[12,5,257,72,10,72,0,0,0,0],
 [12,6,508,220,12,1035,0,0,0,0],[12,7,761,516,17,62774,335,120,120,0],
 [13,2,4,1,0,1,0,0,0,0],[13,3,25,8,9,8,0,0,0,0],[13,4,94,42,9,42,0,0,0,0],[13,5,257,146,11,218,0,0,0,0],
 [13,6,508,365,15,2356,0,0,0,0],[13,7,761,654,20,191950,2003,120,0,0]
]);
console.log(JSON.stringify(report));
