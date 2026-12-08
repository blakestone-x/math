'use strict';
const assert=require('node:assert/strict'),E=Array.from({length:64},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&64)a^=67;b>>=1;}return z;}
const M=E.map(a=>E.map(b=>mul(a,b)));
for(const a of E)for(const b of E)for(const c of E){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of E.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
function pow(a,n){let z=1;while(n){if(n&1)z=M[z][a];a=M[a][a];n>>=1;}return z;}
const N=E.map(x=>pow(x,9)),F=E.filter(x=>x&&pow(x,8)===x);
assert.equal(F.length,7);for(const r of F)assert.equal(N.filter(x=>x===r).length,9);
function subset(L,k,i=0,C=[]){if(!k)return [C];const A=[];for(let j=i;j<=L.length-k;j++)A.push(...subset(L,k-1,j+1,[...C,L[j]]));return A;}
function smallPalettes(){
 function span(L){let S=new Set([0]);for(const x of L)if(!S.has(x))S=new Set([...S,...[...S].map(y=>x^y)]);return [...S].sort((a,b)=>a-b);}
 const stats=[],large=new Map();
 for(let h=1;h<=4;h++){
  const S={h,palettes:0,maxC:0,nodes:0,supports:0};
  for(const R of subset(F.filter(x=>x!==1),h-1).map(R=>[1,...R])){
   let T=R.slice(),ok=true;for(let i=0;i<2;i++){T=T.map(x=>M[x][x]).sort((a,b)=>a-b);if(T.join(',')<R.join(','))ok=false;}if(!ok)continue;
   S.palettes++;const C=E.slice(2).filter(x=>R.includes(N[x])&&R.includes(N[x^1]));S.maxC=Math.max(S.maxC,C.length);
   function go(P,C){
    S.nodes++;
    if(P.length===9){
     S.supports++;const W=span(P),key=JSON.stringify({R,W});
     if(!large.has(key))large.set(key,{R,W,count:0,extensions:0});
     const item=large.get(key),extra=E.filter(x=>!P.includes(x)&&P.every(y=>R.includes(N[x^y])));
     item.count++;item.extensions=Math.max(item.extensions,extra.length);
     if(W.length===64)assert(extra.length<=1);else{assert.equal(W.length,16);assert(extra.every(x=>W.includes(x)));}
     return;
    }
    if(C.length+P.length<9)return;
    for(let i=0;i<=C.length-(9-P.length);i++){const v=C[i];go([...P,v],C.slice(i+1).filter(w=>R.includes(N[v^w])));}
   }
   go([0,1],C);
  }
  stats.push(S);
 }
 assert.deepEqual(stats,[
  {h:1,palettes:1,maxC:2,nodes:1,supports:0},{h:2,palettes:2,maxC:6,nodes:2,supports:0},
  {h:3,palettes:5,maxC:14,nodes:29,supports:0},{h:4,palettes:8,maxC:26,nodes:19777,supports:10344}
 ]);
 let planes=0,wide=0,details=[];
 for(const {R,W,count,extensions} of large.values()){
  if(W.length===64){wide+=count;details.push({R,span:64,count,extensions});continue;}
  planes+=count;
  const fib=R.map(r=>W.filter(w=>w&&N[w]===r)).sort((a,b)=>a.length-b.length);
  assert.deepEqual(fib.map(s=>s.length),[3,3,3,6]);
  assert.equal(W.length,1+fib.flat().length);
  for(const [x,y,z] of fib.slice(0,3))assert.equal(x^y^z,0);
  const L=fib[3],sets=new Set();for(const x of L)for(const y of L)if(L.includes(x^y))sets.add([x,y,x^y].sort((a,b)=>a-b).join(','));
  assert.equal(sets.size,2);assert.equal(new Set([...sets].flatMap(s=>s.split(','))).size,6);
  details.push({R,span:16,count,extensions,fib});
 }
 assert.equal(planes,10296);assert.equal(wide,48);assert.equal(details.length,5);
 return {stats,planes,wide,details};
}

function fivePalettes(){
const s={palettes:0,pairs:0,core:0,maxCand:0,nodes:0,boards:0,windows:0},out=[];
const bit=(i,j)=>1<<(3*i+j);

for(const u of F.filter(u=>u!==1))for(const H of subset(F.filter(x=>x!==1&&x!==u),3)){
 const P=[1,u,...H],R=new Set(P);let T=P.slice(),key=P.join(',');
 let ok=true;for(let j=0;j<2;j++){T=T.map(x=>M[x][x]);T=[1,T[1],...T.slice(2).sort((a,b)=>a-b)];if(T.join(',')<key)ok=false;}if(!ok)continue;s.palettes++;
 const ind=x=>P.indexOf(x),A=E.slice(2).filter(x=>R.has(N[x])&&R.has(N[x^1]));
 for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++){
  const D=[0,1,A[i],A[j]];s.pairs++;
  const Pdeg=Array(4).fill(0),B=Array(5).fill(0),W=Array.from({length:4},()=>Array(2).fill(0));let monoColor=-1,legal=true;
  for(let a=0;a<4;a++)for(let b=0;b<a;b++){
   const r=ind(N[D[a]^D[b]]);if(r<0){legal=false;break;}B[r]+=4;
   if(r<2){W[a][r]+=2;W[b][r]+=2;}
   else {
    if(Pdeg[a]||Pdeg[b]||monoColor>=0&&monoColor!==r){legal=false;break;}
    Pdeg[a]=bit(a,r-2);Pdeg[b]=bit(b,r-2);monoColor=r;
   }
  }
  if(!legal)continue;s.core++;
  let used=Pdeg.reduce((s,x)=>s|x,0),A0=[];
  for(const x of E){if(D.includes(x))continue;
   let mask=0,rs=D.map(a=>ind(N[x^a]));
   if(rs.includes(-1))continue;
   for(let a=0;a<4;a++)if(rs[a]>=2)mask|=bit(a,rs[a]-2);
   if(used&mask)continue;A0.push({x,mask,rs});
  }
  s.maxCand=Math.max(s.maxCand,A0.length);
  let sel=[];
  function visit(C,need,c,mask){
   s.nodes++;
   if(!need){
    s.boards++;
    if(B.some((v,r)=>v<(r<2?36:18)||v>(r<2?42:24)))return;
    s.windows++;if(out.length<20)out.push({P,D,sel:sel.map(z=>z.x),B:B.slice(),mixedSS:c});return;
   }
   if(C.length<need)return;
   for(let i=0;i<=C.length-need;i++){
    const x=C[i];if(x.mask&mask)continue;
    if(x.rs.some((r,j)=>r<2&&W[j][r]>=8))continue;
    const delta=Array(5).fill(0);for(const r of x.rs)delta[r]+=2;
    let bad=false,ll=0;for(const y of sel){const r=ind(N[x.x^y.x]);if(r<0){bad=true;break;}delta[r]++;if(r<2)ll++;}
    if(bad||c+ll>6||B.some((v,r)=>v+delta[r]>(r<2?42:24)))continue;
    const next=C.slice(i+1).filter(y=>!(x.mask&y.mask)&&R.has(N[x.x^y.x]));
    sel.push(x);for(let a=0;a<4;a++)if(x.rs[a]<2)W[a][x.rs[a]]++;for(let r=0;r<5;r++)B[r]+=delta[r];
    visit(next,need-1,c+ll,mask|x.mask);
    for(let r=0;r<5;r++)B[r]-=delta[r];for(let a=0;a<4;a++)if(x.rs[a]<2)W[a][x.rs[a]]--;sel.pop();
   }
  }
  visit(A0,9,0,used);
 }
}
assert.deepEqual(s,{palettes:20,pairs:9220,core:722,maxCand:24,nodes:2964,boards:0,windows:0});return s;

}
console.log(JSON.stringify({small:smallPalettes(),five:fivePalettes()}));
