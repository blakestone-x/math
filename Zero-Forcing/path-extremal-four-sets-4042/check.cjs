// JavaScript integer certificate; no graph enumeration. Valid for Node or V8.
const C=(n,k)=>{if(n<k||k<0)return 0;let a=1;for(let j=1;j<=k;j++)a=a*(n+1-j)/j;return a;};
function* parts(total,len,min,max){
 if(!len){if(!total)yield [];return;}
 for(let x=min;x<=max&&x*len<=total;x++)
   for(const tail of parts(total-x,len-1,x,max))yield [x,...tail];
}
function lowI4(ls){
 let a=[1,0,0,0,0];
 for(const l of ls){const b=[0,0,0,0,0];for(let i=0;i<=4;i++)for(let j=0;i+j<=4;j++)b[i+j]+=a[i]*C(l-j+1,j);a=b;}
 return a[4];
}
function highUpper3(h,L,p,r,n){
 const budget=2*p,a=r>=2?0:r===1?Math.min(L,n-4):n-4;
 let f=Array(budget+1).fill(-Infinity);f[0]=0;
 for(let j=0;j<h;j++){const g=Array(budget+1).fill(-Infinity);
   for(let u=0;u<=budget;u++)for(let t=0;t<=L&&u+t<=budget;t++)
    g[u+t]=Math.max(g[u+t],f[u]+3*a*Math.max(0,3-2*t)-2*(n-4)*C(t,2));
   f=g;
 }
 return f[budget];
}
function stalledLower(h,L,p){
 const i=(available,k)=>C(available-(p===L?0:k-1),k);
 let m=Infinity;
 for(const ls of parts(L,p,1,L)){
  const a4=lowI4(ls),low2=ls.filter(x=>x===1).length,low1=2*(p-low2);
  const B3=low2*C(h-2,3)+low1*C(h-1,3)+(L-low1-low2)*C(h,3);
  for(const ts of parts(2*p,h,0,L)){
   let z=a4,f0=0,f1=0;
   for(let a=0;a<h;a++){
    const t=ts[a];z+=i(L-t,3);
    for(let b=0;b<a;b++)z+=i(L-t-ts[b],2);
    if(t===0)f0++;if(t===1)f1++;
   }
   z+=Math.max(0,B3-3*L*f0-(L-1)*f1);
   z+=Math.max(0,C(h,4)-Math.max(3*(h-4),4)*f0-Math.max(h-3,1)*f1);
   m=Math.min(m,z);
  }
 }
 return m;
}
function run(){
 const rows=[];
 for(let n=10;n<=26;n++){
  const pathFail=C(n-5,4),pathForce=C(n,4)-pathFail;
  let structural=0,upper=0,lower=0;const failed=[];
  for(let h=1;h<n;h++){
   const L=n-h;
   for(let p=1;p<=Math.min(L,h+2);p++){
    const E=L+p,r=Math.max(0,p-h+1);
    structural++;
    const b=3*E*C(n-2,2)-2*(C(E,2)+(n-4)*L)+highUpper3(h,L,p,r,n);
    if(b<3*(pathForce+1)){upper++;continue;}
    const l=stalledLower(h,L,p);
    if(l>=pathFail){lower++;continue;}
    failed.push([h,p,b,l]);
   }
  }
  if(failed.length)throw Error(JSON.stringify({n,failed}));
  rows.push([n,structural,upper,lower]);
 }
 return rows;
}
console.log(JSON.stringify(run()));
