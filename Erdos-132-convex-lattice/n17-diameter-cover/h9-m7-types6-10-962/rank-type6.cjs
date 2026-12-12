'use strict';const assert=require('node:assert/strict');const n=9,m=Number(process.argv.at(-1)),N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=n-9), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
function highCells(R){let V=R-1;assert(V==2||V==3);let sum=(a,b)=>seq(V).map(j=>+(a>j)+ +(b>j)),forms=new Map();for(let i=0;i<R;i++)for(let j=0;j<=i;j++)for(let k=0;k<R;k++)for(let l=0;l<=k;l++){let v=sum(i,j).map((a,b)=>a-sum(k,l)[b]);if(!v.some(a=>a<0)||!v.some(a=>a>0))continue;if(v.find(a=>a)!=1)v=v.map(a=>-a);forms.set(v.join(','),v);}let F=[...forms.values()],basis=seq(V).map(i=>seq(V).map(j=>+(i==j))),dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],out=[];for(let z=0;z<1<<F.length;z++){let M=basis.concat(F.map((r,i)=>z>>i&1?r:r.map(a=>-a))),Rays=[];if(V==2){for(let [x,y] of M)Rays.push([y,-x],[-y,x]);}else for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let a=cross(M[i],M[j]);Rays.push(a,a.map(v=>-v));}Rays=Rays.filter(r=>r.some(a=>a)&&M.every(v=>dot(r,v)>=0));let r=seq(V).map(i=>Rays.reduce((s,a)=>s+a[i],0));if(M.every(v=>dot(v,r)>0))out.push(r);}return out;}
function hullPropEngine(h=14,R=3){let nn=h*(h-1)/2,id=Array.from({length:h},()=>Array(h).fill(-1)),jj=0;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)id[i][j]=id[j][i]=jj++;let Ge=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++){Ge.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][c],id[b][d],id[a][d],id[b][c]);}const Q=new Uint8Array(Ge),ofs=(a,b,c)=>a*81+b*9+c,cells=highCells(R).map(g=>{let l=[0];for(let k of g)l.push(l.at(-1)+k);let ld=new Uint8Array(729).fill(9),us=new Uint8Array(729);for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let c=1;c<=8;c++)for(let d=1;d<=8;d++){let m=Math.min(a,b),M=Math.max(a,b),p=Math.min(c,d),P=Math.max(c,d),ok=m>p||M>P,first=9-R;if(Math.min(m,p)>=first)ok=l[a-first]+l[b-first]>l[c-first]+l[d-first];if(ok){let x=ofs(b,c,d),y=ofs(a,b,d);if(ld[x]>a)ld[x]=a;if(us[y]<c)us[y]=c;}}return [ld,us];});
function raw(es,ub,cell,report=false,Li=null,Hi=null){let [ld,us]=cells[cell],L=Li?new Uint8Array(Li):new Uint8Array(nn).fill(1),H=Hi?new Uint8Array(Hi):new Uint8Array(nn).fill(ub);for(let [a,b,c] of es)L[id[a][b]]=H[id[a][b]]=c;let next=true,pass=0;while(next){next=false;pass++;for(let k=0;k<Q.length;k+=4){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],al=L[a],ah=H[a],bl=L[b],bh=H[b],cl=L[c],ch=H[c],dl=L[d],dh=H[d],i=ld[ofs(bh,cl,dl)],j=ld[ofs(ah,cl,dl)],u=us[ofs(ah,bh,dl)],v=us[ofs(ah,bh,cl)];if(i>ah||j>bh||u<cl||v<dl)return false;if(i>al){L[a]=i;next=true;}if(j>bl){L[b]=j;next=true;}if(u<ch){H[c]=u;next=true;}if(v<dh){H[d]=v;next=true;}}}return report?{L,H,pass}:true;}
return {id,nn,run(es,ub){for(let c=0;c<cells.length;c++)if(raw(es,ub,c))return true;return false;},raw,cells:cells.length};}function trapEngine(h=14){let id=Array.from({length:h},()=>Array(h)),n0=0;for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)id[a][b]=id[b][a]=n0++;let Q=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++)Q.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]);Q=new Uint8Array(Q);
let iv=(l,h)=>9*l+h,M=Array.from({length:81*81},()=>new Uint32Array(8));for(let s=1;s<256;s++){let v=seq(8).map(x=>x+1).filter(x=>s>>(x-1)&1),word=s>>5,bb=1<<(s&31);for(let i=0;i<v.length;i++){let x=v[i],y=v[v.length-1-i];for(let a=1;a<=x;a++)for(let b=x;b<=8;b++)for(let c=1;c<=y;c++)for(let d=y;d<=8;d++)M[81*iv(a,b)+iv(c,d)][word]|=bb;}}
function prune(L,H,tight=false){let gp=new Map(),add=(leg,diag,a,b)=>{let k=leg+9*diag;if(!gp.has(k))gp.set(k,[]);gp.get(k).push([a,b]);};for(let i=0;i<Q.length;i+=6){let j=Q[i],k=Q[i+1],r=L[j];if(r!=H[j]||r!=L[k]||r!=H[k])continue;let a=Q[i+2],b=Q[i+3],c=Q[i+4],d=Q[i+5];if(L[a]==H[a]&&L[b]==H[b]&&L[a]==L[b]){if(L[a]>=r)return -1;add(L[a],r,c,d);}if(L[c]==H[c]&&L[d]==H[d]&&L[c]==L[d]){if(L[c]>=r)return -1;add(L[c],r,a,b);}}let change=0;
for(let [g,ds] of gp){if(ds.length<2)continue;let av=new Uint32Array(8).fill(0xffffffff);av[0]&=~1;for(let [a,b] of ds){let v=M[81*iv(L[a],H[a])+iv(L[b],H[b])],good=0;for(let i=0;i<8;i++){av[i]&=v[i];good|=av[i];}if(!good)return -1;}if(!tight)continue;for(let [c,d] of ds)for(let [a,b] of [[c,d],[d,c]]){let lo=9,hi=0;for(let j=L[a];j<=H[a];j++){let v=M[81*iv(j,j)+iv(L[b],H[b])],ok=false;for(let i=0;i<8;i++)if(av[i]&v[i]){ok=true;break;}if(ok){lo=Math.min(lo,j);hi=j;}}if(!hi)return -1;if(lo>L[a]||hi<H[a]){L[a]=lo;H[a]=hi;change++;}}}return change;}return prune;}
const trap=trapEngine(n);
const ch=hullPropEngine(n,3);
function productOrder(n=14){let h=n,id=Array.from({length:h},()=>Array(h)),j=0;for(let x=0;x<h;x++)for(let y=x+1;y<h;y++)id[x][y]=id[y][x]=j++;let Q=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++)Q.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]);let tab=[0,1].map(strict=>{let d=new Uint8Array(729).fill(9),u=new Uint8Array(729);for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let c=1;c<=8;c++)for(let e=1;e<=8;e++){let aa=Math.min(a,b),ab=Math.max(a,b),ba=Math.min(c,e),bb=Math.max(c,e);if(aa>ba||ab>bb||(!strict&&aa==ba&&ab==bb)){let i=81*b+9*c+e,j=81*a+9*b+e;d[i]=Math.min(d[i],a);u[j]=Math.max(u[j],c);}}return [d,u];});
return (L,H)=>{let gp=new Map(),qg=Array.from({length:9},()=>[]),ch=0;function put(r,a,u,v){let k=r*9+a;if(!gp.has(k))gp.set(k,[]);gp.get(k).push([u,v]);}
let used=0;
for(let k=0;k<Q.length;k+=6){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],e=Q[k+4],f=Q[k+5],r=L[a];if(r!=H[a]||r!=L[b]||r!=H[b])continue;if(L[c]==H[c]&&L[c]==L[d]&&L[d]==H[d]){used|=1<<r;put(r,L[c],e,f);}if(L[e]==H[e]&&L[e]==L[f]&&L[f]==H[f]){used|=1<<r;put(r,L[e],c,d);}}
if(!used)return 0;
for(let k=0;k<Q.length;k+=6){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],e=Q[k+4],f=Q[k+5],r=L[a];if((used>>r&1)&&r==H[a]&&r==L[b]&&r==H[b])qg[r].push([c,d,e,f]);r=L[c];if((used>>r&1)&&r==H[c]&&r==L[d]&&r==H[d])qg[r].push([a,b,e,f]);r=L[e];if((used>>r&1)&&r==H[e]&&r==L[f]&&r==H[f])qg[r].push([a,b,c,d]);}
function enforce(a,b,c,d,st){let [ld,us]=tab[+st],sl=ld[81*H[b]+9*L[c]+L[d]],tl=ld[81*H[a]+9*L[c]+L[d]],su=us[81*H[a]+9*H[b]+L[d]],tu=us[81*H[a]+9*H[b]+L[c]];if(sl>H[a]||tl>H[b]||su<L[c]||tu<L[d])return false;if(sl>L[a]){ch++;L[a]=sl;}if(tl>L[b]){ch++;L[b]=tl;}if(su<H[c]){ch++;H[c]=su;}if(tu<H[d]){ch++;H[d]=tu;}return true;}
for(let [g,A] of gp){let r=Math.floor(g/9),l=g%9;for(let [p,q] of A){if(L[p]>=r&&L[q]>=r)return -1;if(L[p]>=r&&H[q]>=r){H[q]=r-1;ch++;}if(L[q]>=r&&H[p]>=r){H[p]=r-1;ch++;}
for(let [g1,B] of gp){let r1=Math.floor(g1/9),l1=g1%9;if(g1==g||r<r1||l>l1)continue;for(let [s,t] of B)if(!enforce(p,q,s,t,1))return -1;}
for(let [x,y,z,w] of qg[r]){if(H[x]<=l&&H[y]<=l&&!enforce(z,w,p,q,H[x]<l||H[y]<l))return -1;if(H[z]<=l&&H[w]<=l&&!enforce(x,y,p,q,H[z]<l||H[w]<l))return -1;}}}return ch;};}
const pr=ch,ordProd=productOrder(n);
function extend(L,H,c){while(true){let v=pr.raw([],0,c,true,L,H);if(!v)return null;L=v.L;H=v.H;let x=trap(L,H,true);if(x<0)return null;let y=ordProd(L,H);if(y<0)return null;let s=sssRule(L,H);if(s<0)return null;if(!x&&!y&&!s)return v;}}
function ptOK(es,ub,c){let v=pr.raw(es,ub,c,true);return !!v&&!!extend(v.L,v.H,c);}
const quads=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++)quads.push([1<<a|1<<b|1<<c|1<<d,pr.id[a][c],pr.id[b][d],pr.id[a][b],pr.id[c][d],pr.id[a][d],pr.id[b][c]]);
function circleOK(L,H){let groups=[];for(let [mask,a,b,c,d,e,f] of quads){if(L[a]!=H[a]||L[b]!=H[b]||L[a]!=L[b]||(!(L[c]==H[c]&&L[d]==H[d]&&L[c]==L[d])&&!(L[e]==H[e]&&L[f]==H[f]&&L[e]==L[f])))continue;
 let w=mask;for(let j=0;j<groups.length;j++)if(pc(w&groups[j])>=3){w|=groups[j];groups.splice(j,1);j=-1;}if(pc(w)>=9)return false;groups.push(w);}return true;}
