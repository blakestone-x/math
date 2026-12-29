function gcd(a,b) {
 a=a<0n?-a:a; b=b<0n?-b:b;
 while(b) { let t=a%b; a=b; b=t; } return a||1n;
}
function Q(a,b=1n) {
 a=BigInt(a); b=BigInt(b);
 if(b<0n) { a=-a; b=-b; }
 let g=gcd(a,b); return [a/g,b/g];
}
function A(x,y) { return Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]); }
function M(x,y) { return Q(x[0]*y[0],x[1]*y[1]); }
function D(x,y) { return Q(x[0]*y[1],x[1]*y[0]); }
function E(x,y) { return x[0]===y[0] && x[1]===y[1]; }
function sum(a) { return a.reduce(A,Q(0)); }
function comps(n,m) {
 if(m===1) return [[n]];
 let out=[];
 for(let i=0;i<=n;i++)
  for(let t of comps(n-i,m-1)) out.push([i,...t]);
 return out;
}
function powers(xs,n) {
 if(!n) return [[]];
 let out=[];
 for(let x of xs) for(let y of powers(xs,n-1)) out.push([x,...y]);
 return out;
}

// Exhaustive finite stochastic-channel equality test.
let mat=0,splitCount=0,overlap=0,metric=0,errors=0;
for(let n of [2,3]) for(let m of [2,3,4])
for(let K of powers(comps(3,m),n)) {
 if(Array.from({length:m},(_,j)=>K.every(r=>r[j]===0))
   .includes(true)) continue;
 let p=Array.from({length:n},(_,i)=>Q(i+1,n*(n+1)/2));
 let cols=Array.from({length:m},(_,j)=>
  sum(p.map((v,i)=>M(v,Q(K[i][j],3)))));
 let expected=Array.from({length:m},(_,j)=>
  K.filter(r=>r[j]>0).length===1).every(Boolean);
 let all=true;
 for(let a=0;a<n-1;a++) for(let b=0;b<n-1;b++) {
  let u=Array.from({length:n},(_,i)=>Q(i===a?1:i===n-1?-1:0));
  let v=Array.from({length:n},(_,i)=>Q(i===b?1:i===n-1?-1:0));
  let old=sum(u.map((x,i)=>D(M(x,v[i]),p[i])));
  let d1=Array.from({length:m},(_,j)=>
   sum(u.map((x,i)=>M(x,Q(K[i][j],3)))));
  let d2=Array.from({length:m},(_,j)=>
   sum(v.map((x,i)=>M(x,Q(K[i][j],3)))));
  let fine=sum(d1.map((x,j)=>D(M(x,d2[j]),cols[j])));
  if(!E(old,fine)) all=false;
  metric++;
 }
 if(expected!==all) errors++;
 mat++; if(expected) splitCount++; else overlap++;
}
console.log({mat,split:splitCount,overlap,metric,errors});
if(errors) throw Error("channel check");

