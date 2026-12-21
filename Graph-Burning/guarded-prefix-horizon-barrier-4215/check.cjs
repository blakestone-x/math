'use strict';
const A=b=>{if(!b)throw Error('assert')};
let guards=0,tail=0;
for(let t=1600;t<=4000;t+=31)for(let T of [0,Math.floor(t/5),t,2*t,4*t])for(let k of [2*t,4*t,6*t,8*t,12*t]){
 let m=Math.ceil(Math.sqrt(t)),a=Math.ceil(k/m),R=2*t-2*m-1+T,D=2*R+a+t+2,n=t*t;
 if(2*t+m*D>n || 2*R+1-a-3<k)continue;
 A(R>=a-1);
 let first=R+t, prevHigh=-1;
 for(let j=0;j<m;j++){
  let x=first+j*D,low=x-R,high=x+a-1+R;
  A(low>=t&&high<n-t);
  if(j)A(low-prevHigh>t);
  A(2*R+1-a-3>=k);
  prevHigh=high;
 }
 // Minimum sum of two final radii at distinct rounds through m+1.
 let radii=(t-m)+(t-m-1);A(R-radii-1<T);
 guards++;
}
for(let q=3;q<=400;q++)for(let M of [2*q,3*q,4*q,5*q,7*q,20*q]){
 const s=q-1,cap=Math.min(9*s-13,Math.floor(M*M/q)),L=cap-(cap%2===0?1:0);
 A(L>0&&L%2===1&&M*M-s*L>=L);A(s*L<(3*s-2)**2);
 tail++;
}
console.log({guards,tail});