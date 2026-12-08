'use strict';
function assert(x,m='assertion failed'){if(!x)throw new Error(m);}
function fm(x,y){let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&64)x^=67;}return r;}
function pow(x,n){let r=1;while(n){if(n&1)r=fm(r,x);n>>=1;x=fm(x,x);}return r;}
const F=Array.from({length:64},(_,i)=>i);
const m=F.map(x=>Uint8Array.from(F,y=>fm(x,y)));
const F4=F.filter(x=>pow(x,4)===x),F8=F.filter(x=>pow(x,8)===x);
const iv=F.map(x=>x?pow(x,62):0), transforms=F.map(r=>Array.from({length:6},(_,j)=>F.map(x=>pow(m[x][iv[r]],1<<j))));
assert(F4.length===4&&F8.length===8);
for(const x of F.slice(1))assert(m[x][iv[x]]===1,'field inverse');
const pool=F.map(r=>F.map(s=>[]));
for(let x=2;x<64;x++)for(let y=2;y<64;y++)pool[m[x][y]][m[x^1][y^1]].push(x|(y<<6));
function* combos(a,k,lo=0,P=[]){if(!k){yield P;return;}for(let i=lo;i<=a.length-k;i++)yield* combos(a,k-1,i+1,[...P,a[i]]);}
function spanSize(R,k){
 let W=[0],mark=new Uint8Array(64);mark[0]=1;
 for(const r of R.slice(1)){
   const x=r^1;if(mark[x])continue;
   const len=W.length;
   for(const s of k.slice(1)){
     const u=m[s][x];
     for(let i=0;i<len;i++){const w=W[i]^u;assert(!mark[w]);mark[w]=1;W.push(w);}
   }
 }
 return W.length;
}
function clique(R,cap=15){
 const V=[], A=new Uint8Array(64);
 for(const r of R)A[r]=1;
 for(const r of R)for(const s of R)V.push(...pool[r][s]);
 const n=V.length,nb=V.map(()=>new Uint8Array(n));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
    const u=V[i]^V[j];nb[i][j]=nb[j][i]=A[m[u&63][u>>6]];
 }
 const C=V.map((x,i)=>i);
 const d=nb.map(row=>row.reduce((a,b)=>a+b,0));
 C.sort((i,j)=>d[j]-d[i]||i-j);
 let best=[],nodes=0;
 function search(C,W){
  nodes++;if(W.length>best.length)best=W;
  if(best.length>=cap)return;
  const v=[],cols=[];
  let L=C,q=0;
  while(L.length){
    q++;const rem=[],color=[];
    for(const x of L){
      if(color.some(y=>nb[x][y]))rem.push(x);
      else{color.push(x);v.push(x);cols.push(q);}
    }
    L=rem;
  }
  for(let j=v.length-1;j>=0;j--){
    if(cols[j]+W.length<=best.length||best.length>=cap)return;
    const x=v[j];search(v.slice(0,j).filter(y=>nb[x][y]),[...W,x]);
  }
 }
 search(C,[]);
 return {n,best:best.map(i=>[V[i]&63,V[i]>>6]),nodes};
}

const expected={
  4:{pal:1607,full:1202,maxPool:32,nodes:4103,
     H:{4:1139,5:50,7:6,8:5,16:2}},
  5:{pal:18689,full:17758,maxPool:48,nodes:83029,
     H:{4:14044,5:3008,6:31,7:134,8:443,16:98}},
  6:{pal:180069,full:178410,maxPool:66,nodes:1357417,
     H:{4:84513,5:70396,6:2153,7:1851,8:16823,11:5,16:2669}},
};

const bin=Array.from({length:65},(_,n)=>Array(8).fill(0));
bin[0][0]=1;
for(let n=1;n<=64;n++){bin[n][0]=1;for(let k=1;k<=7;k++)bin[n][k]=bin[n-1][k-1]+bin[n-1][k];}
const hash=A=>A.reduce((a,x,j)=>a+bin[x-2][j+1],0);
function scan(h){
 const mark=new Uint8Array(bin[62][h-1]),stat={pal:0,full:0,maxPool:0,nodes:0,reach:0},H={};
 let maxN=0,W=null,cover=0;
 for(const b of combos(F.slice(2),h-1)){
   const id=hash(b);if(mark[id])continue;
   const R=[1,...b];
   stat.pal++;
   for(const r of R)for(const g of transforms[r]){
      const V=R.map(x=>g[x]).filter(x=>x!==1).sort((a,b)=>a-b);
      const k=hash(V);
      if(!mark[k]){mark[k]=1;cover++;}
   }
   if(spanSize(R,F4)!==64||spanSize(R,F8)!==64)continue;
   stat.full++;
   const {n,best,nodes}=clique(R);stat.nodes+=nodes;stat.maxPool=Math.max(stat.maxPool,n);
   assert(stat.nodes<=20000000,'hard clique-node ceiling reached');
   H[best.length+2]=(H[best.length+2]||0)+1;
   if(best.length+2>maxN){maxN=best.length+2;W={R,best};}
   if(best.length===15)stat.reach++;

 }
 assert(cover===mark.length);
 const e=expected[h];
 for(const k of ['pal','full','maxPool','nodes'])assert(e[k]===stat[k],'count '+h+' '+k);
 assert(JSON.stringify(H)===JSON.stringify(e.H),'clique histogram '+h);
 assert(maxN===16&&stat.reach===0);
 console.log(JSON.stringify({h,stat,H,maxN,W,cover}));
}
scan(4);scan(5);scan(6);
console.log('At least seven active product residues in a 17-site all-root F64 support');
