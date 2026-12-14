// Mathematical research batch 2578, exact checker v1.0.
// Retained old 1020 geometry: high-gap chambers, diagonal sums, ordered SSS.
// New: original-word states, connected cut boards, strict-hull marks, raw/retry ledger.
'use strict';const assert=(x)=>{if(!x)throw Error('source assertion')},seq=n=>Array.from({length:n},(_,i)=>i);
function highCells(R){let V=R-1;assert(V==2||V==3);let sum=(a,b)=>seq(V).map(j=>+(a>j)+ +(b>j)),forms=new Map();for(let i=0;i<R;i++)for(let j=0;j<=i;j++)for(let k=0;k<R;k++)for(let l=0;l<=k;l++){let v=sum(i,j).map((a,b)=>a-sum(k,l)[b]);if(!v.some(a=>a<0)||!v.some(a=>a>0))continue;if(v.find(a=>a)!=1)v=v.map(a=>-a);forms.set(v.join(','),v);}let F=[...forms.values()],basis=seq(V).map(i=>seq(V).map(j=>+(i==j))),dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],out=[];for(let z=0;z<1<<F.length;z++){let M=basis.concat(F.map((r,i)=>z>>i&1?r:r.map(a=>-a))),Rays=[];if(V==2){for(let [x,y] of M)Rays.push([y,-x],[-y,x]);}else for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let a=cross(M[i],M[j]);Rays.push(a,a.map(v=>-v));}Rays=Rays.filter(r=>r.some(a=>a)&&M.every(v=>dot(r,v)>=0));let r=seq(V).map(i=>Rays.reduce((s,a)=>s+a[i],0));if(M.every(v=>dot(v,r)>0))out.push(r);}return out;}
function hullPropEngine(h=14,R=3){let nn=h*(h-1)/2,id=Array.from({length:h},()=>Array(h).fill(-1)),jj=0;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)id[i][j]=id[j][i]=jj++;let Ge=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++){Ge.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][c],id[b][d],id[a][d],id[b][c]);}const Q=new Uint8Array(Ge),ofs=(a,b,c)=>a*100+b*10+c,cells=highCells(R).map(g=>{let l=[0];for(let k of g)l.push(l.at(-1)+k);let ld=new Uint8Array(1000).fill(10),us=new Uint8Array(1000);for(let a=1;a<=9;a++)for(let b=1;b<=9;b++)for(let c=1;c<=9;c++)for(let d=1;d<=9;d++){let m=Math.min(a,b),M=Math.max(a,b),p=Math.min(c,d),P=Math.max(c,d),ok=m>p||M>P,first=10-R;if(Math.min(m,p)>=first)ok=l[a-first]+l[b-first]>l[c-first]+l[d-first];if(ok){let x=ofs(b,c,d),y=ofs(a,b,d);if(ld[x]>a)ld[x]=a;if(us[y]<c)us[y]=c;}}return [ld,us];});
function raw(es,ub,cell,report=false,Li=null,Hi=null){let [ld,us]=cells[cell],L=Li?new Uint8Array(Li):new Uint8Array(nn).fill(1),H=Hi?new Uint8Array(Hi):new Uint8Array(nn).fill(ub);for(let [a,b,c] of es)L[id[a][b]]=H[id[a][b]]=c;let next=true,pass=0;while(next){next=false;pass++;for(let k=0;k<Q.length;k+=4){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],al=L[a],ah=H[a],bl=L[b],bh=H[b],cl=L[c],ch=H[c],dl=L[d],dh=H[d],i=ld[ofs(bh,cl,dl)],j=ld[ofs(ah,cl,dl)],u=us[ofs(ah,bh,dl)],v=us[ofs(ah,bh,cl)];if(i>ah||j>bh||u<cl||v<dl)return false;if(i>al){L[a]=i;next=true;}if(j>bl){L[b]=j;next=true;}if(u<ch){H[c]=u;next=true;}if(v<dh){H[d]=v;next=true;}}}return report?{L,H,pass}:true;}
return {id,nn,run(es,ub){for(let c=0;c<cells.length;c++)if(raw(es,ub,c))return true;return false;},raw,cells:cells.length};}

