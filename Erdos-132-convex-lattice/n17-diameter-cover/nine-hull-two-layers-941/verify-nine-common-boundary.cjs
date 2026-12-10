function recordLeaf(r,D,T,P,chosen,sel){const N=17,R=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>i===j?0:5)),put=(u,v,k)=>R[u][v]=R[v][u]=k;for(let [k,es] of [[8,r.U],[7,D],[6,T]])for(let [u,v] of es)put(u,v,k);for(let i=0;i<8;i++)for(let h=0;h<9;h++)if(P[i]>>h&1)put(9+i,h,7);else if(chosen[i].t>>h&1)put(9+i,h,6);for(let [i,j] of sel)put(9+i,9+j,6);const rr=require('./affine-terminal.cjs').test(R);terminalRows[here]=(terminalRows[here]||0)+1;if(rr.closed)return false;return true;}
'use strict';const assert=require('node:assert/strict');const n=9,N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=1), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
const ids=new Map(edges.map((e,i)=>[key(...e),i])),bit=i=>1n<<BigInt(i),bits=edges.map((_,i)=>bit(i)),mc=(e,f)=>!dis(e,f)||cross(e,f),di=seq(2*n).map(a=>edges.map(([x,y])=>ids.get(key(mod(a+(a<n?x:-x)),mod(a+(a<n?y:-y))))));
function nbs(r){return seq(n).map(a=>r.U.reduce((z,e)=>e.includes(a)?z|(1<<(e[0]+e[1]-a)):z,0));}
function runs(mask){let rr=[];for(let i=0;i<n;i++)if((mask>>i&1)&&!(mask>>mod(i-1)&1)){let x=i,k=[];while(mask>>x&1){k.push(x);x=mod(x+1);}rr.push(k);}return rr;}
function profiles(r){let N=nbs(r),active=seq(n).filter(a=>N[a]),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?1:-1,cones={};for(let a of active){let v=r.U.filter(e=>!e.includes(a)).map(e=>e.map(x=>ord(a,x)).sort((a,b)=>a-b));let lo=Math.max(1,...v.map(p=>p[0])),hi=Math.min(n-1,...v.map(p=>p[1]));let wedge=[a,...seq(Math.max(0,hi-lo+1)).map(j=>mod(a+lo+j))];if(lo>hi){cones[a]=[];continue;}
cones[a]=runs(N[a]).map(run=>{let p=mod(run[0]-1),q=mod(run.at(-1)+1),ear=[p,...run,q];return pairs.map(([i,j])=>{let m=7;for(let vs of [ear,wedge]){let s=vs.map(k=>sign(i,j,k)),v=(s.includes(-1)?1:0)|(s.includes(1)?4:0);if(v==5||s.filter(x=>x==0).length>=2)v|=2;m&=v;}if(key(i,j)==key(p,q))m&=sign(i,j,run[0])==1?4:1;return m;});});}
let masks=new Set();function go(i,marks,sigs){if(i==active.length){masks.add(marks);return;}go(i+1,marks,sigs);let a=active[i],next=marks|(1<<a);if(N.some(z=>pc(z&next)>2))return;for(let row of cones[a]){let common=row.map((v,j)=>v&sigs[j]);if(common.every(v=>v))go(i+1,next,common);}}go(0,0,pairs.map(()=>7));return [...masks];}
function im(r,k){let U=r.U;function go(st,j){if(st.length==k)return true;for(;j<U.length;j++){let e=U[j];if(st.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...st,e],j+1))return true;}return false;}return go([],0);}
function dprofiles(r){let nbsA=nbs(r),has=im(r,2),rows=profiles(r);return rows.filter(s=>{if(pc(s)!=2||!has)return true;let [a,b]=seq(n).filter(i=>s>>i&1),common=nbsA[a]&nbsA[b];if(!common)return true;let P=seq(n).find(i=>common>>i&1),v=seq(n).map(i=>mod(i+P+1)).filter(i=>nbsA[P]>>i&1);return (v[0]==a||v[0]==b)&&(v.at(-1)==a||v.at(-1)==b);});}
function signs(n,cb){let total=0;for(let k=1;k<=n;k++){let pos=Array(n).fill(0),neg=Array(n).fill(0);function rec(a,b,c){if(a==k&&b==n){let t=pos.slice(0,k).concat(neg.slice(k).map(v=>v+c));let gap=t.some((v,i)=>(i+1==n?2*c:t[i+1])-v>c);if(!gap){total++;cb(t,c)}return;}if(a<k){pos[a]=c;rec(a+1,b,c+1);}if(b<n){neg[b]=c;rec(a,b+1,c+1);}if(a<k&&b<n){pos[a]=neg[b]=c;rec(a+1,b+1,c+1);}}pos[0]=0;rec(1,k,1);if(k<n){neg[k]=0;rec(1,k+1,1);}}return total;}function ars(t,C,i,j){return(t[j]-t[i]+2*C)%(2*C);}
const earcache=new Map();
function near(t,C,mm){if(!earcache.has(mm)){let pts=seq(n).filter(i=>!(mm>>i&1));assert(pts.length>=2);
earcache.set(mm,pts.map((v,i)=>[v,pts[(i+1)%pts.length]]).filter(([v,w])=>(w-v+n)%n>1));}
return earcache.get(mm).some(([v,w])=>ars(t,C,v,w)>C);}
const signatures=[],allS=[];signs(n,(t,c)=>{allS.push([t,c]);if(t.some((v,i)=>[1,2,3,4,5].some(j=>ars(t,c,i,(i+j)%n)>c)))signatures.push([t,c]);});
const visit=(n,f,zero)=>{for(let [t,c] of zero?allS:signatures)f(t,c);};const eidx=new Map();function esigs(mask){if(!eidx.has(mask))eidx.set(mask,allS.map(([t,c],i)=>near(t,c,mask)?i:-1).filter(i=>i>=0));return eidx.get(mask);}
const ZMemo=new WeakMap();const geometryCache=new WeakMap();function baseByType(r){if(geometryCache.has(r))return geometryCache.get(r);
 let N=nbs(r),u=r.U,M=new Map();for(let a=0;a<n;a++)for(let i of esigs(N[a])){let [t,c]=allS[i];let bad=(A,B,F)=>{let a=(B-A+n)%n,b=(F-A+n)%n,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};if(!u.every(([B,F])=>a==B||a==F||!bad(a,B,F)&&!bad(a,F,B)))continue;if(!M.has(i))M.set(i,[]);M.get(i).push(a);}geometryCache.set(r,M);return M;}
