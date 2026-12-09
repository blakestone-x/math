"use strict";
const check=(()=>{
"use strict";
// a,b,D,n1,...,nk coefficients; normalize a=1 after projection.
const A=[0,1,2,3], UNIT=4, novel=k=>Array.from({length:k},(_,i)=>5+i), G=[[1,0],[0,1],[1,0]], OFF=[[0,0],[1,0],[1,1],[2,1]];
const comb=(xs,n)=>n===0?[[]]:xs.length<n?[]:comb(xs.slice(1),n-1).map(y=>[xs[0],...y]).concat(comb(xs.slice(1),n));
function safe(x){if(!Number.isSafeInteger(x))throw Error("unsafe profile integer");return x;}
const add=(x,y)=>x.map((v,i)=>safe(v+y[i])), mul=(x,c)=>x.map(v=>safe(v*c)), sub=(x,y)=>add(x,mul(y,-1)), ex=(x,n)=>x.concat(Array(n-x.length).fill(0));
const unit=(n,i)=>Array.from({length:n},(_,j)=>+(i===j));
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
function compress(E){return [...new Map(E.map(v=>{let g=v.reduce(gcd,0);if(g)v=mul(v,1/g);return [v.join(","),v]})).values()];}
function eliminate(E,j){
 const lo=E.filter(v=>v[j]>0), hi=E.filter(v=>v[j]<0), eq=E.filter(v=>!v[j]), cut=v=>v.slice(0,j).concat(v.slice(j+1));
 for(const l of lo)for(const h of hi){const t=add(mul(h,l[j]),mul(l,-h[j]));if(!t.every(Number.isSafeInteger))throw "unsafe";eq.push(t);}
 return compress(eq.map(cut));
}
const LESS=(a,b)=>safe(a[0]*b[1])<safe(a[1]*b[0]), key=(x)=>x.join("/");
function rat(x,y){if(y<0)return rat(-x,-y);const g=gcd(x,y);return [x/g,y/g];}
function phase(E,W){
 let lo=[0,1],hi=[1,1], v=null;
 for(const [x,y] of E){
  if(!y&&x<=0)return;
  if(y>0){const t=rat(-x,y);if(LESS(lo,t))lo=t;}
  if(y<0){const t=rat(-x,y);if(LESS(t,hi))hi=t;}
  if(!LESS(lo,hi))return;
 }
 for(const [x,y] of W){
  if(!y){if(x)return;continue;}
  const t=rat(-x,y);
  if(!LESS(lo,t)||!LESS(t,hi)||v&&key(v)!==key(t))return;
  v=t;
 }
 return v ? "="+key(v) : "(" +key(lo)+","+key(hi)+")";
}
function tags(k){
 const len=3+k, T=[[0,1],[1,0],[1,1],[2,1]].map(t=>ex(t,len));
 T.push(unit(len,2)); for(let j=0;j<k;j++)T.push(unit(len,3+j));
 return T;
}
function lists(O){return [...comb(O,4),...comb(O,3).map(x=>x.concat(UNIT))];}
function span(L,c,d){return sub(OFF[L.indexOf(d)],OFF[L.indexOf(c)]);}
function check(k){
 const out=[], counts={};
 const T=tags(k), N=novel(k), n=3+k;
 for(const inds of comb(Array.from({length:4+k},(_,i)=>i),k)){
  let a=0,b=0;
  const O=Array.from({length:4+k},(_,i)=>inds.includes(i)?N[b++]:A[a++]), ord=O.concat(UNIT), idx=x=>ord.indexOf(x);
  const vec=x=>ex(x,n);
  const base=[vec([1,0]),vec([0,1]),vec([1,-1]),T[ord[0]],...ord.slice(1).map((t,j)=>sub(T[t],T[ord[j]]))];
  const L=lists(O);
  function con(P){return G.map((g,i)=>sub(vec(g),sub(T[P[i+1]],T[P[i]])));}
  const PL=L.map(P=>[P,con(P)]).filter(([P,W])=>{
   let E=base.concat(W);for(let j=n-1;j>=2;j--)E=eliminate(E,j);
   return phase(E,[]);
  });
  for(let i=0;i<PL.length;i++)for(let j=i;j<PL.length;j++){
   const [P,X]=PL[i],[Q,Y]=PL[j];
   if(N.some(t=>!P.includes(t)&&!Q.includes(t)))continue;
   const cp=+(P[3]===UNIT),cq=+(Q[3]===UNIT), ct=cp+cq;
   const C=base.concat(X,Y);

   let E=C;for(let d=n-1;d>=2;d--)E=eliminate(E,d);
   if(!phase(E,[]))continue;
   (counts[ct]??=[0,0,0,0,0])[0]++;
   const shared=P.filter(x=>Q.includes(x));
   const W=comb(shared,2).map(([c,d])=>sub(span(P,c,d),span(Q,c,d)));
   const Bs=[];
   for(const sg of [-1,0,1]){
    // sg = sign(r_P-r_Q); smaller radius has longer angular inverse spans.
    const V=sg?E.concat(W.map(w=>mul(w,-sg))):E;
    const res=phase(V,sg?[]:W);
    if(!res)continue;
    if(!sg && P.some((v,l)=>v===Q[l]) && P.some((v,l)=>v!==Q[l]))continue;
    // A strictly ordered curve compares all common offsets by the inverse derivative.
    let impossible=false;
    function dominate(M,N,except){
     for(let i=0;i<4;i++)for(let j=0;j<=i;j++)if(!(i===j&&i===except)&&idx(M[i])<=idx(N[j]))impossible=true;
    }
    function radius(M,N,strict){
     if(idx(M[3])>idx(N[3]))dominate(M,N,-1);
     if(idx(M[0])<idx(N[0]))dominate(N,M,-1);
     if(strict&&M[3]===N[3])dominate(M,N,3);
     if(strict&&M[0]===N[0])dominate(N,M,0);
    }
    if(sg<=0)radius(P,Q,sg<0);
    if(sg>=0)radius(Q,P,sg>0);
    if(impossible)continue;
    counts[ct][sg+2]++;
    Bs.push([sg,res]);
   }
   if(Bs.length){counts[ct][4]++;out.push({order:ord,P,Q,Bs});}
  }
 }
 return {counts,out};
}

return check;
})();

