"use strict";
const N = 100000, M = 900;
const eq = (a,b,what) => { if (a!==b) throw Error(what+": "+a+" != "+b); };
const spf=new Uint32Array(N+1);
for(let p=2;p<=N;p++) if(!spf[p]) for(let n=p;n<=N;n+=p) if(!spf[n]) spf[n]=p;
const gcd=(a,b)=>{while(b)[a,b]=[b,a%b]; return a;};
const W=new Uint32Array(N+1).fill(1);
for(let u=1;u*u<=N;u++) for(let v=u+1;u*v<=N && v*v<2*u*v+u*u;v++){
  if(gcd(u,v)===1) for(let m=u*v;m<=N;m+=u*v) W[m]++;
}
const T=new Uint32Array(N+1);
for(let m=1;m<=N;m++){
  let d=[1],j=m;
  while(j>1){
    let p=spf[j],a=0;
    do{j/=p;a++;}while(j%p===0);
    const base=d.slice();
    let q=1;
    for(let e=1;e<=2*a;e++){q*=p; for(const x of base)d.push(x*q);}
  }
  T[m]=d.filter(x=>(x+m)**2<2*m*m).length;
  eq(T[m],(d.length+1)/2-W[m],"reduced-ratio window at m="+m);
}
const arg=n=>n%2===0?n/2:n;
// Enumerate triangles without using the divisor formula or the central window.
const triangles=new Uint32Array(M+1);
for(let a=2;a<=M;a++) for(let b=1;b<a;b++){
  if((a-b)%2===0 || gcd(a,b)!==1) continue;
  const x=Math.min(a*a-b*b,2*a*b);
  for(let n=x;n<=M;n+=x) triangles[n]++;
}
for(let n=1;n<=M;n++)eq(triangles[n],T[arg(n)],"Euclid parameter count at n="+n);
// Also check the original parity interpretation on a full bounded n,k grid.
for(let n=1;n<=90;n++) for(let k=1;k<=180;k++){
  const t=n*(n+k);
  let count=0;
  for(let a=1;a<n;a++){
    const rem=t-a*(a+k), disc=k*k+4*rem, root=Math.floor(Math.sqrt(disc));
    if(root*root===disc && root>k && (root-k)%2===0)count++;
  }
  const h2=n*n+(n+k)**2, h=Math.floor(Math.sqrt(h2));
  eq(count%2,Number(h*h===h2),"ordered parity at n,k="+n+","+k);
}
const sums=[0n,0n,0n,0n];
for(let n=1;n<=N;n++){
  let t=BigInt(T[arg(n)]),q=1n;
  for(let i=0;i<sums.length;i++){q*=t;sums[i]+=q;}
}
eq(sums.join(","),"1521674,77414580,8470713500,1440914253576","raw moment totals");
console.log("PASS: "+N+" exact divisor/window comparisons; "+M+" Euclid triangle indices; 16200 original-equation parity checks.");
console.log("Raw moment totals, r=1,2,3,4: "+sums.join(", "));