function fast(r,D,T,keep=null){let N=nbs(r),valid=new Set(dprofiles(r)),R=Array.from({length:n},()=>Array(n).fill(5));for(let [rank,es] of [[8,r.U],[7,D],[6,T]])for(let [a,b] of es)R[a][b]=R[b][a]=rank;
let nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),HH=[...r.U.map(e=>[e,8]),...D.map(e=>[e,7]),...T.map(e=>[e,6])],out=new Set();
if(!ZMemo.has(D))ZMemo.set(D,allS.map(([t,c])=>seq(n).reduce((s,a)=>s|(near(t,c,N[a]|nd[a])?1<<a:0),0)));let zm=ZMemo.get(D);for(let i=0;i<allS.length;i++){let base=baseByType(r).get(i)??[];let [t,c]=allS[i],bad=(A,B,F)=>{let a=(B-A+n)%n,b=(F-A+n)%n,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};
let dd=[0];for(let a of base)for(let b of base)if(a==b||a<b&&Math.min(ord(a,b),ord(b,a))==1&&valid.has((1<<a)|(1<<b)))dd.push((1<<a)|(1<<b));
let nearMask=zm[i];
for(let ds of dd){let ts=nearMask&~ds,go=true,fail=false;while(go&&!fail){go=false;for(let a=0;a<n;a++){let ar=ds>>a&1?7:ts>>a&1?6:5;if(ar<6)continue;let okay=true;for(let [e,ef] of HH){if(e.includes(a))continue;for(let k=0;k<2;k++){let b=e[k],f=e[1-k];if(!bad(a,b,f))continue;let l=R[a][b],rr=ds>>f&1?7:ts>>f&1?6:5;if(!(Math.min(l,rr)>Math.min(ar,ef)||Math.max(l,rr)>Math.max(ar,ef))){okay=false;break;}}if(!okay)break;}
if(!okay){if(ds>>a&1){fail=true;break;}ts&=~(1<<a);go=true;}}}if(!fail){out.add(ds+'/'+ts);if(keep){let subsets=[0];for(let ss=ts;ss;ss=(ss-1)&ts)subsets.push(ss);for(let tt of subsets){let key=ds+'/'+tt;if(!keep.has(key))keep.set(key,[]);keep.get(key).push([t,c]);}}}}}
return [...out].map(x=>x.split('/').map(Number));}

function patterns(r,D){let ds=dprofiles(r).filter(x=>pc(x)==2).filter(x=>pairs.some(([a,b])=>x==((1<<a)|(1<<b))&&Math.min(ord(a,b),ord(b,a))==1)),E=[...r.U,...D],out=[];
for(let ss=0;ss<1<<ds.length;ss++){let e=pc(ss);if(e>8||D.length+8+e<18)continue;let p=seq(n),f=i=>p[i]==i?i:f(p[i]),chosen=ds.filter((_,j)=>ss>>j&1);for(let x of chosen){let [a,b]=seq(n).filter(i=>x>>i&1);p[f(a)]=f(b);}let comps=[...new Set(seq(n).map(f))].map(k=>seq(n).filter(i=>f(i)==k)),good=comps.filter(c=>E.some(([a,b])=>c.includes(a)&&c.includes(b)));assert(good.length<=1);if(good.length!=1)continue;let bad=comps.filter(c=>c!==good[0]);assert.equal(chosen.length+bad.length,8);
function rec(j,list){if(j==bad.length){let P=[...chosen,...list].sort((a,b)=>position(a)-position(b));let inner=innerBound(P,E);assert.equal(P.length,8);assert(inner<=8);out.push({P,inner});return;}for(let a of bad[j])rec(j+1,[...list,1<<a]);}rec(0,[]);}
return out;}
function position(mask){let a=seq(n).filter(i=>mask>>i&1);if(a.length==1)return 2*a[0];return a[0]==0&&a[1]==8?17:2*a[0]+1;}
function innerBound(P,E){let v=[];for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)if(E.some(([a,b])=>(P[i]>>a&1)&&(P[j]>>b&1)||(P[i]>>b&1)&&(P[j]>>a&1)))v.push([i,j]);let max=0;function rec(q,k){max=Math.max(max,k);for(let i=0;k+q.length-i>max;i++)rec(q.slice(i+1).filter(e=>mc(q[i],e)),k+1);}rec(v,0);return max;}

function bis(a,b){let v=a.map((x,i)=>x>b[i]?1:x<b[i]?-1:x>=6?0:null),zz=seq(n).filter(i=>v[i]===0),non=v.filter(x=>x===1||x===-1);if(zz.length>=3)return false;if(zz.length===2){let [u,w]=zz;return [1,-1].some(s=>v.every((d,i)=>d!==1&&d!==-1||d===((i>u&&i<w)?s:-s)));}if(zz.length===1){let j=zz[0],ss=seq(n).map(i=>v[(i+j+1)%n]).filter(x=>x===1||x===-1);return ss.filter((x,i)=>i>0&&x!==ss[i-1]).length<=1;}return non.filter((x,i)=>x!==non[(i+1)%non.length]).length<=2;}
const dc=new WeakMap();function directions(t,c){if(dc.has(t))return dc.get(t);let s=new Set();for(let h=0;h<4*c;h++){let u=0,v=0;for(let i=0;i<n;i++){let a=(2*t[i]-h+4*c)%(4*c);if(a>0&&a<2*c)u|=1<<i;if(a>2*c)v|=1<<i;}s.add(u+32768*v);}dc.set(t,s);return s;}
function paired(U,D,T,keep,da,ta,db,tb,m){let rr=Array.from({length:n+2},()=>Array(n+2).fill(5));let set=(i,j,n)=>rr[i][j]=rr[j][i]=n;for(let [n,es] of [[8,U],[7,D],[6,T]])for(let [i,j] of es)set(i,j,n);for(let [z,ds,ts] of [[n,da,ta],[n+1,db,tb]])for(let i=0;i<n;i++)set(z,i,ds>>i&1?7:ts>>i&1?6:5);set(n,n+1,m);for(let i=0;i<n+2;i++)set(i,i,0);
let opp=(ii,x,jj,y)=>Math.min(x,y)>=6&&Math.min(ii,jj)<=Math.min(x,y)&&Math.max(ii,jj)<=Math.max(x,y);
let tests=[];for(let [a,b] of pairs)for(let [i,j,k,l] of [[a,b,n,n+1],[a,n,b,n+1],[a,n+1,b,n]]){if(opp(rr[i][j],rr[i][k],rr[k][l],rr[j][l])||opp(rr[i][j],rr[i][l],rr[k][l],rr[j][k]))tests.push([i,j,k,l]);}
for(let [t,c] of keep.get(da+'/'+ta)){if(m==6&&!near(t,c,db))continue;for(let [s,e] of keep.get(db+'/'+tb)){if(m==6&&!near(s,e,da))continue;let E=directions(s,e);for(let v of directions(t,c)){let po=v%32768,ne=v>>15;if(!E.has(ne+32768*po))continue;
function orient(a,b,c0){let v=[a,b,c0],sg=1;for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)if(v[i]>v[j])sg=-sg;v.sort((a,b)=>a-b);if(v[0]==v[1]||v[1]==v[2])return 0;if(v[2]<n)return sg;if(v[1]<n){let [dt,z]=v[2]===n?[t,c]:[s,e];return sg*Math.sign(z-ars(dt,z,v[0],v[1]));}let i=v[0];return sg*((po>>i&1)-(ne>>i&1));}
if(tests.some(([i,j,k,l])=>orient(i,j,k)*orient(i,j,l)<0&&orient(k,l,i)*orient(k,l,j)<0))continue;
let fail=false;for(let z of [n,n+1]){let w=2*n+1-z;for(let h=0;h<n+2;h++){let rank=rr[z][h];if(rank<6||h===z||rr[w][h]>rank)continue;for(let [i,j] of pairs){if(rr[h][i]>rank||rr[h][j]>rank)continue;let a=orient(i,j,w);if(a&&orient(i,j,z)*a>=0&&orient(j,w,z)*a>=0&&orient(w,i,z)*a>=0){fail=true;break;}}if(fail)break;}if(fail)break;}if(!fail)return true;}}}return false;}

