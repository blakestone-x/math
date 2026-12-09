// Node.js >=16. Exact one-point extension and packing for eight vertices
// from an h=12..17 regular polygon when all polygon chords already occur.

function prime(p){for(let d=2;d*d<=p;d++)if(p%d===0)return false;return true;}
function ck(t,s){if(!t)throw Error(s);}
function pop(m){let r=0;for(;m;m&=m-1)r++;return r;}
function ctx(h){
 let p=h*19+1;while(!prime(p))p+=h;
 const m=x=>(x%p+p)%p;
 function pow(a,k){let b=1;for(;k;k>>=1,a=m(a*a))if(k&1)b=m(a*b);return b;}
 let g=2;while(pow(g,h)!==1||Array.from({length:h-1},(_,i)=>i+1).some(i=>pow(g,i)===1))g++;
 const V=Array.from({length:h},(_,i)=>[pow(g,i),pow(g,(h-i)%h)]);
 const d=(a,b)=>m(m(a[0]-b[0])*m(a[1]-b[1]));
 const dOld=Array.from({length:h>>1},(_,j)=>d(V[0],V[j+1]));
 ck(new Set([0,...dOld]).size===1+dOld.length,"old collision");
 return {h,p,m,g,V,d,dOld,inv:a=>pow(m(a),p-2)};
}
function filterMod(h){
 const {p,m,g,V,d,dOld,inv}=ctx(h);
 const oldS=new Set(dOld);
 const q=8-dOld.length, rows=[];
 let raw=0,abs=0,keys=new Set;
 for(let i=0;i<h-2;i++)for(let j=i+1;j<h-1;j++)for(let k=j+1;k<h;k++){
  const a=m(V[j][1]-V[i][1]),b=m(V[j][0]-V[i][0]),c=m(V[k][1]-V[i][1]),e=m(V[k][0]-V[i][0]);
  const det=m(a*e-b*c); ck(det,"zero modular determinant");const id=inv(det);
  for(let u=0;u<dOld.length;u++)for(let v=0;v<dOld.length;v++)for(let w=0;w<dOld.length;w++){
   raw++;
   const f=m(dOld[u]-dOld[v]),l=m(dOld[u]-dOld[w]), x=m(m(f*e-b*l)*id),y=m(m(a*l-c*f)*id);
   if(d([x,y],V[i])!==dOld[u])continue;abs++;
   let old=0,nov=new Map;
   for(let t=0;t<h;t++){
    const z=d([x,y],V[t]);
    if(oldS.has(z))old++;else nov.set(z,(nov.get(z)??0)+1);
   }
   if(old+[...nov.values()].sort((x,y)=>y-x).slice(0,q).reduce((x,y)=>x+y,0)<8)continue;
   rows.push([i,j,k,u,v,w]);keys.add([x,y].join());
  }
 }
 return {h,p,g,raw,abs,mod:rows.length,keys:keys.size,rows};
}

const Z=0n,O=1n;
const reduce=(a)=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const psub=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)-(b[i]??Z)));
const padd=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)+(b[i]??Z)));
const pmul=(a,b)=>{let c=Array(a.length+b.length-1).fill(Z); for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return reduce(c);};
const pq=(a,b,quot=false)=>{let c=[...a],q=Array(Math.max(1,c.length-b.length+1)).fill(Z);while(c.length>=b.length&&c.some(Boolean)){let i=c.length-b.length,s=c.at(-1);q[i]=s;for(let j=0;j<b.length;j++)c[i+j]-=s*b[j];reduce(c);} if(quot&&c.some(Boolean)) throw Error("remainder"); return quot?reduce(q):c;};
const cyclo=(n)=>{let a=Array(n+1).fill(Z);a[n]=O;a[0]=-O;for(let d=1;d<n;d++)if(n%d==0)a=pq(a,cyclo(d),true);return a;};
const is0=(a)=>a.length==1&&!a[0], eq=(a,b)=>is0(psub(a,b));

function assert(t,s){if(!t)throw Error(s);}
function popcount(m){let c=0;for(;m;m&=m-1)c++;return c;}