const S=1n<<55n;
const Dn=(p,q)=>{if(q<0n)return Dn(-p,-q);return p>=0n?p/q:-((-p+q-1n)/q);},
 Up=(p,q)=>-Dn(-p,q);
const K=i=>[BigInt(i)*S,BigInt(i)*S], add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=(...a)=>a.reduce((x,y)=>x<y?x:y), max=(...a)=>a.reduce((x,y)=>x>y?x:y);
const abs=a=>a[0]>=0n?a:a[1]<=0n?neg(a):[0n,max(-a[0],a[1])];
const mul=(a,b)=>{let q=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [Dn(min(...q),S),Up(max(...q),S)];};
const times=(a,n)=>mul(a,K(n));
const sq=a=>{const b=abs(a);return [Dn(b[0]**2n,S),Up(b[1]**2n,S)];};
const div=(a,b)=>{if(b[0]<=0n&&b[1]>=0n)throw "zero division";
 const as=[a[0],a[1]],bs=[b[0],b[1]];
 return [min(...as.flatMap(x=>bs.map(y=>Dn(x*S,y)))),max(...as.flatMap(x=>bs.map(y=>Up(x*S,y))))];};
function isqrt(a){if(a<0n)throw "negative isqrt";if(a<=1n)return a;let x=1n<<BigInt((a.toString(2).length+1)>>1);
 while(true){let y=(x+a/x)>>1n;if(y>=x)return x;x=y;}}