function outside(bm,t,c){let B=seq(9).filter(j=>bm>>j&1);return B.length<=1||B.some((j,k)=>ars(t,c,j,B[(k+1)%B.length])>c);}
function gen(H,I){if(H.length<=1||I.length<=1){}let a=[H[0]],out=[];function add(i,j,A){if(i===H.length&&j===I.length){out.push(A.slice());return;}
if(i<H.length){A.push(H[i]);add(i+1,j,A);A.pop();}if(j<I.length){A.push(cur[j]);add(i,j+1,A);A.pop();}}
let cur;for(let t=0;t<Math.max(1,I.length);t++){cur=I.slice(t).concat(I.slice(0,t));add(1,0,a);}return out;}
function compatible(seq,edges){let pos=Array(17);for(let i=0;i<seq.length;i++)pos[seq[i]]=i;return edges.every(([a,b],i)=>edges.slice(i+1).every(([u,v])=>{if(a===u||a===v||b===u||b===v)return true;
let A=pos[a],B=pos[b],U=pos[u],V=pos[v];if(A>B)[A,B]=[B,A];return (A<U&&U<B)!==(A<V&&V<B);}));}
function perms(H,I,spokes){return gen(H,I).filter(q=>compatible(q,spokes));}
function highCells(R){let V=R-1;assert(V==2||V==3);let sum=(a,b)=>seq(V).map(j=>+(a>j)+ +(b>j)),forms=new Map();for(let i=0;i<R;i++)for(let j=0;j<=i;j++)for(let k=0;k<R;k++)for(let l=0;l<=k;l++){let v=sum(i,j).map((a,b)=>a-sum(k,l)[b]);if(!v.some(a=>a<0)||!v.some(a=>a>0))continue;if(v.find(a=>a)!=1)v=v.map(a=>-a);forms.set(v.join(','),v);}let F=[...forms.values()],basis=seq(V).map(i=>seq(V).map(j=>+(i==j))),dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],out=[];for(let z=0;z<1<<F.length;z++){let M=basis.concat(F.map((r,i)=>z>>i&1?r:r.map(a=>-a))),Rays=[];if(V==2){for(let [x,y] of M)Rays.push([y,-x],[-y,x]);}else for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let a=cross(M[i],M[j]);Rays.push(a,a.map(v=>-v));}Rays=Rays.filter(r=>r.some(a=>a)&&M.every(v=>dot(r,v)>=0));let r=seq(V).map(i=>Rays.reduce((s,a)=>s+a[i],0));if(M.every(v=>dot(v,r)>0))out.push(r);}return out;}
function hullPropEngine(h=14,R=3){let nn=h*(h-1)/2,id=Array.from({length:h},()=>Array(h).fill(-1)),jj=0;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)id[i][j]=id[j][i]=jj++;let Ge=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++){Ge.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][c],id[b][d],id[a][d],id[b][c]);}const Q=new Uint8Array(Ge),ofs=(a,b,c)=>a*81+b*9+c,cells=highCells(R).map(g=>{let l=[0];for(let k of g)l.push(l.at(-1)+k);let ld=new Uint8Array(729).fill(9),us=new Uint8Array(729);for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let c=1;c<=8;c++)for(let d=1;d<=8;d++){let m=Math.min(a,b),M=Math.max(a,b),p=Math.min(c,d),P=Math.max(c,d),ok=m>p||M>P,first=9-R;if(Math.min(m,p)>=first)ok=l[a-first]+l[b-first]>l[c-first]+l[d-first];if(ok){let x=ofs(b,c,d),y=ofs(a,b,d);if(ld[x]>a)ld[x]=a;if(us[y]<c)us[y]=c;}}return [ld,us];});
function raw(es,ub,cell,report=false,Li=null,Hi=null){let [ld,us]=cells[cell],L=Li?new Uint8Array(Li):new Uint8Array(nn).fill(1),H=Hi?new Uint8Array(Hi):new Uint8Array(nn).fill(ub);for(let [a,b,c] of es)L[id[a][b]]=H[id[a][b]]=c;let next=true,pass=0;while(next){next=false;pass++;for(let k=0;k<Q.length;k+=4){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],al=L[a],ah=H[a],bl=L[b],bh=H[b],cl=L[c],ch=H[c],dl=L[d],dh=H[d],i=ld[ofs(bh,cl,dl)],j=ld[ofs(ah,cl,dl)],u=us[ofs(ah,bh,dl)],v=us[ofs(ah,bh,cl)];if(i>ah||j>bh||u<cl||v<dl)return false;if(i>al){L[a]=i;next=true;}if(j>bl){L[b]=j;next=true;}if(u<ch){H[c]=u;next=true;}if(v<dh){H[d]=v;next=true;}}}return report?{L,H,pass}:true;}
return {id,nn,run(es,ub){for(let c=0;c<cells.length;c++)if(raw(es,ub,c))return true;return false;},raw,cells:cells.length};}function trapEngine(h=14){let id=Array.from({length:h},()=>Array(h)),n0=0;for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)id[a][b]=id[b][a]=n0++;let Q=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++)Q.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]);Q=new Uint8Array(Q);
let iv=(l,h)=>9*l+h,M=Array.from({length:81*81},()=>new Uint32Array(8));for(let s=1;s<256;s++){let v=seq(8).map(x=>x+1).filter(x=>s>>(x-1)&1),word=s>>5,bb=1<<(s&31);for(let i=0;i<v.length;i++){let x=v[i],y=v[v.length-1-i];for(let a=1;a<=x;a++)for(let b=x;b<=8;b++)for(let c=1;c<=y;c++)for(let d=y;d<=8;d++)M[81*iv(a,b)+iv(c,d)][word]|=bb;}}
function prune(L,H,tight=false){let gp=new Map(),add=(leg,diag,a,b)=>{let k=leg+9*diag;if(!gp.has(k))gp.set(k,[]);gp.get(k).push([a,b]);};for(let i=0;i<Q.length;i+=6){let j=Q[i],k=Q[i+1],r=L[j];if(r!=H[j]||r!=L[k]||r!=H[k])continue;let a=Q[i+2],b=Q[i+3],c=Q[i+4],d=Q[i+5];if(L[a]==H[a]&&L[b]==H[b]&&L[a]==L[b]){if(L[a]>=r)return -1;add(L[a],r,c,d);}if(L[c]==H[c]&&L[d]==H[d]&&L[c]==L[d]){if(L[c]>=r)return -1;add(L[c],r,a,b);}}let change=0;
for(let [g,ds] of gp){if(ds.length<2)continue;let av=new Uint32Array(8).fill(0xffffffff);av[0]&=~1;for(let [a,b] of ds){let v=M[81*iv(L[a],H[a])+iv(L[b],H[b])],good=0;for(let i=0;i<8;i++){av[i]&=v[i];good|=av[i];}if(!good)return -1;}if(!tight)continue;for(let [c,d] of ds)for(let [a,b] of [[c,d],[d,c]]){let lo=9,hi=0;for(let j=L[a];j<=H[a];j++){let v=M[81*iv(j,j)+iv(L[b],H[b])],ok=false;for(let i=0;i<8;i++)if(av[i]&v[i]){ok=true;break;}if(ok){lo=Math.min(lo,j);hi=j;}}if(!hi)return -1;if(lo>L[a]||hi<H[a]){L[a]=lo;H[a]=hi;change++;}}}return change;}return prune;}
function productOrder(n=14){let h=n,id=Array.from({length:h},()=>Array(h)),j=0;for(let x=0;x<h;x++)for(let y=x+1;y<h;y++)id[x][y]=id[y][x]=j++;let Q=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++)Q.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]);let tab=[0,1].map(strict=>{let d=new Uint8Array(729).fill(9),u=new Uint8Array(729);for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let c=1;c<=8;c++)for(let e=1;e<=8;e++){let aa=Math.min(a,b),ab=Math.max(a,b),ba=Math.min(c,e),bb=Math.max(c,e);if(aa>ba||ab>bb||(!strict&&aa==ba&&ab==bb)){let i=81*b+9*c+e,j=81*a+9*b+e;d[i]=Math.min(d[i],a);u[j]=Math.max(u[j],c);}}return [d,u];});
return (L,H)=>{let gp=new Map(),qg=Array.from({length:9},()=>[]),ch=0;function put(r,a,u,v){let k=r*9+a;if(!gp.has(k))gp.set(k,[]);gp.get(k).push([u,v]);}
for(let k=0;k<Q.length;k+=6){let [a,b,c,d,e,f]=Q.slice(k,k+6);for(let [p,q,x,y,z,w] of [[a,b,c,d,e,f],[c,d,a,b,e,f],[e,f,a,b,c,d]])if(L[p]==H[p]&&L[q]==H[q]&&L[p]==L[q])qg[L[p]].push([x,y,z,w]);let a0=L[a];if(a0!=H[a]||a0!=L[b]||a0!=H[b])continue;if(L[c]==H[c]&&L[d]==H[d]&&L[c]==L[d])put(a0,L[c],e,f);if(L[e]==H[e]&&L[f]==H[f]&&L[e]==L[f])put(a0,L[e],c,d);}
function enforce(a,b,c,d,st){let [ld,us]=tab[+st],sl=ld[81*H[b]+9*L[c]+L[d]],tl=ld[81*H[a]+9*L[c]+L[d]],su=us[81*H[a]+9*H[b]+L[d]],tu=us[81*H[a]+9*H[b]+L[c]];if(sl>H[a]||tl>H[b]||su<L[c]||tu<L[d])return false;if(sl>L[a]){ch++;L[a]=sl;}if(tl>L[b]){ch++;L[b]=tl;}if(su<H[c]){ch++;H[c]=su;}if(tu<H[d]){ch++;H[d]=tu;}return true;}
for(let [g,A] of gp){let r=Math.floor(g/9),l=g%9;for(let [p,q] of A){if(L[p]>=r&&L[q]>=r)return -1;if(L[p]>=r&&H[q]>=r){H[q]=r-1;ch++;}if(L[q]>=r&&H[p]>=r){H[p]=r-1;ch++;}
for(let [g1,B] of gp){let r1=Math.floor(g1/9),l1=g1%9;if(g1==g||r<r1||l>l1)continue;for(let [s,t] of B)if(!enforce(p,q,s,t,1))return -1;}
for(let [x,y,z,w] of qg[r]){if(H[x]<=l&&H[y]<=l&&!enforce(z,w,p,q,H[x]<l||H[y]<l))return -1;if(H[z]<=l&&H[w]<=l&&!enforce(x,y,p,q,H[z]<l||H[w]<l))return -1;}}}return ch;};}