function rankCheck(n, masks, limit=1){
 const ord=(a,b)=>(b-a+n)%n,pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),pr=hullPropEngine(n,4);
 const sssRule=(()=>{let edges=pairs.map(([a,b])=>[a,b,pr.id[a][b]]);let side=(a,b,x)=>ord(a,x)<ord(a,b)?1:-1;return function sss(L,H){let g=Array.from({length:10},()=>[]);for(let [a,b,i] of edges)if(L[i]==H[i])g[L[i]].push([a,b]);let change=0;for(let group of g){for(let e=0;e<group.length;e++){let [a,b]=group[e],source=[];for(let x=0;x<n;x++)if(x!=a&&x!=b){let i=pr.id[a][x],j=pr.id[b][x];if(L[i]==H[i]&&L[j]==H[j])source.push([x,L[i],L[j],side(a,b,x)]);}if(!source.length)continue;for(let f=e;f<group.length;f++)for(let v=0;v<2;v++){let c=group[f][v],d=group[f][1-v],maps=[[],[]];for(let y=0;y<n;y++)if(y!=c&&y!=d){let j=pr.id[c][y],k=pr.id[d][y];if(L[j]!=H[j]||L[k]!=H[k])continue;let sy=side(c,d,y);for(let [x,s,t,sx] of source)if(L[j]==s&&L[k]==t)maps[+(sx==sy)].push([x,y]);}for(let M of maps)for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let [x,y]=M[i],[u,w]=M[j];if(x==u||y==w)return -1;let l=pr.id[x][u],r=pr.id[y][w],lo=Math.max(L[l],L[r]),hi=Math.min(H[l],H[r]);if(lo>hi)return -1;if(L[l]!=lo||H[l]!=hi||L[r]!=lo||H[r]!=hi){L[l]=L[r]=lo;H[l]=H[r]=hi;change++;}}}}}return change;};})();
 let nodes=0, seen=0,loops=0,opens=[],rejected={raw:0,sss:0,domains:0};
 for(const input of masks)for(let c=0;c<pr.cells;c++){
  const L=new Uint8Array(pr.nn).fill(1),H=new Uint8Array(pr.nn).fill(7);
  for(const [a,b]of input.diam)L[pr.id[a][b]]=H[pr.id[a][b]]=9;
  for(const [a,b]of input.unit)L[pr.id[a][b]]=H[pr.id[a][b]]=8;
  let local=0;
  function visit(A,B){
   if(local>=limit)return false;++local;
   while(true){
    ++loops;if(A.some((v,i)=>v>B[i])){rejected.domains++;return true;}
    const z=pr.raw([],0,c,true,A,B);if(!z){rejected.raw++;return true;}
    A=z.L;B=z.H;const si=sssRule(A,B);if(si<0){rejected.sss++;return true;}if(!si)break;
   }
   let k=-1;
   for(let i=0;i<pr.nn;i++)if(A[i]<B[i]&&(k<0||B[i]-A[i]<B[k]-A[k]||B[i]-A[i]===B[k]-A[k]&&A[i]>A[k]))k=i;
   if(k<0)return false;
   for(let r=A[k];r<=B[k];r++){const a=A.slice(),b=B.slice();a[k]=b[k]=r;if(!visit(a,b))return false;}
   return true;
  }
  const yes=visit(L,H);seen++;nodes+=local;if(!yes)opens.push({input,cell:c,local});
 }
 return {seen,nodes,loops,rejected,opens};
}