const sqrt=a=>a[1]<0n?null:[isqrt(max(a[0],0n)*S),isqrt(a[1]*S)+1n];
const con=(a,b)=>[max(a[0],b[0]),min(a[1],b[1])], meets=(a,b)=>a[0]<=b[1]&&b[0]<=a[1], zero=a=>a[0]<=0n&&a[1]>=0n;
const ratI=(p,q)=>[Dn(BigInt(p)*S,BigInt(q)),Up(BigInt(p)*S,BigInt(q))];
const hull=(a,b)=>[min(a[0],b[0]),max(a[1],b[1])];
const inside=(a,b)=>a[0]>=b[0]&&a[1]<=b[1], pos=a=>a[1]>0n;
const SIN=z=>div(times(z,2),add(K(1),sq(z))), COS=z=>div(sub(K(1),sq(z)),add(K(1),sq(z)));
const ds=(P,Q)=>add(sq(sub(P[0],Q[0])),sq(sub(P[1],Q[1])));
function shape(u,v,j){
 const uc=sq(u),vc=sq(v);
 if(!pos(sub(mul(u,sub(K(1),times(vc,3))),sub(times(v,3),mul(v,vc)))))return;
 const T=SIN(u),C=COS(u),s=SIN(v),c=COS(v);
 if(T[0]*2n>=S)return;
 const b=times(sq(s),4),a=times(sub(K(1),add(mul(C,c),mul(T,s))),2),
      g=times(sub(K(1),sub(mul(C,c),mul(T,s))),2),d=times(sq(T),4);
 const anchors=[[K(0),K(0)],[C,neg(T)],[c,neg(s)],[c,s],[C,T]];
 if(j>0){
  const f=j===1?a:g;
  if(!meets(f,sub(K(1),times(T,2))))return;
  let w=sqrt(sub(K(1),sq(add(ratI(1,2),T))));
  if(!w)return;
  const h=sub(C,w), P=[h,ratI(-1,2)], Q=[h,ratI(1,2)];
  const p1=ds(P,anchors[2]),p2=ds(P,anchors[3]);
  if(j===1&&!meets(p1,g)||j===2&&!meets(p2,d))return;
  return {ref:anchors.concat([P,Q]),pal:[b,a,g,d,K(1),j===1?p2:p1]};
 }
 function at(r,side){
  const y=div(sub(K(1),r),times(T,4)), w=sqrt(sub(r,sq(sub(y,T))));
  if(!w)return;
  return [sub(C,w),times(y,side)];
 }
 const P=at(a,-1),Q=at(g,1);
 if(!P||!Q||!meets(ds(P,Q),K(1)))return;
 const p1=ds(P,anchors[2]),p2=ds(P,anchors[3]),q1=ds(Q,anchors[3]),q2=ds(Q,anchors[2]);
 if(!meets(p1,g)||!meets(q2,d)||!meets(p2,q1))return;
 return {ref:anchors.concat([P,Q])};
}
const SCALE=100000000n;
function band(u,v,w=20n){
 const box=x=>[Dn((x-w)*S,SCALE),Up((x+w)*S,SCALE)];
 return [box(u),box(v)];
}
const DBOX=[null,band(23376483n,6054170n),band(20325834n,3578818n)];
function bound(j){
 const B=DBOX[j],root=[[S/8n,S*9n/32n],[0n,S/8n]];
 let tests=0,found=0,depth=0,actual=null;
 const todo=[[...root,0]];
 while(todo.length){
  const [u,v,d]=todo.pop();tests++;depth=Math.max(depth,d);
  if(!shape(u,v,j))continue;
  if(B&&inside(u,B[0])&&inside(v,B[1])){found++;actual=actual?[hull(actual[0],u),hull(actual[1],v)]:[u,v];continue;}
  if(d===70)throw ["unresolved",j,u.map(String),v.map(String)];
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,d+1],[[m,u[1]],v,d+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],d+1],[u,[m,v[1]],d+1]);}
 }
 return {j,tests,found,depth,actual};
}
function num(a){return a.map(x=>Number(x)/Number(S));}