const _meshctx=new Map(),_meshmemo=new Map();function mesh0(r,D,P){let k=r.U.map(e=>key(...e)).join(';')+'/'+D.map(e=>key(...e)).join(';')+'/'+P.join(',');if(_meshctx.has(k))return _meshctx.get(k);let groups=[];
for(let sm=1;sm<512;sm++){
 if(r.U.some(([a,b])=>(sm>>a&1)&&(sm>>b&1)))continue;
 const H=seq(9).filter(i=>sm>>i&1);if(seq(9).some(i=>!(sm>>i&1)&&!r.U.some(([a,b])=>a===i&&H.includes(b)||b===i&&H.includes(a))))continue;
 let ds=H.flatMap(h=>P.flatMap((m,i)=>m>>h&1?[[h,9+i]]:[])).concat(D.filter(e=>e.every(h=>H.includes(h))));
 let I=seq(7).filter(i=>ds.some(e=>e.includes(i+9))).map(i=>i+9);
 let O=perms(H,I,ds);if(!O.length)throw Error('empty base');groups.push({H,I,O,ds});}groups.sort((a,b)=>b.H.length+b.I.length-a.H.length-a.I.length);_meshctx.set(k,groups);return groups;}
const engines=new Map();function eng(n){if(!engines.has(n))engines.set(n,[hullPropEngine(n,4),trapEngine(n),productOrder(n)]);return engines.get(n);}
function earLo(L,H,pr,n){let id=pr.id,changes=0;for(let a=0;a<n;a++){let b=(a+1)%n,eq=-1;for(let c=0;c<n;c++)if(c!==a&&c!==b){let i=id[a][c],j=id[b][c];if(L[i]===H[i]&&L[j]===H[j]&&L[i]===L[j]){if(eq>=0)return -1;eq=c;}}
 if(eq<0)continue;for(let x=0;x<n;x++)if(x!==a&&x!==b&&x!==eq){let i=id[a][x],j=id[b][x];if((x+n-b)%n>(eq+n-b)%n)[i,j]=[j,i];if(H[i]<=L[j])return -1;if(L[i]<=L[j]){L[i]=L[j]+1;changes++;}if(H[j]>=H[i]){H[j]=H[i]-1;changes++;}}
}return changes;}
function meshOK(R,q,full=true,deep=0){const n=q.length, [pr,trap,prod]=eng(n);let sig=n+'|'+q.flatMap((a,i)=>q.slice(i+1).map(b=>R[a][b])).join('')+'|'+deep;if(_meshmemo.has(sig))return _meshmemo.get(sig);let L=new Uint8Array(pr.nn).fill(2),H=new Uint8Array(pr.nn).fill(6);
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){
 let k=R[q[a]][q[b]],i=pr.id[a][b];if(k===8)throw Error('D inside free');if(k===7||k===6)L[i]=H[i]=k+1;else if(k===99)H[i]=7;
 }
 function testcl(A,B,c,st){if(++st.visits>deep&&deep&&st.visits>1)return true;// budget never certifies a rejection
 while(true){let v=pr.raw([],0,c,true,A,B);if(!v)return false;A=v.L;B=v.H;
 let z=earLo(A,B,pr,n);if(z<0)return false;let y=trap(A,B,true);if(y<0)return false;let x=prod(A,B);if(x<0)return false;if(!z&&!y&&!x)break;}
 if(!deep)return true;let best=-1,w=100;for(let i=0;i<A.length;i++)if(B[i]>A[i]&&B[i]-A[i]<w){w=B[i]-A[i];best=i;}if(best<0)return true;
 for(let v=A[best];v<=B[best];v++){let C=A.slice(),D=B.slice();C[best]=D[best]=v;if(testcl(C,D,c,st))return true;}return false;}
 let okay=false;for(let c=0;c<pr.cells;c++)if(testcl(L,H,c,{visits:0})){okay=true;break;}if(_meshmemo.size>70000)_meshmemo.clear();_meshmemo.set(sig,okay);return okay;}
