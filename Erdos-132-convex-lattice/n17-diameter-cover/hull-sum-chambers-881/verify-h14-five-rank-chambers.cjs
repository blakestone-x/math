'use strict';const assert=require('node:assert/strict');const n=14,m=9,N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=5), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
const ids=new Map(edges.map((e,i)=>[key(...e),i])),bit=i=>1n<<BigInt(i),bits=edges.map((_,i)=>bit(i)),mc=(e,f)=>!dis(e,f)||cross(e,f),di=seq(2*n).map(a=>edges.map(([x,y])=>ids.get(key(mod(a+(a<n?x:-x)),mod(a+(a<n?y:-y))))));
function types(){let all=0,cyc=0,uniq=new Map(),limited=0,short=seq(n).map(i=>ids.get(key(i,mod(i+5)))),other=seq(edges.length).filter(i=>!short.includes(i));
function put(used){all++;let p=seq(n),f=i=>p[i]==i?i:f(p[i]),act=new Set(),bad=false;for(let i of used){let [a,b]=edges[i];act.add(a);act.add(b);if(f(a)==f(b))bad=true;p[f(a)]=f(b);}if(bad){cyc++;return;}
let canon=di.reduce((q,row)=>{let z=used.reduce((c,k)=>c|bits[row[k]],0n);return z<q?z:q;},(1n<<BigInt(edges.length))-1n);
if(!uniq.has(canon))uniq.set(canon,{k:act.size-m,U:edges.filter((_,i)=>canon&bits[i]),labels:0});uniq.get(canon).labels++;}
for(let j=0;j<(1<<n);j++){let S=new Set();for(let i=0;i<n;i++)if(j>>i&1){S.add(short[i]);S.add(ids.get(key(i,mod(i+6))));S.add(ids.get(key(mod(i-1),mod(i+5))));}let used=[...S];if(used.length>m||!used.every(i=>used.every(j=>mc(edges[i],edges[j]))))continue;let pool=other.filter(i=>!S.has(i)&&used.every(j=>mc(edges[i],edges[j])));function rec(q,sel){if(sel.length==m){put(sel);return;}for(let i=0;sel.length+q.length-i>=m;i++)rec(q.slice(i+1).filter(j=>mc(edges[q[i]],edges[j])),[...sel,q[i]]);}rec(pool,used);}
return {all,cyc,rows:[...uniq.values()]};}
function nbs(r){return seq(n).map(a=>r.U.reduce((z,e)=>e.includes(a)?z|(1<<(e[0]+e[1]-a)):z,0));}
function runs(mask){let rr=[];for(let i=0;i<n;i++)if((mask>>i&1)&&!(mask>>mod(i-1)&1)){let x=i,k=[];while(mask>>x&1){k.push(x);x=mod(x+1);}rr.push(k);}return rr;}
function profiles(r){let N=nbs(r),active=seq(n).filter(a=>N[a]),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?1:-1,cones={};for(let a of active){let v=r.U.filter(e=>!e.includes(a)).map(e=>e.map(x=>ord(a,x)).sort((a,b)=>a-b));let lo=Math.max(1,...v.map(p=>p[0])),hi=Math.min(n-1,...v.map(p=>p[1]));let wedge=[a,...seq(Math.max(0,hi-lo+1)).map(j=>mod(a+lo+j))];if(lo>hi){cones[a]=[];continue;}
cones[a]=runs(N[a]).map(run=>{let p=mod(run[0]-1),q=mod(run.at(-1)+1),ear=[p,...run,q];return pairs.map(([i,j])=>{let m=7;for(let vs of [ear,wedge]){let s=vs.map(k=>sign(i,j,k)),v=(s.includes(-1)?1:0)|(s.includes(1)?4:0);if(v==5||s.filter(x=>x==0).length>=2)v|=2;m&=v;}if(key(i,j)==key(p,q))m&=sign(i,j,run[0])==1?4:1;return m;});});}
let masks=new Set();function go(i,marks,sigs){if(i==active.length){masks.add(marks);return;}go(i+1,marks,sigs);let a=active[i],next=marks|(1<<a);if(N.some(z=>pc(z&next)>2))return;for(let row of cones[a]){let common=row.map((v,j)=>v&sigs[j]);if(common.every(v=>v))go(i+1,next,common);}}go(0,0,pairs.map(()=>7));return [...masks];}
function im(r,k){let U=r.U;function go(st,j){if(st.length==k)return true;for(;j<U.length;j++){let e=U[j];if(st.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...st,e],j+1))return true;}return false;}return go([],0);}
function dprofiles(r){if(dprofMemo.has(r))return dprofMemo.get(r);let nbsA=nbs(r),has=im(r,2),rows=profiles(r);const ans=rows.filter(s=>{if(pc(s)!=2||!has)return true;let [a,b]=seq(n).filter(i=>s>>i&1),common=nbsA[a]&nbsA[b];if(!common)return true;let P=seq(n).find(i=>common>>i&1),v=seq(n).map(i=>mod(i+P+1)).filter(i=>nbsA[P]>>i&1);return (v[0]==a||v[0]==b)&&(v.at(-1)==a||v.at(-1)==b);});dprofMemo.set(r,ans);return ans;}
function capD(r,min){let U=r.U,er=new Set(U.map(e=>key(...e))),unit=(a,b)=>er.has(key(a,b)),N=nbs(r);
let candidates=pairs.filter(e=>!unit(...e)&&U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(g=>unit(...g))));let dset=new Set(candidates.map(e=>key(...e))),forced=new Set();for(let e of U)for(let [a,b] of [e,[...e].reverse()]){let s=ord(a,b);for(let i=0;i<=s;i++)for(let j=i+1;j<=s;j++){if(i==0&&j==s)continue;let x=mod(a+i),y=mod(a+j);if(j-i>8||j-i==8&&!unit(x,y))return [];if(j-i>=7&&!unit(x,y))forced.add(key(x,y));}}
for(let e of candidates)if(!N[e[0]]&&!N[e[1]]&&Math.min(ord(...e),ord(e[1],e[0]))<6)dset.delete(key(...e));
if([...forced].some(s=>!dset.has(s)))return [];
let q=candidates.filter(e=>dset.has(key(...e)));if(q.length>=30)throw 'd-limit '+q.length;
let forb=new Set(),F=(e,f)=>[key(...e),key(...f)].sort().join('/'),tip=(a,b,op)=>seq(n).some(x=>ord(a,x)>0&&ord(a,x)<ord(a,b)&&op.every(y=>!unit(x,y)));for(let i=0;i<U.length;i++)for(let j=0;j<i;j++){if(!dis(U[i],U[j]))continue;let [a,b,c,d]=[...U[i],...U[j]].sort((a,b)=>a-b);if(tip(a,b,[c,d])&&tip(c,d,[a,b]))forb.add(F([a,d],[b,c]));if(tip(b,c,[a,d])&&tip(d,a,[b,c]))forb.add(F([a,b],[c,d]));}
let cf=(e,f)=>dis(e,f)&&!cross(e,f)&&!diag(e,f).some(g=>unit(...g))||forb.has(F(e,f));
let M=q.reduce((x,e,i)=>x|(forced.has(key(...e))?1<<i:0),0),conf=q.map(e=>q.reduce((x,f,i)=>x|(cf(e,f)?1<<i:0),0)),need=q.map(e=>{if(N[e[0]]||N[e[1]])return 0;let [a,b]=e;if(ord(a,b)<ord(b,a))[a,b]=[b,a];let span=ord(a,b),r=0;if(span!=8)return 0;for(let f of [[a,mod(b-1)],[mod(a+1),b]]){let i=q.findIndex(x=>key(...x)==key(...f));if(i<0)return -1;r|=1<<i;}return r;});
let active=(1<<q.length)-1;for(let i=0;i<q.length;i++)if(M>>i&1){if(conf[i]&M)return[];active&=~conf[i];}
let out=[];function walk(p,s){if(pc(p)+pc(s)<min)return;if(!p){if(q.some((_,i)=>s>>i&1&&(need[i]<0||(need[i]&s)!=need[i])))return;out.push(s);return;}let b=p&-p,j=31-Math.clz32(b);walk((p^b)&~conf[j],s|b);walk(p^b,s);}walk(active&~M,M);return [q,out];}
function hull14(r){let p=dprofiles(r),doubles=p.filter(x=>pc(x)==2),has=im(r,2),bound=has?3+Math.min(3,doubles.length):3*Math.max(...p.map(pc));let z=capD(r,18-bound);return {bound,q:z[0]||[],ds:z[1]||[]};}