function sweepOneMultiedge(f,q) {
 const h=f+1, cnt=x=>((x&1)>0)+((x&2)>0)+((x&4)>0)+((x&8)>0), bits=(x,m)=>(x&m)===m;
 let states=[];let counter={},survive={},examples={},maxJS={},all=[];
 function inc(d,k){d[k]=(d[k]||0)+1;}
 const vf=(s)=>s.oc?-1:2-cnt(s.mk), vs=(s)=>s.oc?0:cnt(s.sl);
 const sc=s=>s.oc?cnt(s.ar)-3:vs(s)-vf(s);
 function ok_pair(x,y,t){
  if(!x.oc&&!y.oc){
   const a=vs(x),b=vs(y),dx=vf(x),dy=vf(y);
   if(a+b>=3&&(a===2&&dx<2||b===2&&dy<2))return 'triple';
   if(a===2&&dx===0&&dy<2||b===2&&dy===0&&dx<2)return 'FH';
   if(a===2&&dx===1&&dy===0||b===2&&dy===1&&dx===0)return 'HF';
   if(dx===0&&dy===0){
    if(a&&b)return 'TWO';
    if((f>=4||t>=4)&&(a||b))return 'FF';
   }
   if(b===1&&dy===0&&(x.sl&(~x.mk&3)))return 'LAST-left';
   if(a===1&&dx===0&&(y.sl&(~(((y.mk&1)<<1)|((y.mk&2)>>1))&3)))return 'LAST-right';
   return '';
  }
  if(x.oc&&y.oc){
   if(!bits(x.ar,12)||!bits(y.ar,3))return '';
   if(x.sn&x.ar&3||y.sn&(y.ar>>2)&3)return 'CC';
   return '';
  }
  const oc=x.oc?x:y,v=x.oc?y:x,near=x.oc?12:3, remote=x.oc?3:12, sel=vs(v),d=vf(v);
  if(!bits(oc.ar, near))return '';
  if(sel&&(d===0||d===1&&sel===2))return 'C-F/C-A2';
  if(sel===1&&d===1){
    const marked=x.oc?v.mk:((v.mk&1)<<1)|((v.mk&2)>>1);
    if(v.sl&marked)return 'C-A1';
  }
  if(sel===0&&d===0){
    if(x.oc?(oc.sn&oc.ar&3):(oc.sn&(oc.ar>>2)&3))return 'C-F0';
  }
  return '';
 }
 for(let t=3;t<=8;t++)for(let u=0;u<=3;u++){
  const a=2*f+t+1+u;if(t+u<4||a+2*q>17||t+2*u+2*f+q+3>20)continue;
  for(let mask=0;mask<1<<h;mask++){
   if(mask.toString(2).replaceAll('0','').length!==q)continue;
   const on=Array.from({length:h},(_,i)=>Boolean(mask>>i&1));
   const shores=[];
   function shore(left,a0){
    if(a0.length===2*q){shores.push(a0);return;}
    for(let s=1;s<=left-(2*q-a0.length-1);s++)shore(left-s,[...a0,s]);
   }
   shore(17-a,[]);
   for(const sh of shores){
    const c=sh.reduce((x,y)=>x+y,0), maxJ=20-a-c;
    const need=2+u;
    if(maxJ+q<need)continue;
    let j=0;
    const R=on.map((o,i)=>{
     if(o){
      const sn=(sh[j++]===1?1:0)+(sh[j++]===1?2:0);
      return Array.from({length:16},(_,k)=>({oc:true,sn,ar:k}));
     }
     return Array.from({length:16},(_,k)=>({oc:false,sl:k&3,mk:k>>2})).filter(s=>!((i===0||i===h-1)&&vs(s)===2&&vf(s)===0));
    });
    const tail=Array(h+1).fill(0);for(let k=h-1;k>=0;k--)tail[k]=tail[k+1]+(on[k]?1:2);
    function dfs(k,P,J,V){
     if(J>maxJ||V+tail[k]<need)return;
     if(k===h){
      inc(counter,'leaves');
      const ep=(s)=>vs(s)===1&&vf(s)===0;
      const fc=+ep(P[0])+ +ep(P[h-1]),termC=t===3?Math.min(fc,1):fc;
      if(V<2+Math.max(u,termC)){inc(counter,'terminal');return;}
      if(a+c===17&&J<=2){inc(counter,'H17');return;}
      const K=a+c+'|a'+a+'|c'+c+'|u'+u+'|t'+t+'|J'+J+'|S'+V;
      inc(survive,K);all.push({a,c,u,t,P,sh,mask,J,S:V});
      if(!(K in examples))examples[K]={a,c,u,t,P,sh,mask,J,S:V};
      const kk=a+c+'|a'+a+'|c'+c;maxJS[kk]=Math.max(maxJS[kk]||0,J);
      return;
     }
     for(const s of R[k]){
      let f0=k?ok_pair(P.at(-1),s,t):'';
      if(f0){inc(counter,f0);continue;}
      dfs(k+1,[...P,s],J+vs(s),V+sc(s));
     }
    }
    dfs(0,[],0,0);
   }
  }
 }
 return {f,q,counter,survive,examples,maxJS,all};
}
function markedGen(rows,targetF,targetQ,opt={}) {
 const out=new Map(),counts={};const inc=k=>counts[k]=(counts[k]||0)+1;
 const pair=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>a<b?`${a},${b}`:`${b},${a}`;
 function steps(r){
  const {a,c,f,t,P,sh,J}=r;if(r.u!==0||r.S!==2)throw Error('original saturation required');
  let x=0,y=0;const cells=[[x,y]],shape=[];
  for(let k=0;k<t-1;k++){if(k%2===0)++x;else ++y;cells.push([x,y]);shape.push(k%2===0?0:1);}
  for(let k=0;k<f;k++){cells.push([++x,++y]);shape.push(2);}
  const rlen=x+1,points=Array.from({length:a},(_,i)=>i);
  if(rlen+y+1!==a)throw Error('active count');
  const C=cells.map(e=>[e[0],rlen+e[1]]);
  const left=C[0],end=C.at(-1),M=[],G=[],opts={};
  for(let k=0;k<t-1;k++){
   const [U,V]=C[k];if(shape[k]===0)opts[U]=[V];else opts[V]=[U];
   if(k<t-2){const [N,S]=C[k+2];M.push(shape[k]===0?[U,S]:[N,V]);}
  }
  for(let k=0;k<=f;k++){
   const from=k===0?C[t-1]:k<f?C[t+k-1]:end;
   const to=k<f?C[t+k]:[left[1],left[0]];
   const [U,V]=from,[W,R]=to;opts[U]=[V,R];opts[V]=[U,W];G.push([U,V,W,R]);
  }
  if(Object.keys(opts).length!==a)throw Error('actual active gaps');
  const base=Object.fromEntries(points.map(k=>[k,[]])),arm=[],vac=[],boards=[],doubles=[];
  let id=a,sc=0;
  for(let k=0;k<=f;k++){
   const s=P[k],[U,V,W,R]=G[k];
   if(s.oc){
    const X=Array.from({length:sh[sc++]},()=>id++),Y=Array.from({length:sh[sc++]},()=>id++);base[U]=X;base[V]=Y;
    const ar=[[X[0],V],[Y[0],U],[X.at(-1),R],[Y.at(-1),W]];
    for(let i=0;i<4;i++)if((s.ar>>i)&1)arm.push(ar[i]);boards.push([X,Y]);
   }else{
    if(s.mk&1)vac.push([U,R]);if(s.mk&2)vac.push([V,W]);
    if(s.sl&1)doubles.push({gap:V,support:[U,W]});if(s.sl&2)doubles.push({gap:U,support:[V,R]});
   }
  }
  if(id!==a+c||doubles.length!==J)throw Error('cut/selected count');
  const cutSets=[];
  function bs(k,es){
   if(k===boards.length){cutSets.push(es);return;}
   const [X,Y]=boards[k];
   function step(i,j,ee){
    const e=[X[i],Y[j]];
    if(i===X.length-1&&j===Y.length-1){bs(k+1,[...es,...ee,e]);return;}
    if(i+1<X.length)step(i+1,j,[...ee,e]);
    if(j+1<Y.length)step(i,j+1,[...ee,e]);
   }
   step(0,0,[]);
  }
  bs(0,[]);return {diams:C,mbase:[...M,...arm,...vac],base,doubles,opts,cutSets,points};
 }
 function subsets(xs,k){const o=[];function rec(i,z){if(z.length===k){o.push(z);return;}for(let j=i;j<=xs.length-(k-z.length);j++)rec(j+1,[...z,xs[j]]);}rec(0,[]);return o;}
 function validate(dd,uu){
  const edges=[...dd,...uu],D=new Set(dd.map(([a,b])=>key(a,b)));
  for(let i=0;i<edges.length;i++)for(let j=0;j<i;j++){
   const e=edges[i],f=edges[j],z=[...e,...f].sort((a,b)=>a-b);if(new Set(z).size<4)continue;
   if((e[0]<f[0]&&f[0]<e[1])!==(e[0]<f[1]&&f[1]<e[1]))continue;
   const a=D.has(key(z[0],z[2])),b=D.has(key(z[1],z[3]));
   if(j<dd.length){if(!a||!b)return false;}
   else if(!a&&!b)return false;
  }
  return true;
 }
 function canon(H,D,U){
  let K=null;
  for(let r=0;r<H;r++)for(const sign of [1,-1]){
   const f=([x,y])=>key((r+sign*x+H)%H,(r+sign*y+H)%H);
   const T=D.map(f).sort().join(';')+'|'+U.map(f).sort().join(';');if(K===null||T<K)K=T;
  }
  return K;
 }
 for(const r of rows){
  if(r.f!==targetF||r.q!==targetQ)continue;
  const {a,c,J}=r,s=steps(r),single=20-a-c-J;
  if(single<0)throw Error('noncut site budget');
  for(let H=a+c;H<=17;H++){
   if(opt.H&&H!==opt.H)continue;const extra=H-a-c;
   for(let d=0;d<=J&&d<=extra;d++){
    if(extra-d>single)continue;
    for(const selected of subsets(s.doubles,d)){
     const copies=Object.fromEntries(s.points.map(k=>[k,s.base[k].slice()])),S=[];
     function place(j){
      if(j===extra){
       const order=s.points.flatMap(k=>[k,...copies[k]]),mp=Object.fromEntries(order.map((p,i)=>[p,i]));
       const conv=(e)=>pair(mp[e[0]],mp[e[1]]);
       const dd=s.diams.map(conv);
       for(const cuts of s.cutSets){
        inc('constructed');const us=[...s.mbase,...cuts,...S].map(conv);
        if(new Set(order).size!==H||new Set([...dd,...us].map(e=>e.join(','))).size!==dd.length+us.length)throw Error('fixed marks');
        if(!opt.noGeom&&!validate(dd,us)){inc('order gate');continue;}
        const k2=H+'|'+canon(H,dd,us);
        if(out.has(k2)){inc('dihedral duplicate');continue;}
        out.set(k2,{H,diam:dd,unit:us,f:r.f,q:r.q,a,c,t:r.t,J:r.J,jDouble:d});
       }
       return;
      }
      const id=a+c+j;
      function cast(gap,support){
       const old=copies[gap];for(let k=0;k<=old.length;k++){
        copies[gap]=[...old.slice(0,k),id,...old.slice(k)];for(const z of support)S.push([id,z]);
        place(j+1);for(const z of support)S.pop();
       }
       copies[gap]=old;
      }
      if(j<d)cast(selected[j].gap,selected[j].support);
      else for(const gap of s.points)for(const support of s.opts[gap])cast(gap,[support]);
     }
     place(0);
    }
   }
  }
 }
 return {counts,masks:[...out.values()]};
}

