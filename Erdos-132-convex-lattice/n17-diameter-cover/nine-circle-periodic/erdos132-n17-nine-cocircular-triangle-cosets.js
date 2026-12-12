// Node.js >=16; exact three-triangle-coset one-point extension.
// The cyclotomic coefficient field is Q(e), e^2+e+1=0. Coefficients
// are represented by integral vectors (1,e). All phase constraints are
// in Q(e)[Y], with Y=exp(i theta/2); the common Laurent scale is Y^4.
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
const C=(i,r)=>{
 const a=X(4+Math.abs(r)).map(x=>z);
 a[4+r]=fs(a[4+r],eta(i));a[4-r]=fs(a[4-r],eta(-i));return trim(a);
};
const old=[C(1,0),...Array.from({length:6},(_,i)=>C(i%3,2+2*(i>=3)))].map(c=>ps(pm(X(4),[[2n,0n]]),c,-1n));
const projections=a=>{
 const R=new Map;
 for(let r=-1;r<=1;r++)for(let j=0;j<3;j++){
  const v=C(j,2*r-a);R.set(v.join(";"),v);
 }
 return [...R.values()];
};
function constraints(S,i,j,u,v){
 const A=ps(old[v],old[u],-1n),B=ps(S[i],S[j],-1n),A2=pm(A,A),B2=pm(B,B),AB=pm(A,B);
 const make=(l,w)=>strip(ps(ps(pm(B2,ps(X(4),old[w],-1n)),pm(X(4),A2)),pm(AB,S[l]),-1n));
 make.unit=strip(ps(A2,B2,-1n));
 return make;
}
const forbidden=[...Array.from({length:12},(_,i)=>i+1),18,24,30].map(d=>ps(X(d),[o],-1n));
function removeFactor(a,f){
 if(deg(a)<=0||P0(f))return a;
 let g;
 while((g=exactgcd(a,f)).length>1)a=pquot(a,g);
 return a;
}
function orbit(a){
 const S=projections(a),n=S.length,cache=new Map(),L=[];
 let total=0,cut=0,phase=0,circle=0,pass=0,generic=0;
 const perm=(n,k)=>{let r=1;for(let i=0;i<k;i++)r*=n-i;return r;};
 function stripPhase(a){
  a=normalizeLC(a);
  const key=a.join(";");
  if(!cache.has(key)){
   for(const f of forbidden)a=removeFactor(a,f);
   cache.set(key,a);
  }
  return cache.get(key);
 }
 for(let drop=0;drop<n;drop++){
  const K=Array.from({length:n},(_,i)=>i).filter(i=>i!==drop);
  const [i,j]=K;
  for(let u=0;u<7;u++)for(let v=0;v<7;v++)if(u!==v){
    const c=constraints(S,i,j,u,v), values=[u,v];
    const start=c(i,u);
    const walk=(k,g,used)=>{
     if(deg(g)===0){const b=perm(7-k,K.length-k);total+=b;cut+=b;return;}
     if(k===K.length){
      total++;
      if(deg(g)>0){
       g=stripPhase(g);
       if(deg(g)===0){phase++;return;}
      }
      if(P0(c.unit)||(deg(g)>0&&P0(prem(c.unit,g)))){circle++;return;}
      if(deg(g)<0)generic++;
      pass++;
      L.push({drop,values:[...values],g});
      return;
     }
     for(let w=0;w<7;w++)if(!(used&(1<<w))){
      const g1=exactgcd(g,c(K[k],w));values.push(w);
      walk(k+1,g1,used|(1<<w));values.pop();
     }
    };
    walk(2,start,(1<<u)|(1<<v));
  }
 }
 return {a,n,total,cut,phase,circle,pass,generic,L};
}

const spec=[[5,4200,1770,2429,1,0,0],[6,15120,9072,6048,0,0,0],[8,40320,18810,21509,1,0,0]];
for(const a of [0,1,2]){
 const {L,...r}=orbit(a);
 if(L.length||[r.n,r.total,r.cut,r.phase,r.circle,r.pass,r.generic].join()!==spec[a].join())throw Error("audit changed");
 console.log(JSON.stringify(r));
}
