'use strict';
// Exact upper-bound checks: all ten remainders in H=10m+r.
const A=[[-4n,4n,6n],[8n,2n,-2n],[2n,4n,-4n]], n=[-1n,0n,0n];
const table=[
 [[1,-1,0],[-1,1,1]], [[-1,0,0]], [[-1,1,-1]], [[-1,0,-1]],
 [[-3,-1,0],[-1,0,-3]], [[-1,0,2]], [[-1,-1,-2],[0,-1,-3]],
 [[-1,0,-2],[-3,0,-1]], [[1,1,-3],[0,-5,-1]], [[0,-1,0],[-1,-1,-2]]
];
const expected=[[[['5','4']],[['5','1']]], [[]], [[]], [[]],
 [[['17','10']],[['17','7']]], [[]], [[['3','1'],['3','2']],[['3','0']]],
 [[['5','1']],[['5','3']]], [[['7','3']],[['7','1']]], [[['3','0']],[['3','1'],['3','2']]]];
const abs=x=>x<0n?-x:x;
const mod=(a,p)=>(a%p+p)%p;
const dot=(x,y)=>x.reduce((s,a,i)=>s+a*y[i],0n);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const col=(a,j)=>a.map(v=>v[j]);
const sumabs=a=>a.reduce((s,x)=>s+abs(x),0n);
const gcd=(a,b)=>b?gcd(b,a%b):abs(a);
const det=a=>dot(col(a,0),cross(col(a,1),col(a,2)));
const complete=(m,t)=>[...m,m[2].map((v,i)=>-v+t[i]),m[0].map((v,i)=>-v-m[1][i]-t[i])];
function eq(a,b,msg){if(String(a)!==String(b))throw Error(msg+' '+String(a)+' != '+String(b));}
function primes(x){let a=abs(x), out=[];for(let p=2n;p*p<=a;p++)if(a%p===0n){out.push(p);while(a%p===0n)a/=p;}if(a>1n)out.push(a);return out;}
function powmod(x,e,p){let a=mod(x,p),b=1n;while(e){if(e&1n)b=b*a%p;a=a*a%p;e>>=1n;}return b;}
function poly(v0,v1,v2){const z=v0,y=(v1-v2)/2n,x=v1-y-z;eq(2n*y,v1-v2,'quadratic integrality');return [x,y,z];}
const evalq=([a,b,c],m)=>a*m*m+b*m+c;
const delta=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]].map(z=>z.map(BigInt));
const dz=[0n,1n,1n], cutoff=1000n;
eq(det(A),280n,'endpoint determinant');
let totalDirections=0, families=0;
for(let r=0;r<10;r++)for(const [idx,nums] of table[r].entries()){
 families++;const [f,j,k]=nums.map(BigInt),r0=BigInt(r);
 const E=[[-f-2n*j+2n*k+r0+1n,-f-4n*j+3n*k+3n*r0+1n,k+r0],
   [j-k,f+3n*j-3n*k-2n*r0-1n,f],[-j+k+r0,j,k]];
 const M=m=>A.map((row,i)=>row.map((a,t)=>m*a+E[i][t]));
 // ||A^-1||_inf=23/70. Neumann bound gives
 // (10m+r)||M^-1||_inf < 4 for m>=cutoff.
 const es=E.map(sumabs).reduce((a,b)=>a>b?a:b);
 if(70n*cutoff<=23n*es||(10n*cutoff+r0)*23n>=4n*(70n*cutoff-23n*es))throw Error('inverse bound');
 const L=complete(A,[0n,0n,0n]), J=complete(E,n);
 for(let x=-3n;x<=3n;x++)for(let y=-3n;y<=3n;y++)for(let z=-3n;z<=3n;z++){
  if(!x&&!y&&!z)continue;
  totalDirections++;const v=[x,y,z], g=L.map(a=>dot(a,v)), e=J.map(a=>dot(a,v));
  if(g.some((u,i)=>u!==0n&&cutoff*abs(u)<=abs(e[i])))throw Error('sign before cutoff');
  const slope=sumabs(g), inter=g.reduce((a,u,i)=>a+(u>0n?e[i]:u<0n?-e[i]:abs(e[i])),0n);
  if(slope<20n||slope*cutoff+inter<2n*(10n*cutoff+r0))throw Error('relation with insufficient order');
  if(slope===20n&&![...delta,dz].some(w=>String(w)===String(v)||String(w.map(t=>-t))===String(v)))throw Error('unlisted endpoint contact');
  if(delta.some(w=>String(w)===String(v)))eq([slope,inter],[20n,2n*r0],'smooth contact exact');
  if(String(v)===String(dz))eq(slope,20n,'seventh endpoint contact');
 }
 const crossAt=m=>cross(col(M(m),1),col(M(m),2));
 const v0=crossAt(0n),v1=crossAt(1n),vm=crossAt(-1n);
 const P=v0.map((v,i)=>poly(v,v1[i],vm[i]));eq(P[0][0],0n,'first cofactor linear');
 const [,a,c]=P[0];if(a<=0n)throw Error('first mark must grow');
 const R=gcd(...P.slice(1).map(([u,v,w])=>u*c*c-v*a*c+w*a*a));
 if(!R)throw Error('common resultant');
 const bad=[];
 for(const p of primes(R)){
   if(mod(a,p)!==0n){const t=mod(-c*powmod(a,p-2n,p),p);if(P.every(q=>mod(evalq(q,t),p)===0n))bad.push([p,t]);}
   else if(mod(c,p)===0n)for(let t=0n;t<p;t++)if(P.every(q=>mod(evalq(q,t),p)===0n))bad.push([p,t]);
 }
 eq(bad,expected[r][idx],'saturation exceptions r='+r);
 // b(m)=280m^3+(84r+24)m^2+O(m) via cubic polynomial evaluation.
 const d0=det(M(0n)), d1=det(M(1n)),d_1=det(M(-1n)),d2=det(M(2n));
 const quad=(d1+d_1-2n*d0)/2n, cubic=(d2-2n*d1+ d0-2n*quad)/6n;
 const lin=d1-d0-quad-cubic;eq([cubic,quad],[280n,84n*r0+24n],'det coefficients');
 const B=[cubic,quad,lin,d0], pad=q=>[0n,...q], sub=(a,b)=>a.map((v,i)=>v-b[i]);
 // Four positive differences: p1, p2-p1, p3-p2, b-p3.
 const gaps=[pad(P[0]),pad(sub(P[1],P[0])),B.map((x,i)=>x+pad(P[2])[i]-pad(P[1])[i]),pad(P[2]).map(x=>-x)];
 for(const [u,v,w,z] of gaps){
   const m=cutoff, shifted=[u,3n*u*m+v,3n*u*m*m+2n*v*m+w,((u*m+v)*m+w)*m+z];
   if(shifted.some(x=>x<0n)||shifted[3]<=0n)throw Error('order of marks');
 }
 console.log({remainder:r,choice:idx+1,bad:bad.map(x=>x.map(String))});
}
for(let r=0;r<10;r++){
 const g=expected[r];
 if(g.length===1){if(g[0].length)throw Error('uncovered singleton');}
 else if(g.length===2){
   const p=g[0][0][0];if([...g[0],...g[1]].some(x=>x[0]!==p)||g[0].some(x=>g[1].some(y=>x[1]===y[1])))throw Error('not a cover');
 } else throw Error('unexpected number of choices');
}
console.log('Upper construction: '+families+' families, '+totalDirections+' exact direction tests, all ten remainders covered.');


