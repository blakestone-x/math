const gcd=(a,b)=>b?gcd(b,a%b):a;
const m=(a,b)=>((a%b)+b)%b;
let curves=0,collisions=0,included=0,left=0,right=0,both=0,vchecks=0,fiberPoints=0;
function pair(F,b,p,q){
  const D=F.reduce((s,z)=>s+Math.max(z,0),0);
  const T=Math.max(F[1],0)*p+Math.max(F[2],0)*q+Math.max(F[3],0)*b;
  const fibers=[];
  for(let X=0;X<=D;X++)for(let Y=0;Y<=D-X;Y++){
    const C=T-X*p-Y*q;
    if(C<0||C%b)continue;
    const Z=C/b;
    if(X+Y+Z<=D)fibers.push([D-X-Y-Z,X,Y,Z]);
  }
  if(fibers.length!==2)throw Error(JSON.stringify({F,b,p,q,fibers}));
  const key=q=>q.join(",");
  const e=F.map(z=>Math.max(z,0)),f=F.map(z=>Math.max(-z,0));
  const keys=fibers.map(key);
  if(!keys.includes(key(e))||!keys.includes(key(f)))throw Error("wrong endpoints");
  fiberPoints+=fibers.length;
}
for(let b=40;b<=130;b++)for(let A=3;A<=5;A++)for(let B=2;B<A;B++){
 if(gcd(A,B)!==1)continue;
 for(let p=1;p<b;p++)for(let q=p+1;q<b;q++){
  const a=A*p-B*q;if(a>=0||gcd(gcd(p,q),b)!==1)continue;
  const g=b/gcd(-a,b);
  if(g*(A+B)>Math.sqrt(b*1.1))continue;
  ++curves;
  let x=0;while(m(b/g-B*x,A))x++;
  let y=(b/g-B*x)/A;
  let j=0;while(j<g && m(p*(x+j*A)+q*(y-j*B),b))j++;
  if(j===g)throw Error("no unimodular companion");
  x+=j*A;y-=j*B;
  const lo=Math.ceil(-x/(g*A)),hi=Math.floor(y/(g*B)),L=b/(g*g*A*B);
  if(hi-lo+1<Math.floor(L))throw Error("not enough closed-interval vectors");
  const F=(x,y)=>{const z=-(p*x+q*y)/b;if(!Number.isInteger(z))throw Error("non-integer");return [-x-y-z,x,y,z]};
  if(b>g*g*(A+B)*(A+B)){
    pair(F(g*A,-g*B),b,p,q);++vchecks;
  }
  if((x+lo*g*A)===0)++left;
  if((y-hi*g*B)===0)++right;
  if((x+lo*g*A)===0&&(y-hi*g*B)===0)++both;
  for(let n=lo;n<=hi;n++){
    const X=x+n*g*A,Y=y-n*g*B;
    const f=F(X,Y);
    if(X<0||Y<0||f[0]>=0||f[3]>=0)throw Error("invalid quadrant");
    // All endpoints and a systematic sparse sample of strict interiors.
    if(X===0||Y===0){pair(f,b,p,q);++included;}
    else if((17*b+31*p+19*q+X+Y)%23===0){pair(f,b,p,q);++collisions;}
  }
 }
}
console.log({curves,vchecks,left,right,both,included,collisions,fiberPoints});
