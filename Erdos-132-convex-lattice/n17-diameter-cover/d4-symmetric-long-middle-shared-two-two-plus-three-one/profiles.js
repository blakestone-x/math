"use strict";
// Symmetric outer gaps (a,b,a), b>a. All variables are normalized by d=2a+b.
// Tests necessary only. Row elements are affine forms [constant,a,n_1,...,n_m,U],
// each interpreted as zero < form (strict) or zero <= form.
function verify(m,opt={}){
 const D=m+3, W=D-1,B=Array(D).fill(0n);
 const lin=(c=0,a=0)=>{let v=B.slice();v[0]=BigInt(c);v[1]=BigInt(a);return v;};
 const unit=lin();unit[W]=1n;
 const old=[lin(0,1),lin(1,-2),lin(1,-1),lin(1,0)];
 const nov=Array.from({length:m},(_,i)=>{let v=lin();v[i+2]=1n;return v;});
 const T=old.concat(nov,[unit]),S=[lin(),lin(0,1),lin(1,-1),lin(1,0)];
 const L=(v,w)=>v.map((x,i)=>x+w[i]),N=v=>v.map(x=>-x),K=(c,v)=>v.map(x=>BigInt(c)*x),sub=(v,w)=>L(v,N(w));
 const abs=x=>x<0n?-x:x;
 const g=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
 const row=(v,t=1)=>[v,t];
 const nc=(list)=>{
  const H=new Map();for(let [v,t] of list){let d=v.reduce(g,0n);if(d)v=v.map(x=>x/d);
    if(v.slice(1).every(x=>!x)){if(v[0]<0n||v[0]===0n&&t)return null;continue;}
    const k=v.join(",");if(!H.has(k)||H.get(k)[1]<t)H.set(k,[v,t]);
  }return [...H.values()];
 };
 function feas(q){
   q=nc(q); if(!q)return false;
   while(q.length){
    let cols=[];
    for(let i=1;i<D;i++){let pos=0,neg=0;for(let [v] of q){if(v[i]>0n)pos++;else if(v[i]<0n)neg++;}
      if(pos+neg)cols.push([pos*neg-pos-neg,pos*neg,i]);}
    cols.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);if(!cols.length)throw Error("empty columns");
    let i=cols[0][2],p=[],n=[],z=[];for(let r of q){if(r[0][i]>0n)p.push(r);else if(r[0][i]<0n)n.push(r);else z.push(r);}
    for(let [x,s] of p)for(let [y,t] of n)z.push([L(K(-y[i],x),K(x[i],y)),s|t]);
    q=nc(z);if(!q)return false;
   }return true;
 }
 const base=[row(lin(0,1)),row(lin(1,-3)),row(sub(unit,lin(1)))];
 for(let i=0;i<m;i++){base.push(row(sub(nov[i],i?nov[i-1]:lin())),row(sub(unit,nov[i])));}
 const labels=Array.from({length:4+m},(_,i)=>i);
 const lists=[];
 function rec(A,k){if(k===4){if(A.some(i=>i>=4))lists.push(A.slice());return;}
   if(k===3&&A.some(i=>i>=4))lists.push(A.concat(4+m));
   for(let j of labels)if(!A.includes(j))rec(A.concat(j),k+1);
 }
 rec([],0);
 const lk=(A)=>String(A);
 const point=[];
 for(let A of lists){
  let q=[];
  for(let i=1;i<4;i++){const d=sub(T[A[i]],T[A[i-1]]);
    q.push(row(d),row(sub(sub(S[i],S[i-1]),d)));
  }
  if(feas(base.concat(q)))point.push([A,q]);
 }
 // Contact rotor: if an old tag at a positive offset is no larger than its
 // star chord, then the near tag plus that offset strictly exceeds the span.
 // The nonunit old effect is uniform on 0<a<1/3, except old b vs a+b/a:
 // b>a and b<a+b, so componentwise enough in these offset rows.
 const leOld=(tag,i)=>i===1?tag===0:i===2?tag<=2:i===3?tag<=3:false;
 function rot(A){let q=[];for(let i=1;i<4;i++)if(A[i]<4&&leOld(A[i],i))q.push(row(sub(L(T[A[0]],S[i]),lin(1))));return q;}
 const rad=(A,C,sgn)=>{
  let shared=A.filter(t=>C.includes(t)),q=[];
  for(let i=0;i<shared.length;i++)for(let j=i+1;j<shared.length;j++){
    const x=shared[i],y=shared[j];
    const dd=sub(sub(S[A.indexOf(y)],S[A.indexOf(x)]),sub(S[C.indexOf(y)],S[C.indexOf(x)]));
    if(sgn)q.push(row(K(-sgn,dd)));else q.push(row(dd,0),row(N(dd),0));
  }
  return q;
 };
 const count={},res=[];
 function rotAll(A){let q=[];for(let i=1;i<4;i++)q.push([row(sub(T[A[i]],S[i])),row(sub(L(T[A[0]],S[i]),lin(1)))]);return q;}
 function disj(q,ds,i=0){if(i===ds.length)return feas(q);for(let r of ds[i])if(disj(q.concat([r]),ds,i+1))return true;return false;}
 for(let [A,aq] of point)for(let [C,cq] of point){
   if(lk(A)>lk(C))continue;
   if(new Set(A.concat(C).filter(i=>i>=4&&i<4+m)).size!==m)continue;
   const AC=A[3]===4+m,CC=C[3]===4+m,f=+AC + +CC;
   const H=(count[f]??=Array(7).fill(0));H[0]++;
   const q=base.concat(aq,cq);if(!feas(q))continue;H[1]++;
   const rr=q.concat(AC?rot(C):[],CC?rot(A):[]);
   if(!feas(rr))continue;H[2]++;
   for(let sg of [-1,0,1]){
      const qs=rr.concat(rad(A,C,sg));if(!feas(qs))continue;H[3]++;
      const strictTri=[];
      for(let i=0;i<4;i++)strictTri.push(row(sub(K(25,L(T[A[i]],T[C[3-i]])),K(24,unit))));
      if(!feas(qs.concat(strictTri)))continue;
      H[4]++;
      const same=lk(A)===lk(C);
      if(!sg&&!same&&A.some((x,i)=>x===C[i]))continue;
      if(same && (A[3]<4 || A[2]<=1))continue;
      if(!disj(qs.concat(strictTri), (AC?rotAll(C):[]).concat(CC?rotAll(A):[])))continue;
      H[5]++;
      if(AC&&C[3]<4 || CC&&A[3]<4)continue;
      H[6]++;res.push([A,C,sg]);
   }
 }
 return {m,termEach:point.length,count,res};
}

