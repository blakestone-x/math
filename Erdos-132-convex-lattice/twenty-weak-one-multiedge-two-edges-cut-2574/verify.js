// Fixed-mark H16 derivative of the published 1020 rank engine.
// Unchanged: highCells, hullPropEngine and ordered SSS. No other legacy test is invoked.
'use strict';const assert=(x)=>{if(!x)throw Error('source assertion')},seq=n=>Array.from({length:n},(_,i)=>i);
function highCells(R){let V=R-1;assert(V==2||V==3);let sum=(a,b)=>seq(V).map(j=>+(a>j)+ +(b>j)),forms=new Map();for(let i=0;i<R;i++)for(let j=0;j<=i;j++)for(let k=0;k<R;k++)for(let l=0;l<=k;l++){let v=sum(i,j).map((a,b)=>a-sum(k,l)[b]);if(!v.some(a=>a<0)||!v.some(a=>a>0))continue;if(v.find(a=>a)!=1)v=v.map(a=>-a);forms.set(v.join(','),v);}let F=[...forms.values()],basis=seq(V).map(i=>seq(V).map(j=>+(i==j))),dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],out=[];for(let z=0;z<1<<F.length;z++){let M=basis.concat(F.map((r,i)=>z>>i&1?r:r.map(a=>-a))),Rays=[];if(V==2){for(let [x,y] of M)Rays.push([y,-x],[-y,x]);}else for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let a=cross(M[i],M[j]);Rays.push(a,a.map(v=>-v));}Rays=Rays.filter(r=>r.some(a=>a)&&M.every(v=>dot(r,v)>=0));let r=seq(V).map(i=>Rays.reduce((s,a)=>s+a[i],0));if(M.every(v=>dot(v,r)>0))out.push(r);}return out;}
function hullPropEngine(h=14,R=3){let nn=h*(h-1)/2,id=Array.from({length:h},()=>Array(h).fill(-1)),jj=0;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)id[i][j]=id[j][i]=jj++;let Ge=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++){Ge.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][c],id[b][d],id[a][d],id[b][c]);}const Q=new Uint8Array(Ge),ofs=(a,b,c)=>a*100+b*10+c,cells=highCells(R).map(g=>{let l=[0];for(let k of g)l.push(l.at(-1)+k);let ld=new Uint8Array(1000).fill(10),us=new Uint8Array(1000);for(let a=1;a<=9;a++)for(let b=1;b<=9;b++)for(let c=1;c<=9;c++)for(let d=1;d<=9;d++){let m=Math.min(a,b),M=Math.max(a,b),p=Math.min(c,d),P=Math.max(c,d),ok=m>p||M>P,first=10-R;if(Math.min(m,p)>=first)ok=l[a-first]+l[b-first]>l[c-first]+l[d-first];if(ok){let x=ofs(b,c,d),y=ofs(a,b,d);if(ld[x]>a)ld[x]=a;if(us[y]<c)us[y]=c;}}return [ld,us];});
function raw(es,ub,cell,report=false,Li=null,Hi=null){let [ld,us]=cells[cell],L=Li?new Uint8Array(Li):new Uint8Array(nn).fill(1),H=Hi?new Uint8Array(Hi):new Uint8Array(nn).fill(ub);for(let [a,b,c] of es)L[id[a][b]]=H[id[a][b]]=c;let next=true,pass=0;while(next){next=false;pass++;for(let k=0;k<Q.length;k+=4){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],al=L[a],ah=H[a],bl=L[b],bh=H[b],cl=L[c],ch=H[c],dl=L[d],dh=H[d],i=ld[ofs(bh,cl,dl)],j=ld[ofs(ah,cl,dl)],u=us[ofs(ah,bh,dl)],v=us[ofs(ah,bh,cl)];if(i>ah||j>bh||u<cl||v<dl)return false;if(i>al){L[a]=i;next=true;}if(j>bl){L[b]=j;next=true;}if(u<ch){H[c]=u;next=true;}if(v<dh){H[d]=v;next=true;}}}return report?{L,H,pass}:true;}
return {id,nn,run(es,ub){for(let c=0;c<cells.length;c++)if(raw(es,ub,c))return true;return false;},raw,cells:cells.length};}

