const S=1n<<64n,R=40;const pow=(x,k)=>x**BigInt(k);const ceil=(x,y)=>(x+y-1n)/y;const div=(x,y)=>x/y;const clamp=x=>x<0n?0n:x;
const laws=[[[2,0,3],[1,4,1],[0,1,24]],[[2,0,7],[0,8,1],[0,1,48]]];let out=[];
for(let i=0;i<2;i++){
const L=laws[i],den=i?56:28, low=i?"27791657082":"28983403648",hi=i?"27791657099":"28983403666";
let g=Array(R+1).fill((Number(low)+Number(hi))/2e11);g[0]=1;
for(let t=0;t<18000;t++)for(let r=1;r<R;r++)g[r]=2**r*L.reduce((z,[m,n,w])=>z-w*Math.expm1((m?m*Math.log1p(-g[r-1]*2**(1-r)):0)+(n?n*Math.log1p(-g[r+1]*2**(-1-r)):0)),0)/den;
const q=g.map(x=>BigInt(Math.round(x*Number(S))));const e=ceil(S,10n**9n),eps=ceil(20n*S,10n**15n);
if(q[0]!==S||q.some(x=>x<0n||x>S)||q[R]-e>BigInt(low)*S/10n**11n||q[R]+e<ceil(BigInt(hi)*S,10n**11n)+448n*(S>>BigInt(R)))throw Error("boundary");
let J=[S,S],E=[S,S],max=0;
for(let r=1;r<R;r++){
let x=S<<BigInt(r-1), y=S<<BigInt(r+1), da=pow(x,2)*pow(y,8), c=BigInt(den)*da;
let n=L.reduce((a,[m,k,w])=>a+BigInt(w)*(da-pow(x-q[r-1],m)*pow(y-q[r+1],k)*pow(x,2-m)*pow(y,8-k)),0n);
let error=(n*S<<BigInt(r))-q[r]*c;if(error<0n)error=-error;if(error>eps*c)throw Error("residual");
const coeff=(bright,high)=>{
let u=q[r-1]+(high?-1n:1n)*(e+eps*BigInt((r-1)*(R-r+1))),v=q[r+1]+(high?-1n:1n)*(e+eps*BigInt((r+1)*(R-r-1)));
u=u<0n?0n:u>S?S:u;v=v<0n?0n:v>S?S:v;
let z=L.reduce((a,[m,k,w])=>{let cnt=bright?m:k;if(!cnt)return a; m-=+bright;k-=+!bright;
return a+BigInt(w*cnt)*pow(x-u,m)*pow(y-v,k)*pow(x,2-m)*pow(y,8-k);},0n);
return bright?(high?ceil(2n*S*z,c):2n*S*z/c):(high?ceil(S*z,2n*c):S*z/(2n*c));};
let [a,A,b,B]=[coeff(true,false),coeff(true,true),coeff(false,false),coeff(false,true)];
E=[(a*E[0]+clamp(S-A-B)*J[0])/B,ceil(A*E[1]+clamp(S-a-b)*J[1],b)]; J=[J[0]+E[0],J[1]+E[1]];
}
let jmin=S*J[0]/E[1],jmax=ceil(S*J[1],E[0]),tm=S>>BigInt(R);
let ll=BigInt(R)*S-jmax, lu=BigInt(R)*S-(S-56n*BigInt(R+1)*tm)*jmin/S+28n*BigInt(2*R+6)*tm;
out.push([Number(ll)/Number(S),Number(lu)/Number(S)]);
const claims=i?[207157203n,207157274n]:[216108249n,216108317n];if(ll*100000000n<=claims[0]*S||lu*100000000n>=claims[1]*S)throw Error("lambda claims");
}console.log(out);