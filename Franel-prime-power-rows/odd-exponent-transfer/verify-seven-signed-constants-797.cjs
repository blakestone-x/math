"use strict";
const assert=require("node:assert/strict");
const R=[[0n,1n],...[1,2,3].map(j=>[7n**7n,128n*BigInt(j)**BigInt(j)*BigInt(7-j)**BigInt(7-j)])];
const rate=(j,a,b,upper)=>{const [n,d]=R[j];const x=a**7n*d,y=b**7n*n;assert(upper?x>y:x<y);};
for(const [j,a,b,U] of [[1,71n,75n,30n],[2,870n,909n,40n],[3,9877n,9898n,800n]]){
 rate(j,j===1?75n:b,j===1?100n:j===2?1000n:10000n,false);
 assert(84n*U*a**(7n*U-1n)<b**(7n*U-1n));
 assert((U+1n)*a**7n<U*b**7n);
}
assert(2n*71n**2n>100n**2n);assert(4n*87n**2n>3n*100n**2n);
const xx=333n,yy=2120n;
assert(10000n*(24n*yy**4n-12n*xx**2n*yy**2n+xx**4n)<9877n*24n*yy**4n);
const data=[
 [1,3n,20n,850n,754n,1000n,126n,11n],
 [2,4n,40n,918n,910n,1000n,252n,120n],
 [3,12n,200n,99110n,98982n,100000n,1260n,1000n],
 [3,11n,50000n,989819n,989814n,1000000n,315000n,420000n]
];
for(const [j,m,h,a,b,c,D,U] of data){
 const x=355n*h+113n*m,y=2n*m*113n*h; // x/y = (355/(113m)+1/h)/2
 assert(c*(720n*y**6n-360n*x**2n*y**4n+30n*x**4n*y**2n-x**6n)>a*720n*y**6n);
 rate(j,b,c,true);assert(D*113n>710n*h);
 if(j===3&&m===11n){
  assert(20n*a**100000n>33n*b**100000n);
  const k=(7n*U-1n)/100000n;
  assert(33n**k>3n*D*20n**k);
 }else assert(a**(7n*U-1n)>3n*D*b**(7n*U-1n));
}
console.log(JSON.stringify({tailThresholds:[30,40,800],fourierThresholds:[11,120,1000,420000],passed:true}));