const plus=(x,y)=>x.map((v,i)=>add(v,y[i])),minus=(x,y)=>x.map((v,i)=>sub(v,y[i])),vscale=(x,l)=>x.map(v=>mul(v,l)),
 dot=(x,y)=>add(mul(x[0],y[0]),mul(x[1],y[1])), area=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const bis=(p,q)=>[vscale(minus(q,p),K(2)),sub(dot(q,q),dot(p,p))];
function lc([N,B],p,r){
 const rr=dot(N,N),t=div(sub(B,dot(N,p)),rr), f=plus(p,vscale(N,t)),
 h=sqrt(sub(div(r,rr),sq(t)));
 if(!h)return [];
 const v=vscale([neg(N[1]),N[0]],h);
 return [plus(f,v),minus(f,v)];
}
function ll([a,b],[c,d]){
 const det=area(a,c);
 if(zero(det))throw "unresolved triangle determinant";
 return [div(sub(mul(b,c[1]),mul(a[1],d)),det),div(sub(mul(a[0],d),mul(b,c[0])),det)];
}
const shrink=(r,w)=>[r[0]-w[1],r[1]+w[1]];
const E=ratI(1,1000), E2=sq(E), GAP=ratI(1,250);
const QBOX=[[],[[503679,0],[286390,0]],[[608052,-489780],[608052,489780],[501282,0]]].map(L=>L.map(p=>p.map(x=>shrink(ratI(x,1000000),E))));
function inspect(j,R){
 const {ref,pal}=shape(...R,j), F=ref.map((p,i)=>ref.map((q,k)=>i===k?K(0):ds(p,q)));
 const bands=pal.map(r=>shrink(r,GAP));
 if(bands.some((u,i)=>bands.slice(i+1).some(v=>meets(u,v)))||bands.some(u=>u[0]<=E2[1]))throw "overlapping palette bands";
 // Every actual nonradial reference distance belongs to its one assigned base label; radial may be a seventh label in the novel band.
 if([F[0][5],F[0][6]].some(r=>!inside(r,bands[5])))throw "radial band";
 for(let i=0;i<7;i++){
  const B=F[i].map(r=>bands.findIndex(v=>inside(r,v))).filter(l=>l>=0);
  if(B.length!==6||bands.some((v,k)=>B.filter(l=>l===k).length>4))throw "reference band degree";
 }
 // Upper interval widths small enough that perturbing a point by E leaves every long reference incidence in its original band
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++){
  const z=F[i][k],I=BAND(z);
  if(!inside(shrink(z,times(E,2)),I))throw "near band margin";
 }
 function BAND(z){return bands.find(v=>inside(z,v));}
 let alt=0;
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++)for(let l=k+1;l<7;l++){
  const ar=sq(area(minus(ref[k],ref[i]),minus(ref[l],ref[i])));
  if(ar[0]<=max(...[F[i][k],F[i][l],F[k][l]].map(q=>mul(q,E2)[1])))throw "small reference altitude";
  alt++;
 }
 const ret=[0,0,0],cnt=[0,0,0], hits=QBOX[j].map(()=>0), refhits=Array(7).fill(0);
 function packing(x){
  x.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let n=0,right=-1n;
  for(const a of x)if(a[0]>right){right=a[1];n++;}return n;
 }
 function test(p,c){
  cnt[c]++;
  const d=ref.map(q=>ds(p,q));
  if(d.some(r=>r[0]>S))return;
  const fresh=d.filter(r=>pal.every(v=>!meets(v,r)));
  if(packing(fresh.slice())>=3)return;
  ret[c]++;
  const u=d.findIndex(r=>r[1]<E2[0]);
  if(u>=0){refhits[u]++;return;}
  const k=QBOX[j].findIndex(M=>p.every((x,i)=>inside(x,M[i])));
  if(k<0||packing(fresh.filter(r=>r[0]>S/1000n))<2)throw ["unresolved pool",j,c,p.map(num),d.map(num),k];
  hits[k]++;
 }
 if(pal.some(r=>r[0]<S/1000n))throw "ordinary label too small";
 // Every accepted nonreference box has squared diameter < 1/1000 and forces both unknown labels above 1/1000.
 if(QBOX[j].some(R=>R.reduce((s,a)=>s+(a[1]-a[0])**2n,0n)>=S*S/1000n))throw "oversized output box";
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++){
  const l=bis(ref[i],ref[k]);
  for(const r of pal)for(const s of pal)for(const p of lc([l[0],add(l[1],sub(r,s))],ref[i],r))test(p,0);
  for(let m=0;m<7;m++)if(m!==i&&m!==k)for(const r of pal)for(const p of lc(l,ref[m],r))test(p,1);
  for(let m=k+1;m<7;m++)test(ll(l,bis(ref[i],ref[m])),2);
 }
 return {j,alt,cnt,ret,hits,refhits,maxExtra:QBOX[j].length};
}