const dprofMemo=new WeakMap();
function highCells(R){if(R===5)return rankFiveCells();let V=R-1;assert(V==2||V==3);let sum=(a,b)=>seq(V).map(j=>+(a>j)+ +(b>j)),forms=new Map();for(let i=0;i<R;i++)for(let j=0;j<=i;j++)for(let k=0;k<R;k++)for(let l=0;l<=k;l++){let v=sum(i,j).map((a,b)=>a-sum(k,l)[b]);if(!v.some(a=>a<0)||!v.some(a=>a>0))continue;if(v.find(a=>a)!=1)v=v.map(a=>-a);forms.set(v.join(','),v);}let F=[...forms.values()],basis=seq(V).map(i=>seq(V).map(j=>+(i==j))),dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],out=[];for(let z=0;z<1<<F.length;z++){let M=basis.concat(F.map((r,i)=>z>>i&1?r:r.map(a=>-a))),Rays=[];if(V==2){for(let [x,y] of M)Rays.push([y,-x],[-y,x]);}else for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){let a=cross(M[i],M[j]);Rays.push(a,a.map(v=>-v));}Rays=Rays.filter(r=>r.some(a=>a)&&M.every(v=>dot(r,v)>=0));let r=seq(V).map(i=>Rays.reduce((s,a)=>s+a[i],0));if(M.every(v=>dot(v,r)>0))out.push(r);}return out;}