const rows=verify(3).res.map(([P,Q,sg],i)=>({P,Q,sg,i})).filter(o=>{
 if(Number(o.P.includes(7))+Number(o.Q.includes(7))!==1)return false;
 const a=o.P.filter(x=>x>=4&&x<7),b=o.Q.filter(x=>x>=4&&x<7);
 return Math.min(a.length,b.length)===2&&Math.max(a.length,b.length)===3;
});
const comb=(a,k)=>k?a.flatMap((u,i)=>comb(a.slice(i+1),k-1).map(v=>[u,...v])):[[]];
const all=comb([0,1,2,3,4,5,6],4).map(k=>{let o=1,n=6;return Array.from({length:7},(_,i)=>k.includes(i)?o++:n++).concat(5);});
const fmt=x=>x<4?x+1:x===7?5:x+2;
const pairs=new Map();let eqsign=0,sameSlots=0;
for(const row of rows){
 if(row.P.filter((x,i)=>row.Q[i]===x).length>=2){sameSlots++;continue;}
 const P=row.P.map(fmt),U=row.Q.map(fmt),Q=[...U].reverse(),key=JSON.stringify([P,Q]);
 const keep=all.filter(O=>[P,U].every(x=>x.slice(1).every((z,i)=>O.indexOf(z)>O.indexOf(x[i]))));
 if(!keep.length)throw Error("unexpected empty order");
 if(!row.sg)eqsign++;
 if(!pairs.has(key))pairs.set(key,[P,Q,[]]);
 for(const O of keep)pairs.get(key)[2].push([row.i,O,row.sg]);
}
const profiles=[...pairs.values()],radix=[1,2,3,4,6,7,8],T=new Map();let rad=0,eq=0;
for(const [P,Q,L] of profiles){
 const t=JSON.stringify([P.map(x=>x>=6?x-5:0),Q.map(x=>x>=6?x-5:0)]);
 if(!T.has(t))T.set(t,new Set());
 for(const p of radix)for(const q of radix)if(L.some(([i,O,sg])=>Math.sign(O.indexOf(p)-O.indexOf(q))===sg)){
  rad++;if(p===q)eq++;
  T.get(t).add(JSON.stringify([p>=6?p-5:0,q>=6?q-5:0]));
 }
}
const ty=[...T.values()].reduce((s,v)=>s+v.size,0);
if(rows.length!==88||sameSlots!==0||eqsign!==16||pairs.size!==88||rad!==1845||eq!==112||T.size!==33||ty!==292)throw Error("unexpected profile ledger");
if(process.argv[2]==="json")console.log(JSON.stringify(profiles));
else {
 console.log("signed single-contact rows",rows.length,"equal-radius rows",eqsign,"distinct list pairs",pairs.size);
 console.log("radial pairs",rad,"equal-radius radial pairs",eq,"arc placements",T.size,"radial types",ty);
 console.log("profile digest",require("crypto").createHash("sha256").update(JSON.stringify(profiles)).digest("hex"));
}
