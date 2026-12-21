'use strict';
const assert=require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):a, abs=x=>x<0n?-x:x;
let instances=0,origins=0,maps=0,steps=0,opposite=0,clipped=0,oddOrigins=0;
const templates=[
 {L:90,Q:8,h:[8,20,32,46,60,72,82],att:0,kind:0,c:31},
 {L:111,Q:8,h:[9,21,32,45,57,69,83,95,107],att:1,kind:1,c:29},
 {L:126,Q:10,h:[12,24,36,48,62,77,91,106,118],att:0,kind:1,c:43},
 {L:137,Q:8,h:[],att:1,kind:0,c:36},
 {L:180,Q:12,h:[13,27,41,55,69,85,101,117,134,150,166],att:1,kind:0,c:13},
 {L:104,Q:8,h:[8,19,29,44,57,69,82,93,101],att:0,kind:2,c:17},
 {L:136,Q:10,h:[12,26,39,52,65,78,91,103,115,129],att:1,kind:2,c:19}
];
const Z=n=>Array(n).fill(0n), sgn=p=>p===0?-1:1;
for(const [m,flip] of [[129,0],[193,1],[257,0],[321,1]]){
 const A=templates.filter(x=>x.Q*x.Q<=m-1).map(x=>{
   const a=x.h.at(-1),N=x.kind?a+1:x.L,r=x.kind?x.L-a-(x.kind===2?1:0):0,Q=x.Q,s=Math.floor(Q/4);
   const d=Math.min(N-Q,m-1)&~1;
   assert(d>=Q*Q&&(!x.kind||r%2===0&&r<=Q));
   assert(x.h.slice(1).every((v,j)=>v-x.h[j]>=Q));
   assert(x.kind||!x.h.length||a<=x.L-Q);
   return {...x,att:x.att^flip,N,r,d,s,H:new Set((x.kind?x.h.slice(0,-1):x.h).map(v=>v+1))};
 });
 const mult=m;
 const D=A.reduce((a,x)=>a+x.c*mult*x.d,0),E=A.reduce((a,x)=>a+x.c*mult*(x.L+x.h.length),1000*m);
 let I=-1,S=1n,Lcm=1n;
 for(const x of A){
   I+=x.c*mult*(x.L%2*sgn(x.att^1)+x.h.reduce((a,h)=>a+sgn((x.att+h+1)%2),0));
   for(let b=1;b<=x.s;b++){const w=BigInt(x.s*b);S=S*w/gcd(S,w);}
   const w=BigInt(x.Q);Lcm=Lcm*w/gcd(Lcm,w);
 }
 const Qnum=A.filter(x=>x.H.size||x.kind===2).reduce((w,x)=>w+BigInt(x.c*mult*x.d)*(Lcm/BigInt(x.Q)),0n);
 assert(BigInt(Math.abs(I))*BigInt(D)*Lcm>=480n*BigInt(m)*Qnum && D>=32*m && E>=1000*m);
 const DL=Z(m),DJ=Z(m),ends=Z(m+1),trials=[], shared=new Map();
 for(const x of A){
  const {d,r,N,s,H}=x, tip=(x.att+N)%2, rrD=Z(m),rrJ=Z(m),armE=x.L+x.h.length;
  for(let i=1;i<m;i++){
    const dir=i%2?1:-1,j=dir>0?Math.min(m,i+d):Math.max(0,i-d),D0=Math.abs(i-j),p=D0-(N%2);
    const hub=i+(N%2)*dir, edge=Math.min(i,i+dir), tipAtLower=(i===edge), lowerParity=tipAtLower?tip:1-tip;
    const nS=Math.min(s,p), scale=S/BigInt(s*nS);
    const k=1+Math.floor((i%2?i-1:m-1-i)/d);
    const v=BigInt(3*d*k), mass=v*BigInt(x.c*mult);
    assert(i%2===j%2&&p>=1&&3*d*k<=6*m);
    if(j===0||j===m)ends[j]+=mass*BigInt(x.kind===2?2:1);
    if(x.kind===2)oddOrigins++;
    const key=edge+','+lowerParity;
    if(shared.has(key)&&shared.get(key)!==tip)opposite++;
    shared.set(key,tip);
    const Df=Z(m),Jf=Z(m);
    for(let b=0;b<=2*(s-1);b+=2)for(let at=p-nS+1;at<=p;at++){
      const walk=[hub];let now=hub;
      const go=y=>{assert(Math.abs(now-y)===1&&0<=y&&y<=m);walk.push(y);now=y;};
      for(let k0=0;k0<N-p-b;k0++)go(2*edge+1-now);
      for(let u=1;u<=p;u++){
       if(u===at){const y=now;for(let z=0;z<b/2;z++){go(y+dir);go(y);}}
       go(now+dir);
      }
      assert(walk.length===N+1&&walk[N]===j);
      const loweredA=(f)=>(f-i+tip)%2===0; 
      const add=(u,v,h=false)=>{
       const f=Math.min(u,v);Df[f]+=scale;steps++;
       if(h){Df[f]+=scale;steps++;Jf[f]+=BigInt(loweredA(f)?1:-1)*scale;}
      };
      for(let e=1;e<=N;e++)add(walk[e-1],walk[e],H.has(e));
      const a=walk[x.kind===2?N:N-1],u=a+r/2<=m?1:-1;
      for(let z=0;z<r/2;z++){add(a+u*z,a+u*(z+1));add(a+u*(z+1),a+u*z);}
      Df[edge]-=BigInt(armE)*scale;
      Jf[edge]-=BigInt((H.size+(x.kind===2?1:0))*(loweredA(edge)?1:-1))*scale;
      if(x.kind===2){
        const prev=walk[N-1],f=Math.min(prev,j);
        assert(Math.abs(prev-j)===1&&Math.abs(prev-i)%2===1); 
        Df[f]+=scale;steps++;
        if(j!==0&&j!==m) Jf[f]+=BigInt(prev<j?1:-1)*scale;
        else {assert(prev>0&&prev<m);clipped++;}
      }
      maps++;
    }
    assert(Df.reduce((a,b)=>a+b,0n)===0n);
    for(let f=0;f<m;f++){rrD[f]+=abs(Df[f]);rrJ[f]+=abs(Jf[f]);DL[f]+=mass*Df[f];DJ[f]+=mass*Jf[f];}
    trials.push([edge,lowerParity,v]);origins++;
  }
  assert(rrD.every(a=>a<=20n*BigInt(d)*S));
  assert(rrJ.every(a=>BigInt(x.Q)*a<=20n*BigInt(d)*S));
 }
 const bE=BigInt(E),bD=BigInt(D),absI=BigInt(Math.abs(I)),mD=BigInt(m)*bD;
 const q=DL.map(v=>bE*bD*S-v);
 const current=DJ.map(v=>-v);
 assert(q.reduce((a,b)=>a+b,0n)===mD*bE*S);
 for(let f=0;f<m;f++){
  assert(bE*bD*S===q[f]+DL[f]);
  assert(current[f]+DJ[f]===0n);
  assert(2n*(q[f]*absI-abs(current[f])*bE)>=bD*S*bE*absI);
  if(f>0)assert(3n*bD*S*bE>=q[f]+q[f-1]);
 }
 assert(7n*mD*S*bE>=q[0]+ends[0]*S*bE&&7n*mD*S*bE>=q[m-1]+ends[m]*S*bE);
 for(const [f,low,v] of trials){
  const p=q[f]*absI+(low===0?1n:-1n)*(I>0?1n:-1n)*current[f]*bE;
  assert(2n*v*S*bE*absI<=p);
 }
 instances++;
}
assert(opposite>0);
console.log({instances,origins,maps,steps,opposite,clipped,oddOrigins});
