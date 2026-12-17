"use strict";
const rat=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let a=n<0n?-n:n,b=d;while(b){[a,b]=[b,a%b]}return [n/a,d/a]};
const add=([a,b],[c,d])=>rat(a*d+b*c,b*d),sub=([a,b],[c,d])=>rat(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>rat(a*c,b*d),div=([a,b],[c,d])=>rat(a*d,b*c);
const pow=([a,b],p)=>p<0?pow([b,a],-p):rat(a**BigInt(p),b**BigInt(p));
const gt=([a,b],[c,d])=>a*d>b*c;
const ONE=rat(1),pl=rat(31415926,10000000),pu=rat(31415927,10000000),rho=rat(999,1000);
function atanInv(m,n){let s=rat(0);for(let k=0;k<n;k++)s=add(s,rat(k%2?-1:1,BigInt(2*k+1)*BigInt(m)**BigInt(2*k+1)));return s}
function check(x){if(!x)throw Error("failed")}
check(gt(sub(mul(rat(16),atanInv(5,12)),mul(rat(4),atanInv(239,5))),pl));
check(gt(pu,sub(mul(rat(16),atanInv(5,13)),mul(rat(4),atanInv(239,4)))));
const S=10n**11n,N=2000n;
function sqrt(n){if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let y=(x+n/x)/2n;if(y>=x)return x;x=y}}
function integral(u,e){let [a,b]=u,sum=0n,D=2n*b*N,dd=D*D;for(let i=0n;i<N;i++){let j=2n*a*N+(b-a)*(2n*i+1n),K=dd-j*j;sum+=sqrt(S*S*K**BigInt(e)/dd**BigInt(e))}let err=mul(rat(42,24n*N*N),pow(sub(ONE,u),3));return [sub(rat((b-a)*sum,b*N*S),err),add(rat((b-a)*(sum+N),b*N*S),err)]}
function anchor(i,U,V){let q=rat(i,10000),x=div(sub(ONE,pow(q,2)),add(ONE,pow(q,2))),z=div(mul(rat(2),q),add(ONE,pow(q,2))),R=div(z,x);
 let [,Hx]=integral(x,7),[,Hz]=integral(z,7),[J]=integral(z,5);
 let c=mul(div(rat(128,35),pl),add(Hx,mul(pow(R,8),Hz)));
 let b8=mul(mul(pow(rat(16,15),8),pow(rat(24),7)),mul(pow(pu,-4),mul(pow(R,56),pow(J,8))));
 check(gt(U,c));check(gt(b8,pow(V,8)));
}
const vals=[null,null,[1,1,1],[9,2,1],[8,1,2],[625,12,2],[243,2,3],[823543,840,3],[65536,24,4]];
function C(k){let [a,b,e]=vals[k];return mul(rat(a,b),pow(pu,e))}

const table=[[6100,103916,666441,8,0],[6166,108783,687083,8,6],[6217,112624,703037,8,6],[6257,115686,715543,8,6],[6289,118166,725541,7,6],[6316,120279,733969,7,6],[6339,122094,741142,7,5],[6359,123684,747374,7,5],[6376,125043,752667,7,5],[6391,126249,757332,7,5],[6403,127218,761062,6,5],[6415,128190,764790,6,5],[6427,129166,768514,6,5],[6439,130145,772236,6,5],[6451,131128,775955,6,5],[6463,132115,779670,6,5],[6474,133023,783073,6,5],[6485,133934,786474,6,5],[6496,134847,789871,6,5],[6507,135764,793265,6,5],[6518,136684,796656,6,5],[6529,137606,800044,6,5],[6539,138448,803121,6,5],[6549,139291,806195,6,5],[6559,140138,809266,5,5],[6570,141071,812641,5,5],[6584,142264,816930,5,5],[6600,143632,821825,5,5],[6619,145265,827627,5,5],[6641,147167,834329,5,4],[6668,149516,842531,5,4],[6700,152322,852215,5,4],[6739,155773,863962,5,4],[6795,160789,880715,4,4],[6883,168808,906741,4,4],[7022,181804,947005,3,3],[7172,196250,989128,2,0],[7250,203922,1010424,2,0]];
let prev, prevI=0, counter=0;
for(const [i,u,v,k,j] of table){
 check(i>prevI&&i>0&&i<10000);prevI=i;
 const U=rat(u,1000000),V=rat(v,1000000);
 anchor(i,U,V);counter+=2;
 if(prev===undefined)check(k===8&&j===0&&gt(pow(mul(rho,V),8),mul(C(8),pow(U,7))));
 else {
  const h=mul(rho,prev),f=mul(C(k),pow(U,k-1));
  if(j===0)check(gt(pow(h,8),f));
  else {
   const m=div(pow(h,8),f),t=mul(div(pu,rat(2)),sub(ONE,m));
   const lam=sub(sub(ONE,mul(rat(7,k-1),t)),mul(rat(7,6),pow(t,3)));
   check(gt(m,rat(0))&&gt(ONE,m)&&gt(lam,rat(0)));
   check(gt(mul(pow(h,2*j),pow(lam,8-j)),pow(mul(C(j),pow(U,j-1)),2)));
  }
 }
 counter++;prev=V;
}
check(gt(mul(rho,prev),ONE));
console.log("PASS: "+(counter+3)+" main rational guards in the eight-dimensional theorem.");
