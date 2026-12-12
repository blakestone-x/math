'use strict';
function assert(x,m='assertion failed'){if(!x)throw new Error(m);}
function fm(x,y){let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&64)x^=67;}return r;}
function pow(x,n){let r=1;while(n){if(n&1)r=fm(r,x);n>>=1;x=fm(x,x);}return r;}
const F=Array.from({length:64},(_,i)=>i);
const m=F.map(x=>Uint8Array.from(F,y=>fm(x,y)));
const F4=F.filter(x=>pow(x,4)===x),F8=F.filter(x=>pow(x,8)===x);
const iv=F.map(x=>x?pow(x,62):0);
assert(F4.length===4&&F8.length===8);
for(const x of F.slice(1))assert(m[x][iv[x]]===1);
function tr(x){let s=0;for(let i=0;i<6;i++){s^=x;x=m[x][x]}assert(s<2);return s;}


let cliqueNodes=0;
function cap(L,ok){
 let best=0;
 function run(L,k){
   assert(++cliqueNodes<=50000000,'hard mixed-token clique-node ceiling');
   best=Math.max(k,best);
   for(let j=0;j<L.length;j++){
      if(k+L.length-j<=best||best>=7)return;
      const x=L[j];run(L.slice(j+1).filter(y=>ok[x^y]),k+1);
   }
 }
 run(L,0);return 1+best;
}

function* combinations(R,k,j=0,S=[]){if(!k){yield S;return;}for(let i=j;i<=R.length-k;i++)yield* combinations(R,k-1,i+1,[...S,R[i]]);}
function affineSize(R,k){
 const X=[0], seen=new Uint8Array(64);seen[0]=1;
 for(const r of R){
   const d=r^R[0];if(seen[d])continue;const n=X.length;
   for(const t of k.slice(1))for(let i=0;i<n;i++){const z=X[i]^m[t][d];assert(!seen[z]);seen[z]=1;X.push(z);}
 }
 return X.length;
}
let graphVisits=0, graphs=0, spanningGraphs=0;
const depth={};
function graph(P,R){
  graphs++;
  if(affineSize(R,F4)!==64||affineSize(R,F8)!==64||affineSize(R,[0,1])!==32)return;
  spanningGraphs++;
  const A=new Set(R),ok=P.map(o=>A.has(o.r));
  const start=F.filter(i=>ok[i]); 
  let best=[];
  function dfs(C,S){
    assert(++graphVisits<=3000000,'hard graph-node cap');
    if(S.length>best.length)best=S;
    if(best.length>=16)return;
    const X=[], colors=[];let c=0, L=C;
    while(L.length){
      const indep=[],rest=[];c++;
      for(const x of L)if(indep.some(y=>ok[x^y]))rest.push(x);
      else{indep.push(x);X.push(x);colors.push(c);}
      L=rest;
    }
    for(let j=X.length-1;j>=0;j--){
      if(S.length+colors[j]<=best.length||best.length>=16)return;
      const x=X[j];
      dfs(X.slice(0,j).filter(y=>ok[x^y]),[...S,x]);
    }
  }
  dfs(start,[]);
  depth[best.length+1]=(depth[best.length+1]||0)+1;
  assert(best.length<16,'unexpected 17-site product clique');
}