function tmesh(r,D,T,P,chosen,inner,R,deep){let hull=seq(9),V=seq(17),G=[],Z=16;
for(let sm=0;sm<512;sm++){let H=hull.filter(h=>sm>>h&1);if(H.some((a,i)=>H.slice(i+1).some(b=>R[a][b]>=7)))continue;
let I=seq(8).map(i=>9+i).filter(i=>H.every(h=>R[i][h]<7)), W=H.concat(I);
if(W.length<5)continue;
let F=W.flatMap((a,i)=>W.slice(i+1).filter(b=>R[a][b]===6).map(b=>[a,b]));if(!F.length)continue;
let B=I.filter(i=>i!==Z&&(F.some(e=>e.includes(i))||hull.some(h=>(P[i-9]>>h&1)&&H.every(v=>R[h][v]<8))));let addZ=F.some(e=>e.includes(Z));
if(H.length+B.length+addZ<5)continue;
G.push({H,B,addZ,F});}
G.sort((a,b)=>b.F.length-a.F.length);for(let {H,B,addZ,F} of G){
let app=q=>addZ?q.flatMap((v,i)=>[[...q.slice(0,i),Z,...q.slice(i)]]):[q];
let ords=H.length?gen(H,B):[B];let ok=false;outer:for(let q of ords)for(let o of app(q))if(compatible(o,F)&&meshOK(R,o,true,deep)){ok=true;break outer;}if(!ok)return false;}return true;}
function meshCheck(r,D,T,P,chosen,inner){const groups=mesh0(r,D,P), R=Array.from({length:17},(_,i)=>Array.from({length:17},(_,j)=>i===j?0:5)),put=(u,v,k)=>R[u][v]=R[v][u]=k;
 for(let [k,es] of [[8,r.U],[7,D],[6,T]])for(let [u,v] of es)put(u,v,k);
 for(let i=0;i<8;i++)for(let h=0;h<9;h++)if(P[i]>>h&1)put(9+i,h,7);else if(chosen[i].t>>h&1)put(9+i,h,6);for(let [i,j] of inner)put(9+i,9+j,6);
 let deep=15;
 return groups.every(g=>g.O.some(q=>meshOK(R,q,true,deep)))&&(!strong||tmesh(r,D,T,P,chosen,inner,R,deep));
}


function independent9(nb,mask=131071,k=9){if(k===0)return true;while(pc(mask)>=k){let best=-1,deg=-1;for(let v=mask;v;v&=v-1){let i=31-Math.clz32(v&-v),d=pc(mask&nb[i]);if(d>deg){deg=d;best=i;}}if(deg===0)return true;mask&=~(1<<best);if(independent9(nb,mask&~nb[best],k-1))return true;}return false;}
function coreT(r,D,T,P,chosen,inner){let a=Array(17).fill(0),b=Array(17).fill(0),put=(g,i,j)=>{g[i]|=1<<j;g[j]|=1<<i;};for(let [i,j] of r.U)put(a,i,j);for(let [i,j] of D)put(b,i,j);for(let i=0;i<8;i++)for(let h=0;h<9;h++)if(P[i]>>h&1)put(b,9+i,h);let both=(i,j)=>{put(a,i,j);put(b,i,j);};for(let [i,j] of T)both(i,j);for(let i=0;i<8;i++)for(let h=0;h<9;h++)if(chosen[i].t>>h&1)both(9+i,h);for(let [i,j] of inner)both(9+i,9+j);return !independent9(a)&&!independent9(b);}

function polar(H,d,t,ray,C){for(let m of [d,t]){if(pc(m)<2)continue;for(let a=0;a<n;a++){
 let halves=[[],[]];for(let b=0;b<n;b++)if((m>>b&1)&&b!==a){let delta=ars(ray,C,a,b);if(delta<=C)halves[0].push([delta,b]);if(delta>=C)halves[1].push([2*C-delta,b]);}
 for(let h of halves){h.sort((x,y)=>x[0]-y[0]);let v=0,prev=-1;for(let [angle,b] of h){if(angle<=prev)throw Error('coincident hull rays');let k=H[a][b],L=k>=6?k:1,U=k>=6?k:5;v=Math.max(v+1,L);if(v>U)return false;prev=angle;}}}}return true;}