function rows(){
 const abase=[0,1,2,3,4,5,6,7,8];
 const jumps=[[2,6,3,7],[3,7,4,8],[4,8,5,0]];
 const ds=[[0,5],[1,5],[1,6],[2,6],[3,7],[4,8]];
 const ms=[[0,6],[2,5]];
 const makeedge=(a,b)=>a<b?[a,b]:[b,a];
 const result=[];
 for(const q of [[0,1],[1,2]]){
  const vacancy=[0,1,2].find(k=>!q.includes(k));
  for(let single=0;single<4;single++){
   const boards=new Map(),insert=Object.fromEntries(abase.map(a=>[a,[]]));let id=9;
   for(let j=0;j<2;j++){
    const slot=q[j], [u,v,w,r]=jumps[slot];
    const X=Array.from({length:single===2*j?1:2},()=>id++);
    const Y=Array.from({length:single===2*j+1?1:2},()=>id++);
    boards.set(slot,[X,Y]);
    insert[u]=X;insert[v]=Y;
   }
   if(id!==16)throw Error('hull roles');
   const order=abase.flatMap(a=>[a,...insert[a]]);
   const where=Object.fromEntries(order.map((x,i)=>[x,i]));
   let arms=[];
   for(const slot of q){
    const [u,v,w,r]=jumps[slot], [X,Y]=boards.get(slot);
    arms.push([X[0],v],[X.at(-1),r],[Y[0],u],[Y.at(-1),w]);
   }
   for(let cross=0;cross<2;cross++){
    const cuts=[];
    for(const slot of q){
     const [X,Y]=boards.get(slot);
     cuts.push([X[0],Y[0]],[X.at(-1),Y.at(-1)]);
     if(X.length===2 && Y.length===2)cuts.push(cross?[X[1],Y[0]]:[X[0],Y[1]]);
    }
    const [u,v,w,r]=jumps[vacancy];
    for(let leg=0;leg<2;leg++){
     const vacantMark=leg?[w,v]:[u,r];
     for(let omission=0;omission<8;omission++){
      const us=[...ms,...cuts,vacantMark,...arms.filter((a,k)=>omission!==k)];
      const translate=(pairs)=>pairs.map(([x,y])=>makeedge(where[x],where[y])).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
      const diam=translate(ds),unit=translate(us);
      if(new Set([...diam,...unit].map(x=>x.join(','))).size!==21||unit.length!==15)throw Error('hull edge status');
      result.push({q,single,cross,leg,omission,diam,unit});
     }
    }
   }
  }
 }
 return result;
}

const n=16,pr=hullPropEngine(16,4),ord=(a,b)=>(b-a+n)%n;
const pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b]));
const sssRule=(()=>{let edges=pairs.map(([a,b])=>[a,b,pr.id[a][b]]);let side=(a,b,x)=>ord(a,x)<ord(a,b)?1:-1;return function sss(L,H){let g=Array.from({length:10},()=>[]);for(let [a,b,i] of edges)if(L[i]==H[i])g[L[i]].push([a,b]);let change=0;for(let group of g){for(let e=0;e<group.length;e++){let [a,b]=group[e],source=[];for(let x=0;x<n;x++)if(x!=a&&x!=b){let i=pr.id[a][x],j=pr.id[b][x];if(L[i]==H[i]&&L[j]==H[j])source.push([x,L[i],L[j],side(a,b,x)]);}if(!source.length)continue;for(let f=e;f<group.length;f++)for(let v=0;v<2;v++){let c=group[f][v],d=group[f][1-v],maps=[[],[]];for(let y=0;y<n;y++)if(y!=c&&y!=d){let j=pr.id[c][y],k=pr.id[d][y];if(L[j]!=H[j]||L[k]!=H[k])continue;let sy=side(c,d,y);for(let [x,s,t,sx] of source)if(L[j]==s&&L[k]==t)maps[+(sx==sy)].push([x,y]);}for(let M of maps)for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let [x,y]=M[i],[u,w]=M[j];if(x==u||y==w)return -1;let l=pr.id[x][u],r=pr.id[y][w],lo=Math.max(L[l],L[r]),hi=Math.min(H[l],H[r]);if(lo>hi)return -1;if(L[l]!=lo||H[l]!=hi||L[r]!=lo||H[r]!=hi){L[l]=L[r]=lo;H[l]=H[r]=hi;change++;}}}}}return change;};})();
const masks=rows();
assert(masks.length===256 && pr.cells===10);
let raw=0,sss=0,checks=0;
for(const mask of masks) for(let c=0;c<pr.cells;c++){
 const L=new Uint8Array(pr.nn).fill(1),H=new Uint8Array(pr.nn).fill(7);
 for(const [a,b] of mask.diam)L[pr.id[a][b]]=H[pr.id[a][b]]=9;
 for(const [a,b] of mask.unit)L[pr.id[a][b]]=H[pr.id[a][b]]=8;
 checks++;
 const z=pr.raw([],0,c,true,L,H);
 if(!z){raw++;continue;}
 if(sssRule(z.L,z.H)<0){sss++;continue;}
 throw Error('unresolved hull test '+JSON.stringify({mask,c}));
}
assert(checks===2560 && raw===2240 && sss===320);
console.log('Fully marked H16 mask inputs (not realizations):',masks.length);
console.log('Exact rank chamber tests:',checks);
console.log('Diagonal-sum rejections:',raw,'SSS rejections:',sss,'unresolved:',checks-raw-sss);
console.log('No circle pruning, cap descent, branching, population cutoff or retries.');
