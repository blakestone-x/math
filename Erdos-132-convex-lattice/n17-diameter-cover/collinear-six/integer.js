// Node.js >=16; dependency-free exact small-integer line census.
// P=(X/2, sign*sqrt(Y)/2), all novel N are squared distances scaled by 4.
// Integer operations are exact in Number under the checked small bounds.

function sq(x){return x*x}
function oldList(A){return [...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>sq(a-b))))].sort((a,b)=>a-b);}

function ck(ok,msg){if(!ok)throw Error(msg);}
function preflight(A){
 const D=oldList(A),q=8-D.length, ds=new Set(D), map=new Map();
 let tested=0,pos=0,pass=0;
 function record(X,d,H){
  ck([X,d,H].every(z=>Number.isSafeInteger(z)&&Math.abs(z)<10**7),"large numerator");
  tested++;
  if(H<=0)return;
  pos++;
  const d2=d*d;
  const N=[...new Set(A.map(s=>H+sq(X-s*d)).filter(w=>w%d2!==0||!ds.has(w/d2)))].sort((a,b)=>a-b);
  if(N.length>q)return;
  pass++;
  ck((2*X)%d===0&&(4*H)%d2===0&&N.every(n=>(4*n)%d2===0),"unexpected denominator in survivor");
  const x=2*X/d,y=4*H/d2;
  map.set(x+","+y,{X:x,Y:y,N:N.map(n=>4*n/d2)});
 }
 for(const i of A)for(const j of A)if(i<j)for(const a of D)for(const b of D){
  const d=2*(j-i),X=j*j-i*i+a-b,H=a*d*d-sq(X-i*d);
  record(X,d,H);
 }
 const two=[tested,pos,pass,map.size];
 if(D.length===5)for(const i of A)for(const j of A)if(i<j)for(const k of A)for(const a of D){
  const X=i+j,d=2,H=a*d*d-sq(X-k*d);
  record(X,d,H);
 }
 return {A,D:D.map(d=>4*d),q,two,tested,pos,pass,list:[...map.values()]};
}

function addZeroOld(row){
 if(row.D.length!==5)return;
 ck(row.A.join()==="0,1,2,3,4,5","nonconsecutive five-length pattern");
 const low=new Set(row.list.flatMap(p=>p.N.flatMap(v=>[v,v-8,v-24])));
 for(const m of low)if(m>1){
  const N=[m,m+8,m+24];
  if(N.every(w=>!row.D.includes(w)))row.list.push({X:5,Y:m-1,N});
 }
}
function* choose(A,q,i=0,T=[]){
 if(q===0){yield T;return;}
 for(let j=i;j<=A.length-q;j++)yield* choose(A,q-1,j+1,[...T,A[j]]);
}
function pairSquared(p,r){
 let a=sq(p.X-r.X)+p.Y+r.Y, n=p.Y*r.Y, b=-2*p.s*r.s;
 ck([a,n].every(z=>Number.isSafeInteger(z)&&z>=0&&z<10**8),"large exterior distance");
 for(let d=2;d*d<=n;d++)while(n%(d*d)===0){b*=d;n/=d*d;}
 return n===1?String(a+b):[a,b,n].join(":");
}
function packing(row){
 const D=new Set(row.D.map(String));
 const universe=[...new Set(row.list.flatMap(p=>p.N))].sort((a,b)=>a-b);
 let max=0, width=0, relevant=0;
 for(const spectrum of choose(universe,Math.min(row.q,universe.length))){
  const F=row.list.filter(p=>p.N.every(n=>spectrum.includes(n)));
  if(!F.length)continue;
  relevant++;
  width=Math.max(width,F.length);
  ck(F.length<=5,"profile bound changed");
  const U=F.flatMap(p=>[{...p,s:1},{...p,s:-1}]);
  for(let mask=0;mask<1<<U.length;mask++){
   const P=U.filter((_,i)=>(mask&(1<<i))!==0);
   if(P.length<=max)continue;
   const N=new Set(P.flatMap(p=>p.N.map(String)));
   for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){
    const v=pairSquared(P[i],P[j]);
    if(!D.has(v))N.add(v);
   }
   if(N.size<=row.q)max=P.length;
  }
 }
 return [width,relevant,max];
}
function* lines(mMax){
 for(let m=6;m<=mMax;m++)for(let mask=0;mask<1<<(m-2);mask++){
  const A=[0];for(let j=1;j<m-1;j++)if(mask&(1<<(j-1)))A.push(j);A.push(m-1);
  if(A.length===6)yield A;
 }
}
let d56=0, d7=0, d7ext=0;
for(const A of lines(10)){
 const d=oldList(A).length;
 if(d<=6&&A.at(-1)<2*d-4){
  const R=preflight(A), positive=R.list.length;
  addZeroOld(R);
  const pack=packing(R);
  ck(pack[2]===(d===5?6:2),"scoped packing maximum changed");
  console.log(JSON.stringify({A,d,two:R.two,tested:R.tested,pos:R.pos,pass:R.pass,positive,zero:R.list.length-positive,pack}));
  d56++;
 }
 if(d===7){
  d7++;
  const R=preflight(A);
  if(R.list.length){
   d7ext++;
   ck(A.every((a,i)=>a+A[5-i]===A[5]),"nonsymmetric seven-distance extension");
   console.log(JSON.stringify({d7Integer:A,profiles:R.list}));
  }
 }
}
const iso=preflight([0,6,8,10,12,18]);
ck(iso.list.length===1&&iso.list[0].X===18&&iso.list[0].Y===252&&iso.list[0].N.join()==="288","isolated-ratio result changed");
console.log(JSON.stringify({isolated:iso.A,two:iso.two,profiles:iso.list}));
ck(d56===7&&d7===26&&d7ext===2,"anchor coverage count changed");

// Sharp example for the AP6 case: X=3,5,7, Y=3, with both signs.
const sample=[3,5,7].flatMap(X=>[1,-1].map(s=>({X,Y:3,s})));
const distances=new Set(["4","16","36","64","100"]);
for(const p of sample)for(let i=0;i<6;i++)distances.add(String(sq(p.X-2*i)+p.Y));
for(let i=0;i<sample.length;i++)for(let j=i+1;j<sample.length;j++)distances.add(pairSquared(sample[i],sample[j]));
ck([...distances].sort().join()===["4","16","36","64","100","12","28","52"].sort().join(),"sharp example changed");
console.log(JSON.stringify({d56,d7,d7ext,sharpSquared4:[...distances].map(Number).sort((a,b)=>a-b)}));