function isoParity(R,P,dom,lists){let piv=new Map(),bad=false,one=1n,ids=new Map();function sg(a,b,c){let v=[a,b,c],n=+(a>b)+ +(a>c)+ +(b>c);v.sort((a,b)=>a-b);let k=(v[0]*17+v[1])*17+v[2],j=ids.get(k);if(!j){j=1n<<BigInt(ids.size+1);ids.set(k,j);}return j|(n%2?1n:0n);}
function row(x){while(x>1n){let j=(x&~1n)&-(x&~1n);if(!piv.has(j)){piv.set(j,x);return;}x^=piv.get(j);}if(x===1n)bad=true;}
let V=seq(17);for(let a=0;a<17;a++)for(let b=a+1;b<17;b++)for(let c=b+1;c<17;c++){let v=0;if(c<9||a>=9&&c<16)v=1;else if(b<9){let list=lists[c-9],sign=Math.sign(list[0][1]-ars(list[0][0],list[0][1],a,b));if(sign&&list.every(([t,z])=>Math.sign(z-ars(t,z,a,b))===sign))v=sign;}if(v)row(sg(a,b,c)^(v<0?one:0n));}
function eq(a,b,c,d){if(a===c&&b===d||a===d&&b===c)return true;let k=R[a][b];return k>=6&&k===R[c][d];}
for(let a=0;a<17;a++)for(let b=a+1;b<17;b++)for(let c=0;c<17;c++)for(let d=0;d<17;d++){if(c===d||!eq(a,b,c,d))continue;let M=[];for(let x of V)if(x!==a&&x!==b)for(let y of V)if(y!==c&&y!==d&&eq(a,x,c,y)&&eq(b,x,d,y))M.push([x,y]);
for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let [x,y]=M[i],[u,v]=M[j];if(R[x][u]===R[y][v])continue;row(sg(a,b,x)^sg(c,d,y)^sg(a,b,u)^sg(c,d,v)^one);if(bad)return false;}}return !bad;}
function geomLeaf(r,D,T,P,chosen,inner,keep){
const N=17,R=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>i===j?0:5)),put=(u,v,k)=>R[u][v]=R[v][u]=k;for(let [k,es] of [[8,r.U],[7,D],[6,T]])for(let [u,v] of es)put(u,v,k);
for(let i=0;i<8;i++)for(let h=0;h<9;h++)if(P[i]>>h&1)put(9+i,h,7);else if(chosen[i].t>>h&1)put(9+i,h,6);for(let [i,j] of inner)put(9+i,9+j,6);
const ST=seq(N),outer=seq(9),bound=seq(7).map(x=>9+x),vv=outer.map(i=>outer.map(j=>i==j?0:ord(i,j)));
let checks=Array.from({length:8},()=>[]);for(let a=0;a<N;a++)for(let b=a+1;b<N;b++){
 const signs=ST.map(i=>fixed(R[a][i],R[b][i])),H=signs.slice(0,9),I=bound.map(i=>signs[i]);
 if(!bal(H)||!bal(I))return false;
 const u=outer.filter(i=>H[i]===0),pos=outer.filter(i=>H[i]===1),neg=outer.filter(i=>H[i]===-1),pm=pos.reduce((s,i)=>s|(1<<i),0),nm=neg.reduce((s,i)=>s|(1<<i),0);
 for(let i=0;i<8;i++){const z=signs[9+i];if(z===null)continue;if(u.length==2){let [p,q]=u;let sides=[1,-1].filter(k=>[...pos,...neg].every(h=>(vv[p][q]<vv[p][h]?1:-1)*k===H[h]));if(!sides.length)return false;
checks[i].push((t,c)=>sides.some(k=>Math.sign(c-ars(t,c,p,q))*k===z));}
 else if(z===0){if(u.length===1){let h=u[0];checks[i].push((t,c)=>[1,-1].some(k=>[...pos,...neg].every(v=>k*Math.sign(c-ars(t,c,h,v))===H[v])));}
 else if(pos.length&&neg.length)checks[i].push((t,c)=>{for(let w of directions(t,c)){let p=w%32768,n=w>>15;if((p&pm)===pm&&(n&nm)===nm)return true;}return false;});}
 else {let bad=(z===1?neg:pos).concat(u);if(bad.length>=2){let bm=bad.reduce((s,i)=>s|(1<<i),0);checks[i].push((t,c)=>outside(bm,t,c));}}
 }}
if(!strong){for(let i=0;i<8;i++)if(checks[i].length&&!keep.get(P[i]+'/'+chosen[i].t).some(([t,c])=>checks[i].every(f=>f(t,c))))return false;return true;}let K=new Map();for(let i=0;i<8;i++){let k=P[i]+'/'+chosen[i].t,arr=keep.get(k).filter(([t,c])=>checks[i].every(f=>f(t,c))&&polar(R,P[i],chosen[i].t,t,c));if(!arr.length)return false;K.set(k,arr);}
if(!isoParity(R,P,null,P.map((d,i)=>K.get(d+'/'+chosen[i].t))))return false;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){let ki=P[i]+'/'+chosen[i].t,kj=P[j]+'/'+chosen[j].t;if(K.get(ki).length*K.get(kj).length>1800)continue;
if(!bis(chosen[i].rank,chosen[j].rank)||!paired(r.U,D,T,K,P[i],chosen[i].t,P[j],chosen[j].t,R[9+i][9+j]))return false;}
return true;
}

function coupled(r,D,T,P,shared=null){let keep=shared?.keep??new Map(),ps=shared?.ps??fast(r,D,T,keep),E=[...r.U,...D],opts=P.map(d=>{let ts=new Set();for(let [dd,t] of ps)if(dd==d){ts.add(0);for(let q=t;q;q=(q-1)&t)ts.add(q);}return [...ts].filter(t=>profilebis(hullbis(r,D,T),d,t)).sort((a,b)=>pc(b)-pc(a)).map(t=>({t,c:pc(t),rank:seq(n).map(i=>d>>i&1?7:t>>i&1?6:5)}));}),cache=shared?.cache??new Map();
function allow(i,a,j,b){let kk=[P[i],a.t,P[j],b.t].join('/');if(cache.has(kk))return cache.get(kk);if((P[i]===0||P[j]===0)&&true)return 1;let v=0;if(bis(a.rank,b.rank)){if(paired(r.U,D,T,keep,P[i],a.t,P[j],b.t,5))v|=1;if(!shared?.dom?.f.has(pairn(9+i,9+j))&&!shared?.block?.f.has(key(9+i,9+j))&&E.some(([x,y])=>(P[i]>>x&1)&&(P[j]>>y&1)||(P[i]>>y&1)&&(P[j]>>x&1))&&paired(r.U,D,T,keep,P[i],a.t,P[j],b.t,6))v|=2;}cache.set(kk,v);return v;}
let baseInner=[];for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)if(!shared?.dom?.f.has(pairn(9+i,9+j))&&!shared?.block?.f.has(key(9+i,9+j))&&E.some(([a,b])=>(P[i]>>a&1)&&(P[j]>>b&1)||(P[i]>>b&1)&&(P[j]>>a&1)))baseInner.push([i,j]);
let ib=0;function capInn(q,k){ib=Math.max(ib,k);for(let i=0;k+q.length-i>ib;i++)capInn(q.slice(i+1).filter(e=>mc(q[i],e)),k+1);}capInn(baseInner,0);
function circles(inner){let nb=Array.from({length:3},()=>Array(17).fill(0)),put=(rank,a,b)=>{nb[rank][a]|=1<<b;nb[rank][b]|=1<<a;};for(let [a,b] of r.U)put(0,a,b);for(let [a,b] of D)put(1,a,b);for(let [a,b] of T)put(2,a,b);for(let i=0;i<8;i++)for(let h=0;h<9;h++){if(P[i]>>h&1)put(1,h,9+i);if(chosen[i].t>>h&1)put(2,h,9+i);}for(let [a,b] of inner)put(2,9+a,9+b);for(let a=0;a<17;a++)for(let b=a+1;b<17;b++)for(let u=0;u<3;u++)for(let v=0;v<3;v++)if(pc(nb[u][a]&nb[v][b])>=3)return false;return true;}
function inner(){let v=[],required=[];for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){let a=allow(i,chosen[i],j,chosen[j]);if(a&2)v.push([i,j]);if(!(a&1))required.push([i,j]);}if(required.some(e=>required.some(f=>!mc(e,f))))return -100;let max=-100,pool=v.filter(e=>!required.some(f=>key(...e)==key(...f))&&required.every(f=>mc(e,f)));function rec(q,sel){if(!circles(sel)||!coreT(r,D,T,P,chosen,sel.concat(q)))return;let k=sel.length;if(k+T.length+chosen.reduce((s,o)=>s+o.c,0)>=18 && k+T.length+chosen.reduce((s,o)=>s+o.c,0)<=46-r.U.length-D.length-P.reduce((s,d)=>s+pc(d),0)&&coreT(r,D,T,P,chosen,sel)&&(!false&&geomLeaf(r,D,T,P,chosen,sel,keep)&&meshCheck(r,D,T,P,chosen,sel)&&(!strong||recordLeaf(r,D,T,P,chosen,sel))||false))max=Math.max(max,k);for(let i=0;i<q.length&&k+q.length-i>max;i++)rec(q.slice(i+1).filter(e=>mc(q[i],e)),[...sel,q[i]]);}rec(pool,required);return max;}
let order=seq(8).sort((a,b)=>opts[a].length-opts[b].length),chosen=Array(8),nodes=0,leaves=0,found=null;
function go(j,total){nodes++;if(nodes>1000000)throw 'budget';let bound=total+T.length+ib;for(let k=j;k<8;k++)bound+=opts[order[k]][0]?.c??-100;if(bound<18)return false;if(j==8){leaves++;let ic=inner();if(total+T.length+ic<18)return false;found={t:chosen.map(x=>x.t),inner:ic,cross:total};return true;}let i=order[j];for(let o of opts[i]){if(order.slice(0,j).some(k=>!allow(k,chosen[k],i,o)))continue;chosen[i]=o;if(go(j+1,total+o.c))return true;}return false;}go(0,0);return{nodes,leaves,found,pairChecks:cache.size};}



