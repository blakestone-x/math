// Node.js >= 16. Exact two-pentagon-coset geometric extension audit with any one anchor removed.
// The coefficient field is Q(e), e^4+e^3+e^2+e+1=0. Each BigInt
// coefficient tuple is in the integral power basis (1,e,e^2,e^3).
// Subsequent polynomial operations are in Q(e)[Y], represented up to
// nonzero field scalars in the PRS/gcd/quotient routines.

const z=[0n,0n,0n,0n], o=[1n,0n,0n,0n], sz=f=>f.every(a=>!a), fs=(a,b,s=1n)=>a.map((x,i)=>x+s*b[i]), fi=(a,s)=>a.map(x=>x*s);
function fm(a,b){let v=Array(7).fill(0n);for(let i=0;i<4;i++)if(a[i])for(let j=0;j<4;j++)v[i+j]+=a[i]*b[j];for(let i=6;i>=4;i--)if(v[i])for(let j=1;j<=4;j++)v[i-j]-=v[i];return v.slice(0,4);}
function eta(i){i=(i%5+5)%5;return i===4?[-1n,-1n,-1n,-1n]:z.map((_,j)=>BigInt(i===j));}
const ig=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b];}return a;};
const trim=a=>{while(a.length>1&&sz(a.at(-1)))a.pop();return a;};
const P0=a=>a.every(sz), deg=a=>P0(a)?-1:a.length-1;
function ps(a,b,s=1n){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>fs(a[i]||z,b[i]||z,s)));}
function pm(a,b){let c=Array(a.length+b.length-1).fill(z);for(let i=0;i<a.length;i++)if(!sz(a[i]))for(let j=0;j<b.length;j++)if(!sz(b[j]))c[i+j]=fs(c[i+j],fm(a[i],b[j]));return trim(c);}
function pg(a){return a.reduce((g,f)=>f.reduce((g,x)=>ig(g,x),g),0n);}
function primitive(a){const g=pg(a);return g>1n?a.map(f=>f.map(x=>x/g)):a;}
function aut(a,k){return a.reduce((s,x,i)=>fs(s,fi(eta(i*k),x)),z);}
function cof(a){return [2,3,4].reduce((u,k)=>fm(u,aut(a,k)),o);}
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
function strip(a){a=trim(a);if(!P0(a))while(a.length>1&&sz(a[0]))a=a.slice(1);return primitive(a);}
function X(d){return [...Array(d).fill(z),o];}
// C(i,r) is Y^2(e^i Y^r + e^(-i)Y^(-r)). D and S below carry that
// same common Y^2 scale. The three cubic products in constraints clear it.
const C=(i,r)=>{const a=X(2+r).map(x=>fm(x,eta(i)));a[2-r]=fs(a[2-r],eta(-i));return trim(a);};
const D=[1,2].map(i=>ps(pm(X(2),[[2n,0n,0n,0n]]),C(i,0),-1n)).concat(Array.from({length:5},(_,i)=>ps(pm(X(2),[[2n,0n,0n,0n]]),C(i,2),-1n)));
const S0=Array.from({length:5},(_,i)=>C(i,1));
const S1=[0,1,2].map(i=>C(i,0)).concat(Array.from({length:5},(_,i)=>C(i,2)));
function constraints(S,i,j,u,v){
 let A=ps(D[v],D[u],-1n),B=ps(S[i],S[j],-1n),A2=pm(A,A),B2=pm(B,B),AB=pm(A,B);
 let make=(k,w)=>strip(ps(ps(pm(B2,ps(X(2),D[w],-1n)),pm(X(2),A2)),pm(AB,S[k]),-1n));
 make.unit=strip(ps(A2,B2,-1n)); return make;
}
const forbidden=Array.from({length:20},(_,i)=>ps(X(i+1),[o],-1n));
function removeFactor(a,f){if(deg(a)<=0||P0(f))return a;let g;while((g=exactgcd(a,f)).length>1)a=pquot(a,g);return a;}
function orbit(a){
 const S=a===0?S0:S1,n=S.length,cache=new Map(),L=[];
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
 for(let mask=0;mask<1<<n;mask++){
  const K=Array.from({length:n},(_,i)=>i).filter(i=>mask&(1<<i));
  if(K.length!==(a===0?4:6))continue;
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
      L.push({K,values:[...values],g});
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

const spec=[[5,4200,2724,1456,20,0,0],[8,141120,132384,8729,7,0,0]];
for(const a of [0,1]){
 const {L,...r}=orbit(a);
 if(L.length||[r.n,r.total,r.cut,r.phase,r.circle,r.pass,r.generic].join()!==spec[a].join())throw Error("audit changed");
 console.log(JSON.stringify(r));
}
