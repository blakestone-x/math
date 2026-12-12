'use strict';
// Exact eleven-point external rook axis scan for five frequent root colors.
// Run: node verify_f16_q5_empty_shoulders_17.js (no inputs).
const assert=require('node:assert/strict');

let p=[];function part(l,b,P){if(!l){p.push(P);return;}for(let a=Math.min(l,b);a>=1;a--)part(l-a,a,[...P,a]);}part(11,5,[]);
const ch=n=>n*(n-1)/2;let profs=[];
for(let i=0;i<p.length;i++)for(let j=i;j<p.length;j++){
 const rows=p[i],cols=p[j];const E=rows.reduce((s,x)=>s+ch(x),0)+cols.reduce((s,x)=>s+ch(x),0);
 if(E<25)continue;
 let rem=cols.slice(),matrix=rows.map(()=>Array(cols.length).fill(0));
 function row(k,m){if(k===rows.length){const n=55-E+m;if(n<=30)profs.push({rows,cols,matrix:matrix.map(x=>x.slice()),n});return;}
 function col(l,left,m){
  if(l===cols.length){if(!left)row(k+1,m);return;}
  for(let a=0;a<=Math.min(rem[l],left);a++){
   if(a&&rows[k]+cols[l]-a>6)continue;
   if(55-E+m+ch(a)>30)break;
   matrix[k][l]=a;rem[l]-=a;col(l+1,left-a,m+ch(a));rem[l]+=a;matrix[k][l]=0;
  }
 }
 col(0,rows[k],m);}
 row(0,0);
}

assert.equal(p.length,37);
const H={};for(const {n} of profs)H[n]=(H[n]||0)+1;
assert.equal(profs.length,70);assert.deepEqual(H,{'30':70});
const matchingHist={},maxEight=[];
for(const {matrix:M} of profs){
 let best=0;
 function match(i,used,w){
  if(i===M.length){best=Math.max(best,w);return;}
  match(i+1,used,w);
  for(let j=0;j<M[i].length;j++)if(M[i][j]&&!(used>>j&1))match(i+1,used|1<<j,w+M[i][j]);
 }
 match(0,0,0);
 matchingHist[best]=(matchingHist[best]||0)+1;
 if(best===8)maxEight.push(M);
}
assert.deepEqual(matchingHist,{'3':14,'4':12,'5':13,'6':26,'7':3,'8':2});
assert.deepEqual(maxEight,[[[0,4,1],[4,0,1],[1,0,0]],[[4,0,1],[0,4,1],[1,0,0]]]);
function mul(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const F=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
for(let a=1;a<16;a++)if(!F[a].includes(1))throw Error('invalid field');
const e=(a,b)=>(a<<4)|b, u=z=>z>>4,v=z=>z&15;
const prod=(A,B)=>F[u(A)^u(B)][v(A)^v(B)];
const subs=X=>Array.from({length:1<<X.length},(_,k)=>X.filter((_,i)=>k>>i&1));
function pals(k,lo=2,L=[1]){if(k===1)return [L];return Array.from({length:16-lo},(_,i)=>i+lo).flatMap(x=>pals(k-1,x+1,[...L,x]));}
function countW(n,N,P=[]){if(n===1)return [[...P,N]];let L=[];for(let i=1;i<=N-n+1;i++)L.push(...countW(n-1,N-i,[...P,i]));return L;}
const boards=new Map();
for(let p of profs)for(let M of [p.matrix,p.matrix[0].map((_,c)=>p.matrix.map(row=>row[c]))]){
 const key=JSON.stringify(M);if(boards.has(key))continue;
 const sites=[];for(let i=0;i<M.length;i++)for(let j=0;j<M[i].length;j++)if(M[i][j])sites.push({x:i,y:j,w:M[i][j]});
 boards.set(key,sites);
}

const B=[...boards.values()];assert.equal(B.length,135);
function scan(K){
 const stats={K,boards:B.length,palettes:0,inside:0,prepared:0,maxCandidates:0,candidates:0,complete:0};
 for(const R of pals(K)){
  let Z=R.slice(),keep=true;for(let i=0;i<3;i++){Z=Z.map(x=>F[x][x]).sort((a,b)=>a-b);if(Z.join(',')<R.join(','))keep=false;}
  if(!keep)continue;stats.palettes++;
  const ri=Array.from({length:16},(_,i)=>R.indexOf(i));
  for(const I of subs(R.slice(1)).map(z=>[0,...z.map(w=>w^1)])){
   if(I.length<2)continue;stats.inside++;
   const domains=[];
   for(let x=1;x<16;x++)if(!I.includes(x))for(let y=1;y<16;y++){
    const P=e(x,y),q=prod(P,e(1,1));if(q&&ri[q]<0)continue;
    if(I.every(s=>ri[F[x^s][y]]>=0))domains.push(P);
   }
   stats.maxCandidates=Math.max(stats.maxCandidates,domains.length);
   for(const V of B){
    const ns=V.length,assign=Array(ns).fill(-1),domains0=V.map((_,i)=>domains.filter(z=>((u(z)===1)===(V[i].x===V[0].x))&&((v(z)===1)===(V[i].y===V[0].y))));
    if(domains0.some(d=>!d.length))continue;stats.prepared++;
    assign[0]=e(1,1);
    function legal(i,z,j,w){
     const q=prod(z,w);
     return (V[i].x===V[j].x)===(u(z)===u(w))&&(V[i].y===V[j].y)===(v(z)===v(w))&&(!q||ri[q]>=0);
    }
    function visit(n,D){
     if(n===ns){stats.complete++;return;}
     let k=-1;for(let i=1;i<ns;i++)if(assign[i]<0&&(k<0||D[i].length<D[k].length))k=i;
     assert(k>=0);
     for(const z of D[k]){
      stats.candidates++;assign[k]=z;
      const Q=D.map((L,i)=>assign[i]>=0?L:L.filter(w=>legal(i,w,k,z)));
      if(!Q.some((L,i)=>assign[i]<0&&!L.length))visit(n+1,Q);
      assign[k]=-1;
     }
    }
    visit(1,domains0);
   }
  }
 }
 return stats;
}
const scans=[2,3,4,5].map(scan);
assert.deepEqual(scans,[
 {K:2,boards:135,palettes:4,inside:4,prepared:0,maxCandidates:2,candidates:0,complete:0},
 {K:3,boards:135,palettes:25,inside:75,prepared:270,maxCandidates:6,candidates:330,complete:0},
 {K:4,boards:135,palettes:94,inside:658,prepared:14040,maxCandidates:12,candidates:15546,complete:0},
 {K:5,boards:135,palettes:257,inside:3855,prepared:97545,maxCandidates:18,candidates:125969,complete:0}
]);
console.log(JSON.stringify({rook:{partitions:p.length,boards:profs.length,outsideRootEdgeHistogram:H,matchingHist,maxEight},scans}));
