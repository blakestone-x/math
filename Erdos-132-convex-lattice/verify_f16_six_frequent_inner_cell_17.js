'use strict';
// Exact normalized F16 board scan: six frequent root colors, empty shoulders and one inside digit cell.
// Replay with Node; no input files.
const assert=require('node:assert/strict');

function mul(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const prod=(a,b)=>M[a[0]^b[0]][a[1]^b[1]], bit=i=>1<<i;
const subs=X=>Array.from({length:1<<X.length},(_,i)=>X.filter((_,j)=>i>>j&1));
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const pop=m=>{let n=0;while(m){m&=m-1;n++;}return n;};
function weighted(m,W){let n=0;while(m){const l=m&-m;m^=l;n+=W[31-Math.clz32(l)];}return n;}

function types(k){
 const out=[];
 let F=[];
 function fill(j,left){
  if(j===k){if(left===0)out.push(F.map(f=>({f,d:0,l:18*f,h:18*f+6,pairCap:f===1?2:f===2?8:99,bigCap:f===2?5:99})));return;}
  for(let a=1;a<=left;a++){F[j]=a;fill(j+1,left-a);}
 }
 fill(0,6);
 return out;
}
function has4(nb,W,minRight){
 function rec(start,c,and){
   if(c>=4)return weighted(and,W)>=minRight;
   for(let j=start;j<W.length;j++){const a=and&nb[j];if(weighted(a,W)<minRight)continue;if(rec(j+1,c+W[j],a))return true;}
   return false;
 }
 return rec(0,0,(1<<W.length)-1);
}
// The field-table validation is deliberately independent of the scan loops.
for(let a=0;a<16;a++){
 if(M[a][1]!==a||(a&&!M[a].includes(1)))throw Error("invalid multiplication table");
 for(let b=0;b<16;b++)for(let c=0;c<16;c++)
  if(M[a][b]!==M[b][a]||M[M[a][b]][c]!==M[a][M[b][c]]||M[a][b^c]!==(M[a][b]^M[a][c]))throw Error("invalid field");
}
if((6^7)!==1||M[6][6]!==7||M[7][7]!==6)throw Error("bad F4 labels");
const axis=a=>Math.min(a,M[a][6],M[a][7]);

function run(k,I){
 const t=17-I,cap=I;
 const stats={k,I,t,palettes:0,supports:0,staticAlloc:0,weights:0,degreeOK:0,windowsOK:0,bicliquesOK:0,maxOutsideCand:0};
 const profiles={}, examples=[];
 const allocations=types(k).map(A=>A.map(z=>({...z,radialCap:Math.min(z.f===1?1:z.f===2?(I===5?3:4):99,Math.floor(z.h/I))})))
    .filter(A=>A.reduce((s,z)=>s+z.radialCap,0)>=t);
 if(!allocations.length)return {stats,profiles,examples};
 for(const R of pals(k)){
  let Q=R.slice(),ok=true;
  for(let j=0;j<3;j++){Q=Q.map(x=>M[x][x]).sort((a,b)=>a-b);if(Q.join(',')<R.join(','))ok=false;}if(!ok)continue;
  stats.palettes++;
  const B=[[0,0],[1,1]],O=[];
  for(let x=1;x<16;x++)for(let y=1;y<16;y++){
   if(x===1&&y===1)continue;
   const P=[x,y];if(B.every(Q=>!prod(P,Q)||R.includes(prod(P,Q))))O.push(P);
  }
  stats.maxOutsideCand=Math.max(stats.maxOutsideCand,O.length);
  function profile(V){
   const n=V.length,E=Array(k).fill(0),rw=Array(k).fill(0),row=Array(16).fill(0),col=Array(16).fill(0),W=Array(n).fill(1);
   W[0]=I;
   const nb=R.map(()=>Array(n).fill(0)), directions=R.map(()=>new Set());const edges=R.map(()=>[]);
   const radial=[-1,...V.slice(1).map(([x,y])=>R.indexOf(M[x][y]))];
   for(let i=0;i<n;i++){
    row[V[i][0]]+=W[i];col[V[i][1]]+=W[i];
    if(i)rw[radial[i]]++;
    for(let j=0;j<i;j++){const r=R.indexOf(prod(V[i],V[j]));if(r<0)continue;
     E[r]+=W[i]*W[j];nb[r][i]|=bit(j);nb[r][j]|=bit(i);directions[r].add(axis(V[i][0]^V[j][0]));edges[r].push([i,j]);}
   }
   if(row.some(x=>x>cap)||col.some(x=>x>cap))return;
   const iso=V.map(([x,y],j)=>j>0&&row[x]===1&&col[y]===1);
   const comm=[],triMask=Array(k).fill(0),cliq=Array(k).fill(false);
   for(let r=0;r<k;r++){
    const A=[];const P=nb[r];
    for(let i=0;i<n;i++)for(let j=i;j<n;j++){
     const m=P[i]&P[j];if(m)A.push([i===j?j:-1,m]);
     if(i===j||!(P[i]&bit(j)))continue;
     let z=m;while(z){const l=z&-z;z^=l;const k=31-Math.clz32(l);
      triMask[r]|=bit(i)|bit(j)|l;if(m&P[k])cliq[r]=true;
     }
    }
    comm.push(A);
   }
   let opts=allocations.filter(A=>A.every((z,r)=>{
    if(E[r]>z.h||rw[r]>z.radialCap)return false;
    if(z.f===1&&(cliq[r]||directions[r].size===1||(triMask[r]&1)))return false;
    return comm[r].every(([i,m])=>(i>=0&&W[i]<2)||weighted(m,W)<=z.pairCap);
   }));
   if(!opts.length)return;stats.staticAlloc+=opts.length;
   function walk(i,left,opts){
    if(i===n){if(left)return;stats.weights++;
     if(nb[0].some((_,j)=>nb.reduce((a,N)=>a+weighted(N[j],W),0)<t))return;
     stats.degreeOK++;
     for(const A of opts){
      if(!A.every((Z,r)=>E[r]>=Z.l&&E[r]<=Z.h))continue;
      stats.windowsOK++;
      if(A.some((Z,r)=>Z.bigCap<99&&has4(nb[r],W,Z.bigCap)))continue;
      stats.bicliquesOK++;
      const sw=W.slice(1).sort((a,b)=>b-a),total=E.reduce((a,b)=>a+b,0);
      if(I===4){
       assert(k===2&&A.every(z=>z.f===3));
       assert(V.every((P,i)=>V.slice(i+1).every(Q=>prod(P,Q)!==0)));
       assert(sw.join(',')===(total===112?'4,4,4,1':'4,4,3,2'));
       assert(total===112||total===114);
      }else if(k===1){
       assert(total===108&&sw.join(',')==='4,4,4');
      }else if(k===2){
       assert(A.every(z=>z.f===3));
       assert(total>=111&&total<=114);
       assert(V.every((P,i)=>V.slice(i+1).every(Q=>prod(P,Q)!==0)));
       assert(total===114||sw[0]>=4);
      }else {assert(k===3&&total===114);}
      let key=JSON.stringify({I,k,E:E.slice().sort((a,b)=>a-b),weights:sw});profiles[key]=(profiles[key]||0)+1;
      if(examples.length<12)examples.push({I,R,V,W:W.slice(),E:E.slice(),A});
     }return;
    }
    const [x,y]=V[i],r0=radial[i];
    // Site (1,1) normalized as a maximum-population outside site.
    const L=Math.min(left-(n-i-1),cap+1-row[x],cap+1-col[y],iso[i]?left:1,i>1?W[1]:left);
    const add=nb.map(N=>weighted(N[i],W));
    for(let w=1;w<=L;w++){
     if(w>1){W[i]++;row[x]++;col[y]++;rw[r0]++;for(let r=0;r<k;r++)E[r]+=add[r];}
     if(E.reduce((s,x)=>s+x,0)>114)break;
     const ok=opts.filter(A=>A.every((Z,r)=>
      E[r]<=Z.h&&rw[r]<=Z.radialCap&&(!(Z.f===1&&w>1&&(triMask[r]&bit(i))))&&
      comm[r].every(([z,m])=>(z>=0&&W[z]<2)||weighted(m,W)<=Z.pairCap)));
     if(ok.length)walk(i+1,left-w,ok);
    }
    const back=W[i]-1;W[i]=1;row[x]-=back;col[y]-=back;rw[r0]-=back;for(let r=0;r<k;r++)E[r]-=back*add[r];
   }
   walk(1,t,opts);
  }
  function rec(V,O,mask){
   if(mask===(1<<k)-1){stats.supports++;profile(V);}
   if(V.length===t+1)return;
   for(let i=0;i<O.length;i++){
    const P=O[i],m=V.reduce((s,Q)=>{let r=R.indexOf(prod(P,Q));return r<0?s:s|bit(r);},mask);
    rec([...V,P],O.slice(i+1).filter(Q=>!prod(P,Q)||R.includes(prod(P,Q))),m);
   }
  }
  rec(B,O,1);
 }
 return {stats,profiles,examples};
}

const reports=[4,5].flatMap(I=>[1,2,3,4].map(k=>run(k,I)));
const summary=reports.map(({stats:z})=>[z.I,z.k,z.palettes,z.supports,z.staticAlloc,z.weights,z.degreeOK,z.windowsOK,z.bicliquesOK]);
assert.deepEqual(summary,[
 [4,1,1,4,4,0,0,0,0],[4,2,4,37,125,18,18,18,18],[4,3,25,17247,15012,0,0,0,0],[4,4,94,76383,980,0,0,0,0],
 [5,1,1,4,4,5,5,1,1],[5,2,4,37,125,82,82,18,18],[5,3,25,17156,12196,424,424,8,8],[5,4,94,76019,980,0,0,0,0]
]);
console.log(JSON.stringify({summary,profiles:reports.map(z=>z.profiles)}));