function replay(){
 const out=[];
 for(let k=0;k<4;k++){
  const z=check(k);
  out.push(["profile-rows",k,z.counts,z.out.length]);
  if(k===1)for(const a of z.out)out.push(["one-novel",a.P,a.Q,a.Bs]);
  if(k===3){
   const special=Object.create(null);
   for(const a of z.out){
    const p=a.P.findIndex(t=>t<5),q=a.Q.findIndex(t=>t<5);
    if(a.P.filter(t=>t<5).length===1&&a.Q.filter(t=>t<5).length===1){
     const h=Math.min(p,q)+","+Math.max(p,q);
     special[h]=(special[h]||0)+1;
    }
   }
   out.push(["three-shared-novels",Object.entries(special).sort()]);
  }
 }
 for(let j=0;j<3;j++){
  const r=bound(j);
  out.push(["phase-cells",j,r.tests,r.found,r.depth,r.actual?.map(x=>x.map(String))||null]);
  if(j)out.push(["extensions",inspect(j,r.actual)]);
 }
 return out;
}
const expected=[["profile-rows",0,{},0],["profile-rows",1,{"0":[4,0,4,0,4],"1":[2,0,0,0,0],"2":[3,0,2,1,3]},7],["one-novel",[5,0,1,2],[5,0,1,2],[[0,"(1/2,1/1)"]]],["one-novel",[0,5,1,2],[0,5,1,2],[[0,"(0/1,1/1)"]]],["one-novel",[0,1,5,2],[0,1,5,2],[[0,"(0/1,1/1)"]]],["one-novel",[1,2,5,3],[1,2,5,3],[[0,"(0/1,1/1)"]]],["one-novel",[1,2,5,4],[1,2,5,4],[[0,"(0/1,1/1)"]]],["one-novel",[1,2,5,4],[2,5,3,4],[[1,"(1/2,1/1)"]]],["one-novel",[2,5,3,4],[2,5,3,4],[[0,"(0/1,1/1)"]]],["profile-rows",2,{"0":[137,14,36,13,63],"1":[98,30,17,15,52],"2":[50,0,11,18,29]},144],["profile-rows",3,{"0":[1656,343,250,422,839],"1":[987,539,326,318,707],"2":[276,0,10,112,122]},1668],["three-shared-novels",[["0,0",19],["0,2",9],["1,1",14],["1,3",18],["2,2",13],["3,3",30]]],["phase-cells",0,93,0,10,null],["phase-cells",1,303,2,40,[["8422263363731456","8422268732440576"],["2181237795979264","2181250680881152"]]],["extensions",{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}],["phase-cells",2,297,2,42,[["7323149020430336","7323159757848576"],["1289400721866752","1289411459284992"]]],["extensions",{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]];
const actual=replay();
if(JSON.stringify(actual)!==JSON.stringify(expected))
 throw Error("receipt mismatch: " +JSON.stringify(actual));
for(const row of actual)console.log(JSON.stringify(row));
