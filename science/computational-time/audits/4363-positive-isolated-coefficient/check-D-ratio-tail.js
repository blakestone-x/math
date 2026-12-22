
const SCALE=10n**15n, T=4000000n, t1=200000n, m0=3588n, m1=1946200n, DEN=1000000n; // m0=.003588, m1=1.9462
const ceil=(a,b)=>(a+b-1n)/b;
const root=n=>{if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let y=(x+n/x)/2n;if(y>=x)return x;x=y;}};
function aBound(n){let a=0n,p=1n;const target=n**3n;while(p<target){a++;p*=4n}return a}
let x=T,tot=0n,blocks=0;const STOP=T*(1n<<40n);
while(x<STOP){let y=x+2n*ceil(x,128n);let a=aBound(y),u=x-t1,count=(y-x)/2n;
 tot+=ceil(SCALE*8n*a*(m1+a*m0)*count,5n*DEN*u*root(u));x=y;blocks++;
}
let u=x-t1,a=aBound(2n*u+t1);
// >= actual tail kernel bound uses factor 1 instead of .8; geom 3.45,8.45,50.
let tailN=a*(m1+a*m0)*345n+(2n*m1+4n*a*m0)*845n+4n*m0*5000n;
let tail=ceil(SCALE*tailN,100n*DEN*root(u));
let wall=ceil(SCALE,root(T))+ceil(SCALE,T*root(T));tot+=tail+wall;
if(tot>=658n*SCALE/10000n)throw ["tail",String(tot)]; // <.0658
// Exact lower D_B using shifted origin -5.
const A_hi=408508n,ADen=100000n; // 2*2.00964+.0658 = 4.08508
const B_m0=75527n, B_neg=1200n, B_m1=187474000n, B_den=100000000n; // .00075527, .000012, 1.87474
const B_max_num=458n,B_max_den=1000000000n; // .000000458
const bNum=(B_max_den-28n*32n*B_max_num)*(2n*B_m1+10n*(B_m0-B_neg));
const bDen=B_max_den*B_den;
if(A_hi*bDen*100000n>=108780n*ADen*bNum)throw "ratio"; // target <1.08780
// Prove ratio < 2^.1215, enough for an explicit positive margin. Lower bound ln2>.69314, exp(t)>1+t+t²/2+t³/6
let xnum=1215n*69314n,xden=10000n*100000n;
let en=6n*xden**3n+6n*xnum*xden**2n+3n*xnum**2n*xden+xnum**3n,ed=6n*xden**3n;
if(en*100000n<=108780n*ed)throw "sign";
console.log({blocks,tail:Number(tot)/Number(SCALE),A_hi:Number(A_hi)/Number(ADen),B_lo:Number(bNum)/Number(bDen),ratio:Number(A_hi*bDen)/Number(ADen*bNum),exponentialLower:Number(en)/Number(ed)});