if (typeof process!=='undefined' && process.argv.includes('--version')){
 console.log('2578 twenty-site weak one-multiedge exact checker v1.0');
 process.exit(0);
}
assert(500n*2629n**2n<553n*2500n**2n);
assert(4735n*1250n<1129n*5258n);
assert(2500n*31250n<29729n*2629n);
assert(5129n*20000n<19559n*5258n);
assert(793n*7n>500n*11n);
const expectedState={
 '3,1':[0,800,800,0], '3,2':[842,1838,888,108], '3,3':[0,40,0,40],
 '4,1':[160,1664,1504,0], '4,2':[88,228,136,4], '5,1':[0,16,16,0]
};
const states=[];
for(const [f,q] of [[3,1],[3,2],[3,3],[4,1],[4,2],[5,1]]){
 const w=sweepOneMultiedge(f,q),n=w.counter;
 const chk=[w.all.length,n.leaves||0,n.terminal||0,n.H17||0];
 assert(JSON.stringify(chk)===JSON.stringify(expectedState[[f,q]]));
 console.log(JSON.stringify({stage:'word',f,q,rawFirstReject:n,markedCandidates:w.all.length}));
 states.push(...w.all.map(row=>({...row,f,q})));
}
const roots={
 '3,2,15':[41,222,184,4],'3,2,16':[1097,10156,814,0],'3,2,17':[7903,78929,101,0],
 '4,1,15':[12,69,50,1],'4,1,16':[272,2551,169,0],'4,1,17':[1176,11737,23,0],
 '4,2,17':[34,335,5,0]
};
const retries={'3,2,15':[3,30,508,511,6,263], '4,1,15':[1,10,126,128,2,66]};
const counts={
 '3,2':{'constructed':39465,'order gate':16096,'dihedral duplicate':14328},
 '4,1':{'constructed':5696,'dihedral duplicate':3340,'order gate':896},
 '4,2':{'constructed':88,'dihedral duplicate':54}
};
for(const [f,q] of [[3,2],[4,1],[4,2]]){
 const hull=markedGen(states,f,q);
 assert(JSON.stringify(hull.counts)===JSON.stringify(counts[[f,q]]));
 console.log(JSON.stringify({stage:'hull',f,q,construction:hull.counts}));
 for(let H=15;H<=17;H++){
  const masks=hull.masks.filter(z=>z.H===H),ex=roots[[f,q,H]],rkey=retries[[f,q,H]];
  if(!ex){assert(!masks.length);continue;}
  const out=rankCheck(H,masks,1);
  const check=[masks.length,out.rejected.raw,out.rejected.sss,out.opens.length];
  assert(JSON.stringify(check)===JSON.stringify(ex));
  assert(out.nodes===out.seen && out.seen===10*masks.length);
  const {seen,nodes,loops,rejected}=out;
  console.log(JSON.stringify({stage:'root',f,q,H,masks:masks.length,seen,nodes,loops,rejected,opens:out.opens.length}));
  if(!out.opens.length){assert(!rkey);continue;}
  const unique=new Map();for(const r of out.opens)unique.set(JSON.stringify(r.input),r.input);
  const test=rankCheck(H,[...unique.values()],20000);
  assert(!test.opens.length);
  assert(JSON.stringify([unique.size,test.seen,test.nodes,test.loops,test.rejected.raw,test.rejected.sss])===JSON.stringify(rkey));
  console.log(JSON.stringify({stage:'retry',f,q,H,distinctMasks:unique.size,rootChambers:out.opens.map(r=>r.cell),chambers:test.seen,nodes:test.nodes,loops:test.loops,rejected:test.rejected,opens:test.opens.length}));
 }
}
console.log('PASS every required fixed-mark hull: no circle, cap-descent, population cutoff, or budget exit.');
