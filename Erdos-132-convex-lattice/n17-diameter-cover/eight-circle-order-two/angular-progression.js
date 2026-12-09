// Node.js >=16. Exact antipodal angular progression audit.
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
function makeZ(h){
 const V=[],W=[X(3).map(a=>fi(a,4n))];
 for(let r=0;r<4;r++)for(const s of [1n,-1n])V.push([X(3+r).map(a=>fi(a,s)),X(3-r).map(a=>fi(a,s))]);
 for(let j=1;j<=3;j++)for(const s of [1n,-1n])W.push(ps(X(3).map(a=>fi(a,2n)),ps(X(3+j),X(3-j)),s));
 return [V,W];
}
function makeRow(V,W,i,j,k,u,v,w){
 const [A,B]=V[i];
 const a=ps(V[j][1],B,-1n),b=ps(V[j][0],A,-1n),c=ps(V[k][1],B,-1n),d=ps(V[k][0],A,-1n);
 const f=ps(W[u],W[v],-1n),l=ps(W[u],W[w],-1n);
 const D=ps(pm(a,d),pm(b,c),-1n),P=ps(pm(f,d),pm(b,l),-1n),Q=ps(pm(a,l),pm(c,f),-1n);
 const d2=pm(D,D),px=pm(P,X(3)),qx=pm(Q,X(3)),unit=strip(ps(pm(P,Q),d2,-1n));
 const abs=strip(ps(pm(ps(px,pm(A,D),-1n),ps(qx,pm(B,D),-1n)),pm(pm(W[u],X(3)),d2),-1n));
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
function audit(h){
 const [V,W]=makeZ(h),n=V.length,m0=h===4?4:6, Memo=new Map(), rows=[];
 const forb=Array.from({length:7},(_,i)=>ps(X(2*i+2),[o],-1n));
 let total=0, triv=0, first=0, rare=0, generic=0, off=0, active=0;
 function stripPhase(g){
  g=normalizeLC(g);
  const key=g.join(";");
  if(!Memo.has(key)){
   for(const f of forb)g=remove(g,f);
   Memo.set(key,g);
  }
  return Memo.get(key);
 }
 for(let i=0;i<n-2;i++)for(let j=i+1;j<n-1;j++)for(let k=j+1;k<=n-1-(m0-3);k++)
 for(let u=0;u<W.length;u++)for(let v=0;v<W.length;v++)for(let w=0;w<W.length;w++){
  total++;
  const r=makeRow(V,W,i,j,k,u,v,w), {D,P,Q,abs,unit,rel}=r;
  const ctr=exactgcd(P,Q);
  if(P0(unit)||P0(ctr)||P0(D)){triv++;continue;}
  if(deg(abs)===0){first++;continue;}
  let g0=stripPhase(abs);
  for(const f of [D,unit,ctr])g0=remove(g0,f);
  if(deg(g0)===0){rare++;continue;}
  active++;
  const sols=new Map;
  function solve(j,l,g){
   if(deg(g)===0)return;
   if(l===m0){
    if(deg(g)>0){
     g=stripPhase(g);
     for(const f of [D,unit,ctr])g=remove(g,f);
    }
    if(deg(g)===0)return;
    const key=g.join(";");
    sols.set(key,g);return;
   }
   if(n-j<m0-l)return;
   solve(j+1,l,g);
   for(let a=0;a<W.length;a++){
    const f=rel(j,a);
    solve(j+1,l+1,exactgcd(g,f));
   }
  }
  solve(k+1,3,g0);
  for(const g of sols.values()){
   off++;
   if(P0(g))generic++;
   rows.push({i,j,k,u,v,w,D,P,Q,g});
  }
 }
 return {h,n,m0,total,triv,first,rare,active,off,generic,rows};
}
const {rows,...r}=audit(8); console.log(JSON.stringify(r));
const A=new Map;for(const x of rows){const p=x.g.map(a=>a[0]);if(p.length!==3||p[0]!==p[2]||p[0]<=0n||x.g.some(a=>a.slice(1).some(Boolean)))throw Error('phase type');if(p[1]>=0n||-p[1]>=2n*p[0])continue;const k=p.join(',');if(!A.has(k))A.set(k,[]);const a=A.get(k);if(!a.some(y=>deg(exactgcd(x.g,ps(pm(x.P,y.D),pm(y.P,x.D),-1n)))===2&&deg(exactgcd(x.g,ps(pm(x.Q,y.D),pm(y.Q,x.D),-1n)))===2))a.push(x);}
for(const [p,a] of A)console.log(JSON.stringify([p,a.length,a.length+1]));


if(A.size!==2||A.get('2,-1,2')?.length!==6||A.get('2,-3,2')?.length!==2)throw Error('phase coverage changed');
