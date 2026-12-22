// Run with Node 20+ (IEEE-754 binary64).
function check(){
const T=60000,t0=12000,U=2600,lo=-80,L=U-lo+1,r=14;
function insist(b,m){if(!b) throw Error(m);}
const scale=new Float64Array(L),bound=new Float64Array(L);
let a=1,c=1;
for(let k=0;k<-lo-1;k++)a*=2;
for(let k=0;k<-lo;k++)c*=.5;
for(let i=0;i<L;i++){scale[i]=a;bound[i]=c;a*=.5;c=Math.min(1,c*2);}
function run(A){
 let x=new Float64Array(L),y=x.slice(),v=0,m=0,m1=0;
 for(let j=lo+2;j<=0;j+=2)x[j-lo]=bound[j-lo];
 for(let n=1;n<=T;n++){
  for(let i=(n%2===0?2:1);i<L-1;i+=2){
   const b=x[i-1],d=x[i+1],s=scale[i],B=b*(4*s),D=d*s;
   const H=-6+D*(4-D),P=4+D*H,c4=.5*d*D*H;
   const correction=A?-(3/14)*b*B+(c4-.5*B*d*P)/28
      :-(7/28)*b*B+(2*c4-.5*d*D*P*P)/56;
   y[i]=Math.max(0,Math.min(bound[i],.5*(b+d)+correction));
  }
  if(n%2===0)v+=y[r-lo];
  [x,y]=[y,x];
  if(n===t0&&!A)for(let i=2;i<L-1;i+=2){m+=x[i];m1+=Math.max(0,i+lo)*x[i];}
 }
 return {v,m,m1};
}
const A=run(true),B=run(false);
insist(A.v>3.601&&B.v<3.361,"finite time sums");
insist(B.m<.0133&&B.m1<1.655,"initial moments");
// The four numerical tests above have the rigorous rounding and truncation
// budgets in theorem.md. All assertions below are exact rational arithmetic.
insist(108000n**3n<2n**52n&&48000n>219n**2n,"wall/dyadic cutoff");
insist(2n*71n**2n>100n**2n,"geometric factor");
insist(100n*100n<345n*29n,"S0 < 3.45");
insist(7100n*100n<845n*29n**2n,"S1 < 8.45");
insist(71n*171n*100n<50n*29n**3n,"S2 < 50");
const tailNumerator=82560n*345n+5248n*845n+56n*5000n;
insist(tailNumerator<1516n*219n*100n,"dyadic tail < 1.516");
insist(4n*1000000n<81n*60000n,"wall tail < .009");
insist(3362n+1516n+9n<4900n,"D_B < 4.9");
insist(56n*100n<16384n,"positive propagation above .99");
insist(238n*99n*1000n>48n*4900n*100n,"D_A / D_B > 1.048");
insist(28983403666n*1000n<1043n*27791657082n,"C_A / C_B < 1.043");
return {A,B};
}
console.log(check());
