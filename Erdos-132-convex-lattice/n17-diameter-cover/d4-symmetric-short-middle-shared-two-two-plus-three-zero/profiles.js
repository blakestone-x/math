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


const raw=check(3).out.map((r,i)=>({...r,i})).filter(o=>{
 if(o.P.includes(4)||o.Q.includes(4))return false;
 const n=o.P.filter(x=>x>=5).length,m=o.Q.filter(x=>x>=5).length;
 return Math.min(n,m)===2&&Math.max(n,m)===3;
});
const form=r=>r.map(u=>u+1), seen=new Map();let EQ=0;
for(const o of raw){
 const P=form(o.P),Q=form(o.Q).reverse(),k=JSON.stringify([P,Q]);
 if(o.Bs.length!==1)throw Error("unexpected side ledger");
 if(o.Bs[0][0]===0)EQ++;
 if(!seen.has(k))seen.set(k,[P,Q,[]]);
 seen.get(k)[2].push([o.i,form(o.order),o.Bs[0][0]]);
}
if(raw.length!==239||EQ!==31||seen.size!==161)throw Error("unexpected profile ledger");
const profiles=[...seen.values()], radix=[1,2,3,4,6,7,8];
if(process.argv[2]==="json")console.log(JSON.stringify(profiles));
else {
 const places=new Map();
 let radial=0, eqpairs=0;
 for(const [P,Q,L] of profiles){
  const pl=JSON.stringify([P.map(x=>x>=6?x-5:0),Q.map(x=>x>=6?x-5:0)]);
  if(!places.has(pl))places.set(pl,new Set());
  for(const p of radix)for(const q of radix){
   if(!L.some(([i,O,sg])=>Math.sign(O.indexOf(p)-O.indexOf(q))===sg))continue;
   radial++;
   if(p===q)eqpairs++;
   places.get(pl).add(JSON.stringify([p>=6?p-5:0,q>=6?q-5:0]));
  }
 }
 const typed=[...places.values()].reduce((v,w)=>v+w.size,0);
 if(places.size!==59||typed!==526||radial!==3181||eqpairs!==133)throw Error("unexpected radial placement ledger");
 console.log("zero-contact projected rows",raw.length,"equal-radius projected rows",EQ,"distinct label pairs",seen.size);
 console.log("radial pairs",radial,"equal-radius radial pairs",eqpairs,"arc placements",places.size,"radial types",typed);
 console.log("profile digest",require("crypto").createHash("sha256").update(JSON.stringify(profiles)).digest("hex"));
}
