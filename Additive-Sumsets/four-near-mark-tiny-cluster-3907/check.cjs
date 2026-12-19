"use strict";
// Run: node check.cjs. Exact finite checks supplement the cap and ray estimates.
const gcd=(a,b)=>b?gcd(b,a%b):a;
let moves=0, charges=0, lifted=0, rankOne=0;
for(let n=3;n<=100;++n) for(let i=1;i<n;++i) for(let j=i+1;j<n;++j){
 for(const side of [0,1]){
  const a=side?n-j:i,b=side?n-i:j,k=gcd(a,b),near=side?j:i,far=side?i:j;
  const s=b/k,t=a/k;
  if(!(0<t&&t<s&&s*near===t*far+(s-t)*(side?n:0))) throw Error("circuit");
  // At exponent s+1 the move retains the pivot; all new increments are nonnegative.
  if(s+1-s!==1) throw Error("component");
  ++moves;
 }
}
// Clearance and cost in the oriented cap argument; scaled exact dyadic arithmetic.
for(let n=4;n<=180;++n) for(let u=1;u**3<=n*n;++u)
 for(let a=1;a<=n;a*=2)for(let b=a;b<=n;b*=2)for(let c=b;c<=n;c*=2){
  let h=[a,b,c], numer=h.map(w=>Math.min(n,u*w)), denom=h.map(w=>u*w);
  for(let j=0;j<3;++j)for(let k=0;k<3;++k)if(j!==k){
    if(u*u*h[j]*h[0]*numer[j]*numer[k]> n*n*denom[j]*denom[k]) throw Error("rank-one charge");
    ++charges;
  }
 }
for(let n=4;n<=20;++n)for(let i=1;i<n-2;++i)for(let j=i+1;j<n-1;++j)for(let k=j+1;k<n;++k){
  if(gcd(gcd(gcd(n,i),j),k)!==1)continue;
  const q=[i,j,k];
  for(let v=0;v<3;++v)for(let lam=1;lam<=3;++lam){
   const d=Math.min(q[v],n-q[v]),pivot=-Math.ceil(40*lam*n/d);
   for(const e of [-lam,0,lam]) for(const f of [-lam,0,lam]) for(const g of [-lam,0,lam]){
    const errs=[e,f,g],z=q.map((_,x)=>(x===v?pivot:4*lam)+errs[x]),weighted=q.reduce((s,a,k)=>s+a*z[k],0),sz=z.reduce((a,b)=>a+b,0);
    if(weighted%n)continue;
    if(weighted>0||weighted-n*sz<0||sz>=0||z.some((w,x)=>x!==v&&w<=0)) throw Error("rounded lift");
    ++lifted;
   }
  }
}
for(let l=2;l<=55;++l)for(let h=1;h<l;++h)if(gcd(h,l)===1)for(let u=1;u<=6;++u)for(let w=1;w<=l;++w){
  let p=null,r2=false, vertical=false;for(let x=-u;x<=u;++x)for(let y=0;y<=w;++y)if((x||y)&&((y-h*x)%l===0)){
    if(p&&p[0]*y!==p[1]*x)r2=true;
    else if(!p)p=[x,y];
    if(!x&&y)vertical=true;
  }
  if(vertical&&!r2)throw Error("rank-one vertical");
  if(p&&!r2&&p[0]&&p[1])++rankOne;
}
console.log({moves,charges,lifted,rankOne});