// Eventual exact minima after the theorem reduces *every* minimizing
// configuration to the same canonical integer family with zero slacks.
const mins = (r,f,j,k)=>{
 const x=j-k,y=j+k,Z=2n*f+3n*x;
 const two=32n*r*r+36n*r+8n+3n*Z*Z-(10n+12n*r)*Z+5n*x*x-8n*(r+1n)*x+8n*y*y+2n*y;
 if(two%2n)throw Error('coefficient parity');
 return two/2n;
};
const expectedValue=(r0,m)=>{
 if(r0===4)return m%3n===2n?[170n,27n]:m%13n===3n?[168n,28n]:[166n,38n];
 if(r0===5)return m%23n!==12n?[246n,53n]:m%3n===2n?[252n,51n]:[248n,48n];
 if(r0===8)return m%7n===1n?[588n,170n]:[582n,164n];
 return [[18n,1n],[18n,1n],[46n,4n],[94n,11n],[],[],[336n,72n],[448n,110n],[],[730n,229n]][r0];
};
const lcm=(a,b)=>a/gcd(a,b)*b;
for(let rr=0;rr<10;rr++){
 const r=BigInt(rr), cap=table[rr].map(v=>mins(r,...v.map(BigInt))).reduce((a,b)=>a>b?a:b);
 const center=10n+12n*r;
 const min480=480n*(16n*r*r+18n*r+4n)-20n*center*center-768n*(r+1n)**2n-30n;
 const slack=480n*cap-min480;
 const term=[Z=>20n*(6n*Z-center)**2n,x=>48n*(5n*x-4n*(r+1n))**2n,y=>30n*(8n*y+1n)**2n];
 if(center<0n||4n*(r+1n)<0n||term.some(g=>g(-100n)<=slack||g(100n)<=slack))throw Error('ellipsoid guard');
 const L=Array.from({length:199},(_,i)=>BigInt(i-99));
 const [Zs,xs,ys]=term.map(g=>L.filter(t=>g(t)<=slack));
 const records=[];
 for(const Z of Zs)for(const x of xs)for(const y of ys){
  if((Z-3n*x)%2n||(x+y)%2n)continue;
  const f=(Z-3n*x)/2n,j=(x+y)/2n,k=(y-x)/2n;
  const v=mins(r,f,j,k);if(v>cap)continue;
  const E=[[-f-2n*j+2n*k+r+1n,-f-4n*j+3n*k+3n*r+1n,k+r],
   [j-k,f+3n*j-3n*k-2n*r-1n,f],[-j+k+r,j,k]];
  const M=m=>A.map((row,i)=>row.map((a,t)=>m*a+E[i][t]));
  const edge=complete(E,n).map(row=>dot(row,dz));
  if(edge[0]-edge[4]+sumabs(edge.slice(1,4))<2n*r)continue;
  const c=m=>cross(col(M(m),1),col(M(m),2));
  const c0=c(0n),c1=c(1n),cm=c(-1n), P=c0.map((v,i)=>poly(v,c1[i],cm[i]));
  const [,a,b]=P[0];eq(P[0][0],0n,'canonical first cofactor linear');
  if(a<0n||(a===0n&&b<=0n))continue;
  const R=gcd(...P.slice(1).map(([u,v,w])=>u*b*b-v*a*b+w*a*a));
  if(!R)continue; // a common primitive linear factor makes the eventual gcd >1
  const bad=[];
  let blocked=false;
  for(const p of primes(R)){
   const res=[];
   if(mod(a,p)!==0n){const t=mod(-b*powmod(a,p-2n,p),p);if(P.every(q=>mod(evalq(q,t),p)===0n))res.push(t);}
   else if(mod(b,p)===0n)for(let t=0n;t<p;t++)if(P.every(q=>mod(evalq(q,t),p)===0n))res.push(t);
   if(BigInt(res.length)===p){blocked=true;break;}
   bad.push(...res.map(t=>[p,t]));
  }
  if(blocked)continue;
  const b0=det(M(0n)), b1=det(M(1n)), bm=det(M(-1n)), b2=det(M(2n));
  const K=(b1+bm-2n*b0)/2n, J=(b2-2n*b1+b0-2n*K)/6n;
  eq([J,K,b1-b0-K-J],[280n,84n*r+24n,v],'exact determinant coefficients');
  records.push({v,b0,bad});
 }
 records.sort((a,b)=>a.v<b.v?-1:a.v>b.v?1:a.b0<b.b0?-1:a.b0>b.b0?1:0);
 const last=records.findIndex(x=>x.bad.length===0);
 if(last<0)throw Error('no unconditional fallback');
 const eligible=records.slice(0,last+1);
 const P=eligible.flatMap(q=>q.bad.map(([p])=>p)).reduce(lcm,1n);
 eq(P,[1n,1n,1n,1n,39n,69n,1n,1n,7n,1n][rr],'period of the selected finite prefix');
 for(let m=0n;m<P;m++){
  const q=eligible.find(x=>x.bad.every(([p,t])=>m%p!==t));
  eq([q.v,q.b0],expectedValue(rr,m),'eventual optimal polynomial');
  const tied = records.filter(x=>x.v===q.v&&x.b0===q.b0);
  eq(tied.length,1,'unique canonical minimizing triple');
 }
 console.log({remainder:rr,linear_cap:String(cap),candidate_count:records.length,period:String(P),
   prefix:eligible.map(({v,b0,bad})=>({coefficient:String(v),constant:String(b0),excluded:bad.map(x=>x.map(String))}))});
}
console.log('Exact eventual minimum polynomials verified in all ten remainders.');