function rankFiveCells(){
  const R=5,V=4,seq=n=>Array.from({length:n},(_,i)=>i),F=[],seen=new Set();
  function sums(i,j){return seq(V).map(k=>+(i>k)+ +(j>k));}
  const S=[];for(let i=0;i<R;i++)for(let j=0;j<=i;j++)S.push(sums(i,j));
  for(let i=0;i<S.length;i++)for(let j=0;j<i;j++){
    let v=S[i].map((a,k)=>a-S[j][k]);
    if(!v.some(x=>x<0)||!v.some(x=>x>0))continue;
    if(v.find(x=>x)<0)v=v.map(x=>-x);
    const key=v.join(',');if(!seen.has(key)){seen.add(key);F.push(v);}
  }
  assert.equal(F.length,15);
  const B=seq(V).map(i=>seq(V).map(j=>+(i===j))),N=B.concat(F);
  function det3(a,b,c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
  const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a),Rays=new Map();
  for(let i=0;i<N.length;i++)for(let j=0;j<i;j++)for(let k=0;k<j;k++){
    let ray=seq(V).map(c=>(c%2?-1:1)*det3(...[i,j,k].map(t=>N[t].filter((_,l)=>c!==l))));
    if(!ray.some(x=>x)||ray.some(x=>x<0)&&ray.some(x=>x>0))continue;
    if(ray.some(x=>x<0))ray=ray.map(x=>-x);
    let d=ray.reduce(gcd,0);ray=ray.map(x=>x/d);Rays.set(ray.join(','),ray);
  }
  const dots=(a,b)=>a.reduce((s,x,k)=>s+x*b[k],0),cap=1<<F.length,U=cap-1;
  const sum=new Int32Array(cap*V);
  for(const ray of Rays.values()){
    let z=0,p=0;for(let i=0;i<F.length;i++){const q=dots(ray,F[i]);if(!q)z|=1<<i;else if(q>0)p|=1<<i;}
    for(let t=z;;t=(t-1)&z){for(let k=0;k<V;k++)sum[(t|p)*V+k]+=ray[k];if(!t)break;}
  }
  const out=[];
  for(let s=0;s<cap;s++){
    const a=[...sum.slice(s*V,(s+1)*V)];
    if(a.every(x=>x>0)&&F.every((r,i)=>(s>>i&1?1:-1)*dots(a,r)>0))out.push(a);
  }
  return out;
}
function hullPropEngine(h=14,R=3){let nn=h*(h-1)/2,id=Array.from({length:h},()=>Array(h).fill(-1)),jj=0;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)id[i][j]=id[j][i]=jj++;let Ge=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)for(let c=b+1;c<h;c++)for(let d=c+1;d<h;d++){Ge.push(id[a][c],id[b][d],id[a][b],id[c][d],id[a][c],id[b][d],id[a][d],id[b][c]);}const Q=new Uint8Array(Ge),ofs=(a,b,c)=>a*81+b*9+c,cells=highCells(R).map(g=>{let l=[0];for(let k of g)l.push(l.at(-1)+k);let ld=new Uint8Array(729).fill(9),us=new Uint8Array(729);for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let c=1;c<=8;c++)for(let d=1;d<=8;d++){let m=Math.min(a,b),M=Math.max(a,b),p=Math.min(c,d),P=Math.max(c,d),ok=m>p||M>P,first=9-R;if(Math.min(m,p)>=first)ok=l[a-first]+l[b-first]>l[c-first]+l[d-first];if(ok){let x=ofs(b,c,d),y=ofs(a,b,d);if(ld[x]>a)ld[x]=a;if(us[y]<c)us[y]=c;}}return [ld,us];});
function raw(es,ub,cell,report=false){let [ld,us]=cells[cell],L=new Uint8Array(nn).fill(1),H=new Uint8Array(nn).fill(ub);for(let [a,b,c] of es)L[id[a][b]]=H[id[a][b]]=c;let next=true,pass=0;while(next){next=false;pass++;for(let k=0;k<Q.length;k+=4){let a=Q[k],b=Q[k+1],c=Q[k+2],d=Q[k+3],al=L[a],ah=H[a],bl=L[b],bh=H[b],cl=L[c],ch=H[c],dl=L[d],dh=H[d],i=ld[ofs(bh,cl,dl)],j=ld[ofs(ah,cl,dl)],u=us[ofs(ah,bh,dl)],v=us[ofs(ah,bh,cl)];if(i>ah||j>bh||u<cl||v<dl)return false;if(i>al){L[a]=i;next=true;}if(j>bl){L[b]=j;next=true;}if(u<ch){H[c]=u;next=true;}if(v<dh){H[d]=v;next=true;}}}return report?{L:[...L],H:[...H],pass}:true;}
return {run(es,ub){for(let c=0;c<cells.length;c++)if(raw(es,ub,c))return true;return false;},raw,cells:cells.length};}
const a=hullPropEngine(14,3), b=hullPropEngine(14,4), c=hullPropEngine(14,5);
assert.equal(a.cells,2);assert.equal(b.cells,10);assert.equal(c.cells,114);
console.log('rank-sum chamber counts',a.cells,b.cells,c.cells);
let h={};
for(let r of types().rows){
  let v=h[r.k]??=[0,0,0,0,0],U=r.U.map(e=>[...e,8]),z=hull14(r),some=false;
  for(let q of z.ds){
    let D=z.q.filter((_,i)=>q>>i&1),es=U.concat(D.map(e=>[...e,7]));v[0]++;
    if(!a.run(es,6))continue;v[1]++;
    if(!b.run(es,6))continue;v[2]++;
    if(!c.run(es,6))continue;v[3]++;some=true;
  }
  if(some)v[4]++;
}
assert.deepEqual(h,{"1":[7568,2338,2011,1965,100],"2":[24370,10568,10436,10425,609],"3":[12876,8810,8809,8809,783],"4":[1232,1121,1121,1121,255],"5":[24,24,24,24,11]});
console.log('h14 k: initial d marks, top3 admitted, top4 admitted, top5 admitted, remaining forest types',JSON.stringify(h));
