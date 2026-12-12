// Node.js >=16; exact eight-anchor endpoint family one-point extension.
// The cyclotomic coefficient field is Q(e), e^2+e+1=0. Coefficients
// are represented by integral vectors (1,e). All phase constraints are
// in Q(e)[Y], with Y=exp(i theta); the common Laurent scale is Y^4.
const z=[0n,0n], o=[1n,0n], sz=f=>f.every(a=>!a), fs=(a,b,s=1n)=>a.map((x,i)=>x+s*b[i]), fi=(a,s)=>a.map(x=>x*s);
function fm([a,b],[c,d]){return [a*c-b*d,a*d+b*c-b*d];}
function eta(i){i=(i%3+3)%3;return [[1n,0n],[0n,1n],[-1n,-1n]][i];}
const ig=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b];}return a;};
const trim=a=>{while(a.length>1&&sz(a.at(-1)))a.pop();return a;};
const P0=a=>a.every(sz), deg=a=>P0(a)?-1:a.length-1;
function ps(a,b,s=1n){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>fs(a[i]||z,b[i]||z,s)));}
function pm(a,b){let c=Array(a.length+b.length-1).fill(z);for(let i=0;i<a.length;i++)if(!sz(a[i]))for(let j=0;j<b.length;j++)if(!sz(b[j]))c[i+j]=fs(c[i+j],fm(a[i],b[j]));return trim(c);}
function pg(a){return a.reduce((g,f)=>f.reduce((g,x)=>ig(g,x),g),0n);}
function primitive(a){const g=pg(a);return g>1n?a.map(f=>f.map(x=>x/g)):a;}
function aut(a,k){return a.reduce((s,x,i)=>fs(s,fi(eta(i*k),x)),z);}
function cof(a){return aut(a,2);}
// Multiplication by the product of the other three Galois conjugates
// makes the leading coefficient an integer norm without taking fractions.
function normalizeLC(a){
 if(P0(a))return a;
 const l=a.at(-1);
 if(l.slice(1).every(x=>!x))return l[0]<0n?a.map(f=>fi(f,-1n)):a;
 const z=cof(l);return primitive(a.map(f=>fm(f,z)));
}
// Fraction-free pseudoremainder: multiply the dividend by LC(b) before
// removing one leading term. Dividing integer content changes only a unit.
function prem(a,b){if(P0(b))throw Error("zero divisor");a=primitive(a);b=normalizeLC(b);const l=b.at(-1);
 while(a.length>=b.length&&!P0(a)){
   const k=a.length-b.length,r=a.at(-1);
   a=trim(a.map((f,i)=>i<k?fm(l,f):fs(fm(l,f),fm(r,b[i-k]),-1n)));
   a=primitive(a);
 }
 return a;
}
function exactgcd(a,b){a=normalizeLC(a);b=normalizeLC(b);while(!P0(b)){if(b.length===1)return [o];[a,b]=[b,normalizeLC(prem(a,b))];}return a;}
// Return an exact quotient up to a nonzero scalar, or fail closed.
function pquot(a,b){b=normalizeLC(b);a=[...a];const l=b.at(-1),q=Array(Math.max(a.length-b.length+1,1)).fill(z);
 while(a.length>=b.length&&!P0(a)){
  const k=a.length-b.length,r=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]=fm(q[i],l);
  q[k]=r;
  a=trim(a.map((f,i)=>i<k?fm(l,f):fs(fm(l,f),fm(r,b[i-k]),-1n)));
 }
 if(!P0(a))throw Error("not divisible");
 return normalizeLC(primitive(q));
}

function strip(a){
 a=trim(a);if(!P0(a))while(a.length>1&&sz(a[0]))a=a.slice(1);return primitive(a);
}
function X(d){return [...Array(d).fill(z),o];}


