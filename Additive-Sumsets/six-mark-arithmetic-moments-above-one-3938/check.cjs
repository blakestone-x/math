"use strict";
const assert=(c,m)=>{if(!c)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const norm=a=>a.reduce((s,x)=>s+x*x,0);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const prim=a=>a.reduce(gcd,0)===1;
const wedge=(a,b)=>a.flatMap((x,i)=>a.slice(i+1).map((_,r)=>x*b[i+r+1]-a[i+r+1]*b[i]));
const box=(r)=>Array.from({length:(2*r+1)**4},(_,i)=>Array.from({length:4},()=>{const x=i%(2*r+1)-r;i=Math.floor(i/(2*r+1));return x;}));
const B=box(2), V=box(2);
let wedges=0,cones=0,unitLifts=0,marks=0,alternateOrders=0;
for(const a of B.filter(prim)){
  const aa=norm(a);
  for(const v of V){
    assert(norm(wedge(a,v))===aa*norm(v)-dot(a,v)**2,"dual projection / area");
    wedges++;
  }
  for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){
    const rest=a.map((_,k)=>k).filter(k=>k!==i&&k!==j);
    const [k,l]=rest,s=a[k]**2+a[l]**2;
    const c=[0,0,0,0];
    if(s){
      c[i]=s;c[j]=s;c[k]=-(a[i]+a[j])*a[k];c[l]=-(a[i]+a[j])*a[l];
      assert(dot(a,c)===0&&norm(c)*s<=3*s*s*aa,"cone target");
    }else{c[k]=1;assert(dot(a,c)===0,"axial target");}
    cones++;
  }
}
for(let n=2;n<=64;n++)for(let b=n;b<=100;b++)for(let e=1;e<=n;e++)if(n%e===0)
 for(let f=0;f<e;f++){
  let hcount=0;
  for(let h=0;h<e;h++)if(gcd(h,e)===1&&((h*f-b)%e===0))hcount++;
  assert(hcount<=gcd(n,b),"unit count");
  unitLifts++;
 }
for(let b=5;b<=15;b++) for(let p=1;p<b;p++)for(let q=p+1;q<b;q++)for(let r=q+1;r<b;r++)for(let s=r+1;s<b;s++){
 if(gcd(gcd(gcd(gcd(p,q),r),s),b)!==1)continue;
 const P=[0,p,q,r,s,b];
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  const n=P[j]-P[i], C=P.filter((_,u)=>u!==i&&u!==j).map(x=>x-P[i]);
  assert(C.reduce(gcd,n)===1,"exact alternate index");
  if(i>0&&j<5)assert(C[3]-C[0]===b,"endpoint difference");
  else if(i===0&&j<5)assert(C[3]===b,"far endpoint coefficient");
  else if(i>0&&j===5)assert((C[0]+b)%n===0,"near endpoint coefficient");
  alternateOrders++;
 }
 marks++;
}
console.log({wedges,cones,unitLifts,marks,alternateOrders});