const sssRule=(()=>{let edges=pairs.map(([a,b])=>[a,b,pr.id[a][b]]);let side=(a,b,x)=>ord(a,x)<ord(a,b)?1:-1;return function sss(L,H){let g=Array.from({length:9},()=>[]);for(let [a,b,i] of edges)if(L[i]==H[i])g[L[i]].push([a,b]);let change=0;for(let group of g){for(let e=0;e<group.length;e++){let [a,b]=group[e],source=[];for(let x=0;x<n;x++)if(x!=a&&x!=b){let i=pr.id[a][x],j=pr.id[b][x];if(L[i]==H[i]&&L[j]==H[j])source.push([x,L[i],L[j],side(a,b,x)]);}if(!source.length)continue;for(let f=e;f<group.length;f++)for(let v=0;v<2;v++){let c=group[f][v],d=group[f][1-v],maps=[[],[]];for(let y=0;y<n;y++)if(y!=c&&y!=d){let j=pr.id[c][y],k=pr.id[d][y];if(L[j]!=H[j]||L[k]!=H[k])continue;let sy=side(c,d,y);for(let [x,s,t,sx] of source)if(L[j]==s&&L[k]==t)maps[+(sx==sy)].push([x,y]);}for(let M of maps)for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let [x,y]=M[i],[u,w]=M[j];if(x==u||y==w)return -1;let l=pr.id[x][u],r=pr.id[y][w],lo=Math.max(L[l],L[r]),hi=Math.min(H[l],H[r]);if(lo>hi)return -1;if(L[l]!=lo||H[l]!=hi||L[r]!=lo||H[r]!=hi){L[l]=L[r]=lo;H[l]=H[r]=hi;change++;}}}}}return change;};})();
const fs=require('node:fs');
const TYPE=+process.argv[2], budget=+process.argv[3]||180000;
const filter=process.argv[4]===undefined?null:+process.argv[4];
const r=JSON.parse(fs.readFileSync('spans.out','utf8').trim().split('\n')[TYPE]);
const U=r.U.split(',').map(v=>v.split('').map(Number));
const pool=r.admittedHullD.map(v=>v.split('').map(Number));
const eid=(([a,b])=>a*17+b), set=new Set(U.map(eid));
let kept=[],counts=[0,0,0,0], records=[];
for(let dm=0;dm<1<<pool.length;dm++){
 const w=pc(dm);
 if(w<4||w>8||filter!==null&&filter!==dm)continue;
 const ds=pool.filter((_,j)=>dm>>j&1);
 if(ds.some((a,j)=>ds.slice(j+1).some(b=>dis(a,b)&&!cross(a,b)&&!diag(a,b).some(g=>set.has(eid(g))))))continue;
 const L=new Uint8Array(pr.nn).fill(1),H=new Uint8Array(pr.nn).fill(6);
 for(const [a,b] of U)L[pr.id[a][b]]=H[pr.id[a][b]]=8;
 for(const [a,b] of ds)L[pr.id[a][b]]=H[pr.id[a][b]]=7;
 for(let phase=0;phase<pr.cells;phase++){
 let visits=0,leaves=0;
 function go(l,h){
  if(++visits>budget)return false;
  let z=extend(l,h,phase);if(!z||!circleOK(z.L,z.H))return true;
  l=z.L;h=z.H;
  let i=-1;
  for(let k=0;k<l.length;k++)if(l[k]<h[k]&&(i<0||h[k]-l[k]<h[i]-l[i]||(h[k]-l[k]==h[i]-l[i]&&l[k]>l[i])))i=k;
  if(i<0){leaves++;console.log("ASSIGN",TYPE,dm,phase,Array.from(l).join(""));return true;}
  for(let q=l[i];q<=h[i];q++){let a=l.slice(),b=h.slice();a[i]=b[i]=q;if(!go(a,b))return false;}
  return true;
 }
 let complete=go(L,H);
 counts[0]++;
 counts[complete?1:leaves?2:3]++;
 if(!complete||leaves)kept.push(dm);
 records.push([dm,phase,visits,leaves,complete]);
 }
}
console.log(JSON.stringify({type:TYPE,U,pool,budget,counts,kept,records}));
