// Exact checks of constant bounds and literal inversion windows, Node.js, no packages.
'use strict';const ok=(x,msg)=>{if(!x)throw Error(msg)},ip=(n,e)=>BigInt(n)**BigInt(e);
for(const [a,c] of [[9,8],[13,3],[39,2]]){const n=c*a**3-1;ok(n>4800&&n>500*a,'Gaussian cutoff');ok(ip(2,c*a)>400n*ip(n+1,2),'exterior');
 ok(ip(8,c*a)>ip(3,c*a)*ip(c*a**3,2)*ip(2,2*(a-1)),'phase cutoff');}
ok(2n*2000n**3n<3n*1999n**3n,'prime half-integer margin');
const S=1n<<96n;function atan(g){let l=0n,h=0n;for(let k=0;k<52;k++){const d=BigInt(2*k+1)*BigInt(g)**BigInt(2*k+1),v=S/d,w=(S+d-1n)/d;
 if(k%2){l-=w;h-=v}else{l+=v;h+=w}}const d=105n*BigInt(g)**105n;return [l,h+(S+d-1n)/d]}
const [l5,h5]=atan(5),[l239,h239]=atan(239),piL=16n*l5-4n*h239,piH=16n*h5-4n*l239;
let tests=0;for(const [a,p] of [[9,653],[10,809],[13,509]]){const n=a*p-1,b=Math.ceil(a/2),M=Math.ceil(a/2)-1,
 A=Array.from({length:M+1},()=>Array(b).fill(0n));let B=1n;
 for(let k=0;k<b*p;k++){const j=Math.floor(k/p);let z=B;for(let m=2;m<=M;m++){z*=B;A[m][j]+=z*BigInt(2*j+1===a?1:2)}B=B*BigInt(n-k)/BigInt(k+1)}
 for(let m=2;m<=M;m++){const t=BigInt(m-1),D=2n**BigInt(n*m);for(let i=0;i<2**(b-1);i++){const L=A[m].reduce((v,h,j)=>v+BigInt(i>>j&1?-1:1)*h,0n);ok(L>0n,'center sign');
 const BB=(2n*S)**t*D*D,HH=BigInt(m)*L*L;
 ok(BigInt(n-3)**t*piH**t*HH<BB&&BB<BigInt(n+3)**t*piL**t*HH,'literal Gaussian inversion');tests++}}}
console.log('literal binomial signed-block predictions passing |K-N|<3:',tests);