// Rational two-stage graph support split fixtures.
let seed=73483;
function rnd(n) {
 seed=(Math.imul(seed,1664525)+1013904223)>>>0; return seed%n;
}
function randp(n) {
 let a=Array.from({length:n},()=>1+rnd(9)), z=a.reduce((x,y)=>x+y);
 return a.map(x=>Q(x,z));
}
function tangent(n) {
 let a=Array.from({length:n-1},()=>rnd(7)-3);
 return [...a,-a.reduce((x,y)=>x+y,0)].map(x=>Q(x));
}
function shuffle(a) {
 for(let i=a.length-1;i>0;i--) {
  let j=rnd(i+1); [a[i],a[j]]=[a[j],a[i]];
 } return a;
}
// Directed spanning cycle ensures strong connectivity.
function sup(n,mins) {
 return Array.from({length:n},(_,i)=>{
  let s=new Set([(i+1)%n]);
  for(let j=0;j<n;j++) if(rnd(3)===0) s.add(j);
  while(s.size<mins[i]) s.add(rnd(n));
  return shuffle([...s]);
 });
}
function split(E,n) {
 let k=shuffle([...Array.from({length:E.length},(_,i)=>i),
     ...Array.from({length:n-E.length},()=>rnd(E.length))]);
 let F=sup(n,k.map(x=>E[x].length)), pi=[],w=[];
 for(let y=0;y<n;y++) {
  let len=E[k[y]].length,L=F[y].length;
  let p=shuffle(Array.from({length:L},(_,i)=>i<len?i:rnd(len)));
  pi.push(p);
  let a=Array.from({length:L},()=>rnd(8)+1),tot=Array(len).fill(0);
  for(let j=0;j<L;j++) tot[p[j]]+=a[j];
  w.push(a.map((x,j)=>Q(x,tot[p[j]])));
 }
 return {k,F,pi,w};
}
function apply(s,P) {
 return s.k.map((x,y)=>s.pi[y].map((j,z)=>M(s.w[y][z],P[x][j])));
}
function push(k,nu,n) {
 let v=Array.from({length:n},()=>Q(0));
 k.forEach((x,y)=>v[x]=A(v[x],nu[y])); return v;
}
function g(P,U,V,r) {
 return sum(P.map((row,i)=>M(r[i],sum(row.map((p,j)=>
  D(M(U[i][j],V[i][j]),p))))));
}
let tests=0,entries=0,checks=0,nonlump=0,err=0;
for(let i=0;i<400;i++) {
 let n=2+rnd(3),E0=sup(n,Array(n).fill(1));
 let s1=split(E0,n+1+rnd(3));
 let s2=split(s1.F,s1.F.length+1+rnd(2));
 let P=E0.map(r=>randp(r.length));
 let U=E0.map(r=>tangent(r.length)), V=E0.map(r=>tangent(r.length));
 let nu=randp(s2.F.length),rho1=push(s2.k,nu,s1.F.length);
 let rho0=push(s1.k,rho1,n);
 let P1=apply(s1,P),U1=apply(s1,U),V1=apply(s1,V);
 let P2=apply(s2,P1),U2=apply(s2,U1),V2=apply(s2,V1);
 let s={
  k:s2.k.map(y=>s1.k[y]),
  pi:s2.pi.map((row,z)=>row.map(j=>s1.pi[s2.k[z]][j])),
  w:s2.w.map((row,z)=>row.map((a,j)=>
    M(a,s1.w[s2.k[z]][s2.pi[z][j]])))
 };
 let p=apply(s,P),u=apply(s,U),v=apply(s,V);
 for(let j=0;j<P2.length;j++) for(let h=0;h<P2[j].length;h++) {
  if(!E(p[j][h],P2[j][h])||!E(u[j][h],U2[j][h])||
     !E(v[j][h],V2[j][h])) err++;
  entries++;
 }
 for(let [R,T,W,r] of [[P1,U1,V1,rho1],[P2,U2,V2,nu]]) {
  if(!E(g(P,U,V,rho0),g(R,T,W,r))) err++;
  checks++;
  for(let j=0;j<R.length;j++) {
   if(!E(sum(R[j]),Q(1))||!E(sum(T[j]),Q(0))||
      !E(sum(W[j]),Q(0))) err++;
   checks++;
  }
 }
 for(let y=0;y<s1.k.length;y++) {
  for(let b=0;b<P[s1.k[y]].length;b++) {
   let recovered=sum(P1[y].filter((p,j)=>s1.pi[y][j]===b));
   if(!E(recovered,P[s1.k[y]][b])) err++;
   checks++;
  }
 }
 let differs=false;
 for(let y=0;y<s1.k.length;y++) for(let z=y+1;z<s1.k.length;z++)
 if(s1.k[y]===s1.k[z]) for(let j=0;j<n;j++) {
  let a=sum(P1[y].filter((p,h)=>s1.k[s1.F[y][h]]===j));
  let b=sum(P1[z].filter((p,h)=>s1.k[s1.F[z][h]]===j));
  if(!E(a,b)) differs=true;
 }
 if(differs) nonlump++;
 tests++;
}
console.log({tests,entries,checks,nonlump,err});
if(err) throw Error("split check");