const expected={
  5:{eligible:868,nd:8474,passBound:2912,after:12,forms:3,fromNorm:0},
  6:{eligible:13888,nd:134806,passBound:62293,after:2506,forms:196,fromNorm:49},
};
for(const k of [5,6]){
 const xs=F.filter(x=>k===6||!tr(x)),basis=[];
 const v=[0];
 for(const x of xs)if(!v.includes(x)){basis.push(x);const n=v.length;for(let j=0;j<n;j++)v.push(v[j]^x);}
 assert(basis.length===k);
 const pair=F.map(y=>basis.reduce((v,x,i)=>v|(tr(m[x][y])<<i),0));
 const repr=Array(1<<k).fill(-1),numRep=new Uint8Array(1<<k);
 for(const y of F){if(repr[pair[y]]<0)repr[pair[y]]=y;numRep[pair[y]]++;}
 assert(numRep.every(z=>z===(1<<(6-k))));
 if(k===5)assert(pair[0]===0&&pair[1]===0);
 const ix=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)ix.push([i,j]);
 let eligible=0,nd=0,after=0,fromNorm=0,forms=0,passBound=0;
 assert(ix.length===(k===5?10:15));
 for(let mask=0;mask<1<<ix.length;mask++){
   const cols=Array(k).fill(0);
   for(let t=0;t<ix.length;t++)if(mask>>t&1){const [i,j]=ix[t];cols[i]|=1<<j;cols[j]|=1<<i;}
   const ys=[0];for(const col of cols){const n=ys.length;for(let i=0;i<n;i++)ys.push(ys[i]^repr[col]);}
   const ysize=new Set(ys.flatMap(y=>k===5?[y,y^1]:[y])).size;
   if(ysize<32)continue;
   assert(ysize===(1<<k),'projection ranks');
   eligible++;
   const P=[],Qh=F.map(()=>[]);
   for(let i=0;i<v.length;i++)for(let j=0;j<(1<<(6-k));j++){
      const x=v[i],y=ys[i]^j,r=m[x][y];
      assert(tr(r)===0);
      P.push({x,y,r});if(r)Qh[r].push(P.length-1);
   }
   const base=P.map(({x,y,r},i)=>{
      const A=[];
      if(r)for(let j=1;j<64;j++){
        if(j>=(i^j)||!P[j].r||!P[i^j].r||m[x][P[j].y]!==m[y][P[j].x])continue;
        A.push(j);
      }
      return A;
   });
   const norm=Qh.every((V,r)=>!V.length||F8.includes(r));
   let formPassed=false;
   for(let d=1;d<64;d++)if(Qh[d].length>=3){
       nd++;
       const C=Array(64).fill(0);C[d]=Qh[d].length*8;
       const cand=P.map((p,i)=>{
         if(!p.r||p.r===d)return null;
         const T=new Set(base[i]);
         for(const j of Qh[d]){
            if(P[i^j].r)T.add(Math.min(j,i^j));
         }
         C[p.r]+=Math.min(8,T.size+1);
         return [...T];
       });
       const strong=F.filter(r=>r!==d&&C[r]>=18).length;
       const weak=C.filter(n=>n>=4).length;
       if(!(strong>=6||C[d]>=36&&strong>=5&&weak>=7))continue;
       passBound++;
       let S=0; const good=[];
       for(let r=1;r<64;r++)if(r!==d&&C[r]>=18){
         let total=0;
         for(const i of Qh[r]){
           const A=cand[i],ok=new Uint8Array(64);
           for(const j of A){assert(j>0&&j<(j^i));ok[j]=ok[j^i]=1;}
           total+=cap(A,ok);
         }
         if(total>=18){S++;good.push(r);}
       }
       if(!(S>=6||C[d]>=36&&S>=5&&weak>=7))continue;
       after++;formPassed=true;
       if(norm){fromNorm++;continue;}
       // At least C_r=4 in the degree bound for a possible mono diameter.
       const palettes=new Map();
       if(S>=6)for(const R of combinations(good,6)){
           const p=[d,...R].sort((a,b)=>a-b);palettes.set(p.join(),p);
       }
       if(C[d]>=36&&S>=5)for(const R of combinations(good,5))
         for(let r=1;r<64;r++)if(r!==d&&!R.includes(r)&&C[r]>=4){
           const p=[d,r,...R].sort((a,b)=>a-b);palettes.set(p.join(),p);
         }
       for(const p of palettes.values())graph(P,p);
   }
   if(formPassed)forms++;
 }
 const stat={eligible,nd,passBound,after,forms,fromNorm};
 assert(JSON.stringify(stat)===JSON.stringify(expected[k]));
 console.log(JSON.stringify({projectionRank:k,...stat}));
}

assert(cliqueNodes===11503413);
assert(graphs===57093&&spanningGraphs===44982&&graphVisits===771470);
assert(JSON.stringify(depth)===JSON.stringify({4:3969,16:41013}));
console.log(JSON.stringify({cliqueNodes,graphs,spanningGraphs,graphVisits,depth}));
console.log('No proper-binary-span seven-hue all-root F64 counterexample');