function makeRow(V,W,i,j,k,u,v,w){
 const [A,B]=V[i];
 const a=ps(V[j][1],B,-1n),b=ps(V[j][0],A,-1n),c=ps(V[k][1],B,-1n),d=ps(V[k][0],A,-1n);
 const f=ps(W[u],W[v],-1n),l=ps(W[u],W[w],-1n);
 const D=ps(pm(a,d),pm(b,c),-1n),P=ps(pm(f,d),pm(b,l),-1n),Q=ps(pm(a,l),pm(c,f),-1n);
 const d2=pm(D,D),px=pm(P,X(4)),qx=pm(Q,X(4)),unit=strip(ps(pm(P,Q),d2,-1n));
 const abs=strip(ps(pm(ps(px,pm(A,D),-1n),ps(qx,pm(B,D),-1n)),pm(pm(W[u],X(4)),d2),-1n));
 const rel=(j,w)=>strip(ps(ps(pm(ps(V[j][1],B,-1n),P),pm(ps(V[j][0],A,-1n),Q)),pm(ps(W[u],W[w],-1n),D),-1n));
 const dist=(j,l)=>strip(ps(pm(ps(V[j][1],V[l][1],-1n),P),pm(ps(V[j][0],V[l][0],-1n),Q)));
 return {D,P,Q,abs,unit,rel,dist};
}
function remove(a,f){
 if(deg(a)<=0)return a;
 if(P0(f))return [o];
 let g;
 while((g=exactgcd(a,f)).length>1)a=pquot(a,g);
 return a;
}

function makeZ(eps){
 const tip=eps?-1n:1n,V=[];
 const add=(r,s)=>V.push([X(4+r).map(a=>fi(a,s)),X(4-r).map(a=>fi(a,s))]);
 add(0,tip);
 for(let r=1;r<=3;r++){add(r,1n);add(r,-1n);}
 add(4,1n);
 function w(d,sgn){
   const a=X(4+d).map(a=>z);
   a[4]=fi(o,2n);a[4-d]=fi(o,-sgn);a[4+d]=fi(o,-sgn);return a;
 }
 const W=[X(4).map(a=>fi(a,4n))];
 for(let j=1;j<=3;j++){W.push(w(j,1n));W.push(w(j,-1n));}
 W.push(w(4,tip));
 return [V,W];
}
function phaseAudit(eps){
 const [V,W]=makeZ(eps), forbs=Array.from({length:8},(_,i)=>ps(X(2*(i+1)),[o],-1n));
 let total=0,triv=0,phaseCut=0,noOld=0,res=0,generic=0;
 const cache=new Map,rows=[];
 function phaseOnly(g){
  const k=g.join(";");
  if(!cache.has(k)){
   for(const f of forbs)g=remove(g,f);
   cache.set(k,g);
  }
  return cache.get(k);
 }
 for(let u=0;u<8;u++)for(let v=0;v<8;v++)for(let w=0;w<8;w++){
  total++;
  const row=makeRow(V,W,0,1,2,u,v,w);
  const {D,P,Q,unit,abs}=row, ctr=exactgcd(P,Q);
  if(P0(D)||P0(unit)||P0(ctr)){triv++;continue;}
  const ref=[D,unit,ctr];
  function prune(g){
   if(deg(g)<=0)return g;
   g=phaseOnly(g);
   for(const f of ref)g=remove(g,f);
   return g;
  }
  let gs=[prune(abs)];
  if(deg(gs[0])===0){phaseCut++;continue;}
  for(let j=3;j<8;j++){
   const list=new Map;
   for(const g of gs)for(let w=0;w<8;w++){
    const f=prune(exactgcd(g,row.rel(j,w)));
    if(deg(f)===0)continue;
    list.set(f.join(";"),f);
   }
   gs=[...list.values()];
   if(!gs.length)break;
  }
  if(!gs.length){noOld++;continue;}
  for(const g of gs){res++;if(P0(g))generic++;
   rows.push({u,v,w,g,P,Q,D});
  }
 }
 return {eps,total,triv,phaseCut,noOld,res,generic,rows};
}
const expected=[[512,18,69,425,0,0],[512,18,67,427,0,0]];
for(let eps=0;eps<2;eps++){
 const {rows,...R}=phaseAudit(eps);
 if(rows.length||[R.total,R.triv,R.phaseCut,R.noOld,R.res,R.generic].join()!==expected[eps].join())throw Error("endpoint verification changed");
 console.log(JSON.stringify(R));
}
