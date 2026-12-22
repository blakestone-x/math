const text=console.log;
// Exact integer checker for full 3p carousel classification.
// All arithmetic is integral and below Number.MAX_SAFE_INTEGER.
const check=(x,msg)=>{if(!x)throw Error(msg)};
function gcd(a,b){return b?gcd(b,a%b):Math.abs(a)}
function mod(a,n){return ((a%n)+n)%n}
function pow(a,n,p){let x=1;while(n){if(n%2)x=x*a%p;a=a*a%p;n=Math.floor(n/2)}return x}
function fac(n){let f=[];for(let i=2;i*i<=n;i++)if(n%i===0){f.push(i);while(n%i===0)n/=i}if(n>1)f.push(n);return f}
function prime(p){return p>1&&fac(p).length===1&&fac(p)[0]===p}
let slopeCount=0;
for(let a=1;a<=11;a++) for(let b=-11;b<=11;b++){
 if(!b||a*a+b*b>=144||gcd(a,b)!==1)continue;
 // The four excluded ratios are handled by choice of primitive root,
 // and a=b=1 actually has a valid witness, though not needed.
 if((a===1&&b===-1)||(a===1&&b===2)||(a===2&&b===1))continue;
 const P=[[0,1],[1,1]];
 for(let d of [6*a,6*Math.abs(b),2*Math.abs(a+b)]){
  if(!d)continue;
  for(let k=0;k<=d;k++) P.push([k,d]);
 }
 P.sort((u,v)=>u[0]*v[1]-u[1]*v[0]);
 let witness=false;
 for(let i=1;i<P.length;i++){
  const [u,v]=P[i-1],[s,t]=P[i];
  if(u*t===s*v)continue;
  check(s*v-u*t>0,"ordering");
  check((s*v-u*t)*4356>=v*t,"length bound");
  // midpoint numerator m and denominator n; no floating-point fractions.
  let m=u*t+s*v,n=2*v*t;
  let x=mod(3*a*m,n),y=mod(3*b*m,n),z=mod((a+b)*m,n);
  if(0<2*x&&2*x<n&&0<2*y&&2*y<n&&n<2*z&&2*z<2*n){witness=true;break}
 }
 check(witness,"missing slope "+a+","+b);slopeCount++;
}
function validate(p,D,Q,d,y){
 const n=3*p,h=(p-1)/2,T=p+h,z=mod(-d*y,p),x=y+z;
 const A=[y,z];for(let j=1;j<=p-2;j++)A.push(x*pow(d,j,p)%p);
 const buckets=new Map();for(let v of D){let r=v%p;if(!buckets.has(r))buckets.set(r,[]);buckets.get(r).push(v)}
 const seq=A.map(r=>{check(buckets.has(r)&&buckets.get(r).length,"residue count");return buckets.get(r).pop()});
 check([...buckets.values()].every(B=>B.length===0),"leftovers");
 const base=(S,r)=>{let a=0,V=new Set();for(let u of S){V.add(a%r);a=(a+u)%n}check(V.size===r&&S.length===r&&new Set(S).size===r&&gcd(a,n)===r,"base path")};
 check(new Set([...D,...Q]).size===p+3,"disjoint");
 check([...D,...Q].every(v=>Number.isSafeInteger(v)&&v>=1&&v<=T),"difference range");
 for(let j=1;j<=h;j++)check(D.includes(3*j),"nonunit not covered");
 check(Q.includes(p),"nonunit p");base(seq,p);base(Q,3);return true;
}
function solve(p){
 const h=(p-1)/2,T=p+h,M=new Set(Array.from({length:h},(_,i)=>3*(i+1))),F=fac(p-1),
 units=Array.from({length:T},(_,i)=>i+1).filter(x=>x!==p&&x%3===p%3);
 for(let d=2;d<p-1;d++){if(!F.every(q=>pow(d,(p-1)/q,p)!==1))continue;
  for(let y=1;y<=h;y++){let z=p-d*y%p,x=y+z;if(z>h||z===y)continue;
   if(x<=h?x%3!==p%3:x%3===0)continue;
   for(let i=0;i<units.length;i++)for(let j=i+1;j<units.length;j++){
    let q1=units[i],q2=units[j];if((p+q1+q2)%p===0)continue;
    let D=[],flex=[],ok=true;
    for(let r=1;r<p;r++){
     let nr=r===x?0:(r===y||r===z?2:1),
       L=(r<=h?[r,r+p]:[r]).filter(w=>w!==q1&&w!==q2),m=L.filter(w=>M.has(w));
     if(L.length<nr||m.length>nr){ok=false;break}
     if(nr===2){D.push(...L);continue}if(nr===0)continue;
     if(m.length)D.push(m[0]);else{D.push(L[0]);if(L.length===2)flex.push([D.length-1,L[1]])}
    }
    if(!ok)continue;let s=D.reduce((a,b)=>a+b,0);
    if(s%3===0){if(!flex.length)continue;const [k,v]=flex[0];D[k]=v;s+=p}
    if(gcd(s,3*p)!==p)continue;
    validate(p,D,[p,q1,q2],d,y);return true;
   }
  }
 }return false;
}
let primeCount=0;
for(let p=11;p<=4356;p+=2) if(prime(p)){check(solve(p),"missing prime "+p);primeCount++}
check(primeCount===590&&slopeCount===127,"counts");
text({status:"PASS",primeCount,slopeCount});
