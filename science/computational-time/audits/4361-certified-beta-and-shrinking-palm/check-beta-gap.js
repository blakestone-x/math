
const S=1n<<64n,B=26,R=42,N=B+R+1,denA=28,denB=56;
const laws=[[[2,0,3],[1,4,1],[0,1,24]],[[2,0,7],[0,8,1],[0,1,48]]];
const PH=1024,lo=512,hi=1024,epsNum=1n,epsDen=1000000000n;
function pow(x,n){return x**BigInt(n)}
function approximate(j,i,prev){
 const a=j/PH,law=laws[i],den=i?denB:denA, z=-Math.log2(a), q=prev?prev.slice():Array.from({length:N},(_,k)=>Math.max(0,k-B+z));
 q[0]=0;q[N-1]=q[N-2]+1;
 const cap=k=>2**(k-B)/a;
 function force(k,q){
  const s=a*2**(B-k),u=Math.max(0,Math.min(1,2*s*q[k-1])),v=Math.max(0,Math.min(1,.5*s*q[k+1]));
  return -law.reduce((sum,[b,d,c])=>sum+c*Math.expm1((b?b*Math.log1p(-u):0)+(d?d*Math.log1p(-v):0)),0)/(den*s)
 }
 if(!prev){for(let t=0;t<25000;t++){for(let k=1;k<N-1;k++)q[k]=force(k,q);q[N-1]=q[N-2]+1}}
 else {
 for(let k=1;k<N;k++)q[k]=Math.min(cap(k),Math.max(0,q[k]));
 for(let it=0;it<15;it++){
  const l=Array(N).fill(0),d=Array(N).fill(1),r=Array(N).fill(0),v=Array(N).fill(0);
  for(let k=1;k<N-1;k++){
   const s=a*2**(B-k),x=Math.max(0,1-2*s*q[k-1]),y=Math.max(0,1-.5*s*q[k+1]);
   l[k]=-2*law.reduce((sum,[b,c,w])=>sum+(b?w*b*x**(b-1)*y**c:0),0)/den;
   r[k]=-.5*law.reduce((sum,[b,c,w])=>sum+(c?w*c*x**b*y**(c-1):0),0)/den;
   v[k]=force(k,q)-q[k];
  }
  l[N-1]=-1;v[N-1]=1+q[N-2]-q[N-1];
  for(let k=1;k<N;k++){let m=l[k]/d[k-1];d[k]-=m*r[k-1];v[k]-=m*v[k-1];}
  for(let k=N-1;k>=1;k--){v[k]=(v[k]-(k+1<N?r[k]*v[k+1]:0))/d[k];q[k]=Math.min(cap(k),Math.max(0,q[k]+v[k]));}
 }
 }
 return q;
}
let prev=[null,null],min=1e9,max=-1e9,errs=0,maxResid=0;
for(let j=lo;j<=hi;j++){
 let Q=[];
 for(let i=0;i<2;i++){
  const a=j/PH,law=laws[i],den=BigInt(i?denB:denA),q=approximate(j,i,prev[i]);prev[i]=q;
  const qs=q.map((v,k)=>{let n=k-B, num=BigInt(PH)*S*(n>=0?1n<<BigInt(n):1n),dd=BigInt(j)*(n<0?1n<<BigInt(-n):1n),cap=num/dd,z=BigInt(Math.round(v*Number(S)));return z<0n?0n:z>cap?cap:z});
  if(qs[0]!==0n)throw "boundary";
  qs[N-1]=qs[N-2]+S;
  for(let k=1;k<N-1;k++){
   const n=k-B,sn=BigInt(j)*(n<0?1n<<BigInt(-n):1n),sd=BigInt(PH)*(n>=0?1n<<BigInt(n):1n),P=2n*sd*S,a=P-4n*sn*qs[k-1],b=P-sn*qs[k+1];
   if(a<0n||b<0n||a>P||b>P)throw "domain";
   const pp=pow(P,10),nn=law.reduce((sum,[x,y,w])=>sum+BigInt(w)*(pp-pow(a,x)*pow(b,y)*pow(P,10-x-y)),0n);
   const d=den*pp*sn,er=qs[k]*d-nn*sd*S,e=er<0n?-er:er;
   if(e*epsDen>epsNum*S*d)throw ["resid",j,i,k,Number(e)/Number(S*d)];
  }
  Q.push(qs[N-1]);
 }
 const gap=Q[0]-Q[1];
 if(gap*1000000000n<32477000n*S||gap*1000000000n>32477020n*S)throw ["gap",j,Number(gap)/Number(S)];
 min=Math.min(min,Number(gap)/Number(S));max=Math.max(max,Number(gap)/Number(S));
}
console.log({phases:hi-lo+1,gap:[min,max]});