function exactCover({h,rows}){
 const C=cyclo(h),rem=p=>pq(p,C),mul=(x,y)=>rem(pmul(x,y)), xp=i=>{i=(i%h+h)%h;let v=Array(i+1).fill(Z);v[i]=O;return rem(v);};
 const V=Array.from({length:h},(_,i)=>[xp(i),xp(-i)]);
 const W=Array.from({length:h>>1},(_,i)=>psub([2n],padd(xp(i+1),xp(-i-1))));
 const q=8-W.length, good=[];
 let exact=0,on=0,center=0,maskCover=0,maxOff=0;
 for(const [i,j,k,u,v,w] of rows){
  const a=psub(V[j][1],V[i][1]),b=psub(V[j][0],V[i][0]),c=psub(V[k][1],V[i][1]),e=psub(V[k][0],V[i][0]);
  const D=psub(mul(a,e),mul(b,c)),D2=mul(D,D);assert(!is0(D),"singular exact");
  const f=psub(W[u],W[v]),l=psub(W[u],W[w]),X=psub(mul(f,e),mul(b,l)),Y=psub(mul(a,l),mul(c,f));
  const d=t=>mul(psub(X,mul(D,V[t][0])),psub(Y,mul(D,V[t][1])));
  if(!eq(d(i),mul(W[u],D2)))continue;
  exact++;
  if(eq(mul(X,Y),D2)){on++;continue;}
  if(is0(X)&&is0(Y)){center++;continue;}
  const seen=good.find(r=>eq(mul(X,r.D),mul(r.X,D))&&eq(mul(Y,r.D),mul(r.Y,D)));
  if(seen)continue;
  const Dscaled=W.map(w=>mul(w,D2)), masks=[];
  let old=0;
  for(let t=0;t<h;t++){
   const v=d(t);
   if(Dscaled.some(w=>eq(w,v)))old|=1<<t;
   else{
    const i=masks.findIndex(([w])=>eq(w,v));
    if(i<0)masks.push([v,1<<t]);else masks[i][1]|=1<<t;
   }
  }
  if(popcount(old)+masks.map(p=>popcount(p[1])).sort((a,b)=>b-a).slice(0,q).reduce((a,b)=>a+b,0)<8)continue;
  good.push({D,X,Y,masks});
 }

 const values=W.map(w=>[w,[1n]]);
 function getId(a,b){
  let ix=values.findIndex(([c,d])=>eq(mul(a,d),mul(b,c)));
  if(ix<0){ix=values.length;values.push([a,b]);}
  return ix;
 }
 const gPoints=[...good,{D:[1n],X:[0n],Y:[0n],masks:[[ [1n],(1<<h)-1 ]]}];
 for(const p of gPoints){
  const D2=mul(p.D,p.D);
  p.masks=p.masks.map(([w,m])=>[getId(w,D2),m]).filter(([j])=>j>=W.length);
 }
 const pair=gPoints.map(p=>gPoints.map(r=>{
  const X=psub(mul(p.X,r.D),mul(r.X,p.D)),Y=psub(mul(p.Y,r.D),mul(r.Y,p.D));
  const D=mul(p.D,r.D);return getId(mul(X,Y),mul(D,D));
 }));
 let maxPack=0;
 for(let m=0;m<1<<h;m++)if((m&1)===0&&popcount(m)===8){
  maskCover++;
  const ok=gPoints.map((p,i)=>[p.masks.filter(([,mask])=>(mask&m)!==0).map(([j])=>j),i]).filter(([s])=>s.length<=q);
  maxOff=Math.max(maxOff,ok.filter(([,i])=>i<good.length).length);
  let pack=0;
  function dfs(i,S,U){
   pack=Math.max(pack,U.length);
   if(U.length+ok.length-i<=pack)return;
   for(let j=i;j<ok.length;j++){
    const [newS,v]=ok[j],S0=new Set([...S,...newS]);
    for(const u of U){const z=pair[u][v];if(z>=W.length)S0.add(z);}
    if(S0.size<=q)dfs(j+1,S0,[...U,v]);
   }
  }
  dfs(0,new Set(),[]);
  maxPack=Math.max(maxPack,pack);
 }
 return {h,nMod:rows.length,exact,on,center,offCandidates:good.length,maskCover,maxOff,maxPack,knownSquaredLengths:values.length};
}
const expected=[[229,18,47520,3100,2968,61,2968,1980,220,48,165,13,4,33],[313,27,61776,2886,2860,13,2860,2860,0,0,495,0,1,8],[281,32,124852,4662,4004,14,4004,4004,0,0,1287,0,1,9],[331,4,156065,5940,5460,15,5460,5460,0,0,3003,0,1,9],[337,30,286720,8016,7280,16,7280,7280,0,0,6435,0,0,10],[409,5,348160,10251,9520,17,9520,9520,0,0,12870,0,0,10]];
for(let h=12;h<=17;h++){
 const {rows,...M}=filterMod(h),R=exactCover({h,rows});
 const a=[M.p,M.g,M.raw,M.abs,M.mod,M.keys,R.exact,R.on,R.center,R.offCandidates,R.maskCover,R.maxOff,R.maxPack,R.knownSquaredLengths];
 assert(a.join()===expected[h-12].join(),"coverage or geometry changed");
 console.log(JSON.stringify({...M,...R}));
}
