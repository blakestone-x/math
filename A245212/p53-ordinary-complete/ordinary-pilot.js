'use strict';
// Exact pilot only p53 ordinary q67, frozen u67 e4. No other owner is accepted.
const fs=require('node:fs'),crypto=require('node:crypto');
const args=process.argv.slice(2),mode=args[0];
if(args.length!==2||(mode!=='model'&&mode!=='exact')||args[1]!=='67,67,4')throw Error('only model or exact 67,67,4');
const start=Date.now(),ck=(b,m)=>{if(!b)throw Error(m);};
const sha=x=>crypto.createHash('sha256').update(x).digest('hex');
const guard=()=>{ck(Date.now()-start<44000,'time');ck(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const ownerSHA='2bac7ffbb4758a7ef2f7b08b07657a67d3bde65a925a9e3025f3a2b707543942';
const qOwnerSHA='1861b90564bbdc021430a55a0a01459159b683a6026147dc6df26b660045826d';
const input=Buffer.alloc(41);let size=0,len;
while((len=fs.readSync(0,input,size,input.length-size,null))>0){size+=len;ck(size<input.length,'owner size');guard();}
const bytes=input.subarray(0,size);
ck(sha(bytes)===ownerSHA&&bytes.toString('ascii')==='67,4,53,4,6,8,17,119\n','immutable owner before any evaluation');
const [u,e,v,f,lo,hi,rb,pb]=bytes.toString('ascii').trimEnd().split(',').map(BigInt);
const n=x=>{const z=Number(x);ck(Number.isSafeInteger(z)&&BigInt(z)===x,'integer cast');return z;};
const bits=x=>{ck(x>0n,'bit length');return BigInt(x.toString(2).length);};
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,rm=71n;
let actual=0n;
const local=(p,k)=>{
 ck(k>0n&&k+1n<20000n,'strict materialization cap');
 if(k+1n>actual)actual=k+1n;
 const Y=p**k, U=(k+1n)*Y,S=(p*Y-1n)/(p-1n);
 return [(p*U-S)/(p-1n),S,U];
};
const [hu,su,uu]=local(u,e),[hv,sv,uv]=local(v,f);
const P=G*hu*hv,Q=J*su*sv,W=A*t*uu*uv,eta=W-P;
ck(u===67n&&e===4n&&v===53n&&f===4n&&eta>0n&&rMtests(),'one exact disjoint positive prefix');
function rMtests(){return rm>u&&rm>v&&rm>A&&rm>e+1n&&rm>f+1n;}
for(const D of [lo,hi]){
 const g=D*eta-Q,N=(D-1n)*P+Q;
 ck(g>0n&&N>(rm-1n)*g&&N<(1n<<rb)*g&&rb*(hi-1n)===pb,'candidate-free endpoint and bit guards');
}
const bounds={selector:'67,67,4',qOrderOwner:110,qOwnerSHA,ownerSHA,owner:[u,e,v,f,lo,hi,rb,pb].map(n)};
if(mode==='model'){
 guard();console.log(JSON.stringify({...bounds,mode,terminalTests:0,actualExponent:n(actual),rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));process.exit(0);
}
const gates={properFactor:0,notDivisibleR:0,zeroZ:0,bit:0,power:0,different:0},rows=[],residuals=[];
for(let D=lo;D<=hi;D++){
 guard();
 const d=D-1n,g=D*eta-Q,N=d*P+Q;
 const r=(N+g-1n)/g;
 ck(r>=rm&&bits(r)<=rb&&bits(r)*d<=pb&&(r-1n)*g<N&&N<=r*g,'owned exact recovery');
 let factor=0n;
 for(const j of [2n,3n,5n,7n,11n])if(r%j===0n){factor=j;break;}
 const mark=(gate,z=null,a=null,b=null)=>{gates[gate]++;rows.push([n(D),n(r),n(factor),gate,z===null?null:String(z),a===null?null:String(a),b===null?null:String(b)]);};
 if(factor){ck(1n<factor&&factor<r&&r%factor===0n,'proper divisor');mark('properFactor');continue;}
 if((P+Q)%r!==0n){mark('notDivisibleR');continue;}
 const w=r-1n,Z=w*Q-P;
 ck(!Z||Z%r===0n,'equivalent column congruence');
 if(!Z){mark('zeroZ',Z);continue;}
 if(d*(bits(r)-1n)>=bits(Z<0n?-Z:Z)){mark('bit',Z);continue;}
 ck(d+1n<20000n,'actual last exponent cap');
 const Y=r**d;
 ck(bits(Y)<=pb,'actual power bit bound');
 if(d>actual)actual=d;
 if(Z%Y!==0n){mark('power',Z);continue;}
 const [h,s,un]=local(r,d),theta=w*W-r*P;
 const a=P*h+Q*s-W*un,b=(r*Y-1n)*Z-w*D*Y*theta;
 const o=[n(u),n(e),n(v),n(f),n(r),n(d),String(a),String(b)];
 residuals.push(o);ck(b===w*w*a,'signed expression mismatch '+JSON.stringify(o));ck(a!==0n,'potential equality '+JSON.stringify(o));
 mark('different',Z,a,b);
}
ck(rows.length===3&&Object.values(gates).reduce((a,b)=>a+b,0)===3&&gates.different===residuals.length,'complete exact three-slot gate accounting');
const value={...bounds,mode,slots:rows.length,gates,actualExponent:n(actual),rows,residuals};
const digest=sha(JSON.stringify(value)+'\n');
guard();console.log(JSON.stringify({...value,digest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