function bal(signs){let z=signs.reduce((a,x,i)=>x===0?[...a,i]:a,[]),n=signs.length;
if(z.length>=3)return false;if(z.length===2){let [u,w]=z;return [1,-1].some(t=>signs.every((x,i)=>x==null||!x||x===((u<i&&i<w)?t:-t)));}
let m=z.length===1?seq(n).map(i=>signs[(i+z[0]+1)%n]).filter(x=>x):signs.filter(x=>x);
return z.length===1?m.filter((x,i)=>i&&x!=m[i-1]).length<=1:m.filter((x,i)=>x!==m[(i+1)%m.length]).length<=2;}
function fixed(a,b){return a>b?1:b>a?-1:a>=6||a===0?0:null}
function hullbis(r,D,T){let R=seq(n).map(i=>seq(n).map(j=>i===j?0:5));for(const [z,es] of [[8,r.U],[7,D],[6,T]])for(let [a,b] of es)R[a][b]=R[b][a]=z;return R;}
function hbpasses(R){return pairs.every(([a,b])=>bal(seq(n).map(h=>fixed(R[a][h],R[b][h]))));}
function profilebis(R,ds,ts){let rank=seq(n).map(h=>ds>>h&1?7:ts>>h&1?6:5);return R.every(row=>bal(row.map((x,h)=>fixed(x,rank[h]))));}

const reps=[[[0,3],[0,4],[1,4],[1,5],[2,6],[2,7],[3,8]],[[0,3],[0,4],[1,5],[1,6],[2,6],[2,7],[3,8]],[[0,3],[0,4],[1,5],[1,6],[2,7],[3,8]],[[0,4],[0,5],[1,5],[1,6],[2,6],[2,7],[3,7],[3,8]],[[0,4],[0,5],[1,5],[1,6],[2,6],[2,7],[3,8]],[[0,4],[0,5],[1,5],[1,6],[2,6],[3,7],[3,8]],[[0,4],[0,5],[1,5],[1,6],[2,7],[3,7],[3,8]],[[0,4],[0,5],[1,5],[1,6],[2,7],[3,8]],[[0,4],[0,5],[1,5],[2,6],[2,7],[3,8]],[[0,4],[0,5],[1,6],[2,7],[3,8]]];if(process.argv[2]===undefined){const {execFileSync}=require('node:child_process');for(let i of [0,1,4,5,6,3])process.stdout.write(execFileSync(process.execPath,[__filename,String(i)]));process.exit(0);}const r={U:reps[+process.argv[2]]};
assert(im(r,2));assert.equal(Math.max(...profiles(r).map(pc)),2);
const unit=e=>r.U.some(f=>key(...e)===key(...f)), Q=pairs.filter(e=>!unit(e)&&r.U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(unit))), ds=dprofiles(r).filter(m=>pc(m)==2&&seq(9).some(i=>m===((1<<i)|(1<<mod(i+1)))));const entering=[];
for(let dm=0;dm<1<<Q.length;dm++){let D=Q.filter((_,j)=>dm>>j&1);if(D.some((a,i)=>D.slice(i+1).some(b=>dis(a,b)&&!cross(a,b)&&!diag(a,b).some(unit))))continue;let ls=[],E=[...r.U,...D];for(let sm=0;sm<1<<ds.length;sm++){let chosen=ds.filter((_,j)=>sm>>j&1),e=chosen.length;if(e>7||D.length+7+e<18||D.length+7+e>28-r.U.length)continue;let par=seq(9),f=i=>i===par[i]?i:f(par[i]);for(let m of chosen){let [a,b]=seq(9).filter(i=>m>>i&1);par[f(a)]=f(b);}let C=[...new Set(seq(9).map(f))].map(i=>seq(9).filter(j=>f(j)===i)),bad=C.filter(c=>!E.some(([a,b])=>c.includes(a)&&c.includes(b)));
 if(C.length-bad.length<2)continue;assert.equal(C.length-bad.length,2);assert.equal(e+bad.length,7);function per(j,P){if(j===bad.length){ls.push(P);return;}for(let h of bad[j])per(j+1,[...P,1<<h]);}if(C.map(c=>c.length).sort().join(",")==="4,5")per(0,chosen);
 }if(ls.length)entering.push({D,ls});}

const idx=0,lo=+(process.argv[3]??0),hi=+(process.argv[4]??entering.length),mode=2,rows={0:{r,stored:entering}};



function blockInfo(r,D,P){let cycles=[];for(let a=0;a<9;a++){let h=a,di=i=>P.indexOf((1<<mod(i))|(1<<mod(i+1)));if(di(a)<0||di(a-1)>=0)continue;let H=[h],B=[];while(di(h)>=0){B.push(9+di(h));h=mod(h+1);H.push(h);}
 if(r.U.some(e=>e.every(i=>H.includes(i))))continue;
 let intr=D.filter(e=>e.every(i=>H.includes(i)));if(!intr.length)continue;if(intr.length!==1||!intr[0].includes(H[0])||!intr[0].includes(H.at(-1)))throw Error('cycle');
 cycles.push([...H,...B]);}
if(!cycles.length)throw Error('none'); let f=new Set(),v=new Set(),sg=Array.from({length:8},()=>[]);
 for(let cyc of cycles){let m=cyc.length,l=(m+1)/2;for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){let sp=Math.min(j-i,m+i-j);if(sp!==l-2)f.add(key(cyc[i],cyc[j]));}
 for(let h of cyc.slice(l))for(let i=0;i<l;i++)for(let j=i+1;j<l;j++)sg[h-9].push([cyc[i],cyc[j]]);}
 return {cycles,f,sg};}


const pairn=(a,b)=>Math.min(a,b)*17+Math.max(a,b);
function calcO(q,ds){let pos=Array(17).fill(-1);q.forEach((v,j)=>pos[v]=j);let inD=new Set(ds.map(e=>pairn(...e))),opts=new Set(),forbid=new Set(),nocross=new Map(),elist=[];for(let i=0;i<q.length;i++)for(let j=i+1;j<q.length;j++)elist.push([q[i],q[j]]);function pr(e,f){if(e.some(x=>f.includes(x)))return null;let z=[...e,...f].sort((u,v)=>pos[u]-pos[v]);if(e.includes(z[0])===e.includes(z[2]))return null;return [pairn(z[0],z[2]),pairn(z[1],z[3])];}
for(let e of elist){let k=pairn(...e);if(inD.has(k)||ds.some(f=>{let v=pr(e,f);return v&&!v.every(a=>inD.has(a))})){forbid.add(k);continue;}opts.add(k);nocross.set(k,new Set());}
for(let e of elist)if(opts.has(pairn(...e)))for(let f of elist)if(opts.has(pairn(...f))){let v=pr(e,f);if(v&&!v.some(a=>inD.has(a)))nocross.get(pairn(...e)).add(pairn(...f));}
return {pos,opts,forbid,nocross,q};}
function angle3(o,a,b,c){let p=o.pos,n=o.q.length;return (p[b]-p[a]+n)%n<(p[c]-p[a]+n)%n?1:-1;}
function domain(r,D,T,P){const groups=mesh0(r,D,P);for(const g of groups){if(!g.ol)g.ol=g.O.map(q=>calcO(q,g.ds));}
let O=groups.map(g=>{let tt=T.filter(e=>e.every(a=>g.H.includes(a))).map(e=>pairn(...e));return g.ol.flatMap(o=>{if(tt.some(k=>!o.opts.has(k)||tt.some(j=>o.nocross.get(k).has(j))))return [];let f=new Set(o.forbid);for(let k of tt)for(let j of o.nocross.get(k))f.add(j);return [{o,f}];});});if(O.some(list=>!list.length))return null;
if(!groups.neigh){groups.neigh=groups.map((g,i)=>groups.map((h,j)=>{if(i===j)return [];let S=g.O[0].filter(v=>h.O[0].includes(v));return S.length<3?[]:S;}));}
let change=true;while(change){change=false;for(let i=0;i<O.length;i++)for(let j=0;j<O.length;j++){let S=groups.neigh[i][j];if(!S.length)continue;
let k=v=>{let x=v.o.q.filter(a=>S.includes(a)),t=x.indexOf(S[0]);return x.slice(t).concat(x.slice(0,t)).join(',')};let ok=new Set(O[j].map(k)),l=O[i].length;O[i]=O[i].filter(x=>ok.has(k(x)));if(!O[i].length)return null;if(O[i].length<l)change=true;}}
let f=new Set(),sign=new Map();for(let list of O){let o=list[0].o;for(let k of list[0].f)if(list.every(v=>v.f.has(k)))f.add(k);
let S=o.q.slice().sort((a,b)=>a-b);for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)for(let k=j+1;k<S.length;k++){let a=S[i],b=S[j],c=S[k],id=(a*17+b)*17+c;if(c<9||a>=9)continue;let s=angle3(o,a,b,c);if(list.every(v=>angle3(v.o,a,b,c)===s)){if(sign.has(id)&&sign.get(id)!==s)return null;sign.set(id,s);}}}
let sg=seq(8).map(i=>{let out=[];for(let [a,b] of pairs){let s=sign.get((a*17+b)*17+9+i);if(s)out.push([a,b,s]);}return out;});return {f,sg,sign,orders:O};}

let here,terminalRows={},pre=0,strong=false;function score(){let total={dm:0,masks:0,bis:0,simple:0,joint:0,pass:0},best=null;
for(let [k,{D,ls}] of rows[idx].stored.entries()){if(k<lo||k>=hi)continue;here=k;_meshctx.clear();_meshmemo.clear();let E=[...r.U,...D];let dd=ls.filter(P=>D.length+P.reduce((s,x)=>s+pc(x),0)<=28-r.U.length).map(p=>({P:p.sort((a,b)=>position(a)-position(b)).concat(0),inner:innerBound(p.concat(0),E)}));for(const w of dd)w.block=blockInfo(r,D,w.P);if(!dd.length)continue;
let R=new Map([...D.map(e=>[key(...e),7]),...r.U.map(e=>[key(...e),8])]),rank=e=>R.get(key(...e))||6;let q=pairs.filter(e=>rank(e)==6&&[...r.U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let v=diag(e,f).map(rank);return rank(f)==8?Math.min(...v)>=7:Math.max(...v)==8||Math.min(...v)>=7;}));let st={masks:0,bis:0,simple:0,joint:0,pass:0}, N=1<<q.length;for(let tm=0;tm<N;tm++){st.masks++;let T=q.filter((_,i)=>tm>>i&1),H=hullbis(r,D,T);if(!hbpasses(H))continue;let bans=d=>{let b=0;for(let i=0;i<9;i++){let a=seq(8).map(j=>mod(i+j+1)).filter(j=>H[i][j]===6);for(let j=1;j+1<a.length;j++){if(a.slice(0,j).some(h=>!(d>>h&1))&&a.slice(j+1).some(h=>!(d>>h&1)))b|=1<<a[j];}}return b;};st.bis++;if(mode===0)continue;
let keep=new Map(), ps=fast(r,D,T,keep),cap=new Map();for(let [d,t] of ps)for(let s=t;;s=(s-1)&t){if(!((s|d)&bans(d))&&profilebis(H,d,s))cap.set(d,Math.max(cap.get(d)??-100,pc(s)));if(!s)break;}
let vp=dd.filter(({P,inner,block})=>!T.some(e=>block.f.has(key(...e)))&&T.length+inner+P.reduce((a,d)=>a+(cap.get(d)??-100),0)>=18);if(!vp.length)continue;st.simple++;st.joint+=vp.length;if(mode===1)continue;let shared={keep,ps,cache:new Map()};for(let {P,block} of vp){let dom=domain(r,D,T,P);if(!dom)continue;let keep2=new Map(),ps2=[];for(let i=0;i<8;i++){let d=P[i], ban=seq(9).reduce((z,h)=>z|((block.f.has(key(h,9+i))||dom.f.has(pairn(h,9+i)))?1<<h:0),0);for(let [dd,tt] of ps){if(dd!==d)continue;if(d&bans(d))continue;let t0=tt&~ban&~bans(d);
 for(let ts=t0;;ts=(ts-1)&t0){let k=d+'/'+ts;if(!keep2.has(k)){let list=keep.get(k).filter(([t,c])=>block.sg[i].every(([a,b])=>ars(t,c,a,b)<c)&&dom.sg[i].every(([a,b,s])=>Math.sign(c-ars(t,c,a,b))===s));if(list.length){keep2.set(k,list);ps2.push([d,ts]);}}if(!ts)break;}}}
let shared2={ps:ps2,keep:keep2,cache:new Map(),block,dom};strong=false;let res=coupled(r,D,T,P,shared2);if(res.found){pre++;strong=true;res=coupled(r,D,T,P,shared2);}if(res.found){console.log("SURVIVOR",k,JSON.stringify(P));st.pass++;if(!best)best={idx,k,D,T,P,res};}}}
total.dm++;for(let a of Object.keys(st))total[a]+=st[a];if(process.env.VERBOSE)console.log(k,st,pre);}
console.log(JSON.stringify({type:+process.argv[2],lo,hi,total,pre,terminalRows,best}));}
score();
