// Exact BigInt two-step radial frog supermartingale certificate, d=6.
// Common denominator 7^9 * 59900; x^2=599/100.
const D=6,K=3,B=2,C=2;
const v=[358935,348272,339446,334973,324569,315956,315083,304894,296459,688389,667971,651113,650475,630446,613889,614917,595255,578985,1000000,970549,946230,950273,921309,897351,901515,873030,849429].map(BigInt);
const idx=(a,b,c)=>((a-1)*3+b)*3+c;
const p7=Array.from({length:10},(_,i)=>7n**BigInt(i));
const denom=p7[9]*59900n;
const choose=(a,r)=>{let z=1n;for(let i=1;i<=r;i++)z=z*BigInt(a-i+1)/BigInt(i);return z};
const bin=(a,r)=>choose(a,r)*6n**BigInt(a-r);
const cache=new Map();
function comps(a){if(cache.has(a))return cache.get(a);const out=[],ns=Array(7).fill(0);function en(i,left,ways){if(i===6){ns[i]=left;out.push([ns.slice(),ways]);return;}for(let k=0;k<=left;k++){ns[i]=k;en(i+1,left-k,ways*choose(left,k));}}en(0,a,1n);cache.set(a,out);return out;}
function g(a,b,c){b=Math.min(b,2);c=Math.min(c,2);let s=0n;while(a>0){let k=Math.min(a,3);s+=v[idx(k,b,c)];a-=k;}return s;}
for(let a=0;a<8;a++)for(let b=0;b<=2;b++)for(let c=0;c<=2;c++){if(g(a+1,b,c)<g(a,b,c))throw Error("a monotonic");if(b<2&&g(a,b+1,c)>g(a,b,c))throw Error("b monotonic");if(c<2&&g(a,b,c+1)>g(a,b,c))throw Error("c monotonic");}
const f=[358801n,59900n,10000n]; // e^{-theta relative displacement}: -2,0,+2
function row(a,b,c,mode){let S=0n;function add(z,bb,cc,ways,n,offset){if(!z)return;if(n>9)throw Error("denominator");S+=g(z,bb,cc)*ways*p7[9-n]*f[(offset+2)/2];}
for(const [ns,w] of comps(a)){
const first=mode==="root"?0:1;
const n=ns.map((r,j)=>r+(r>0&&(mode==="root"?j>=b:j>b)?1:0));
const tot=n.reduce((x,y)=>x+y,0);
const visited=b+ns.slice(mode==="root"?b:b+1).filter(r=>r>0).length;
for(let j=first;j<=6;j++){
  // Guaranteed original frogs and at most one phantom resident at child j.
  for(const [ss,ww] of comps(ns[j])){
    const hit=ss.slice(1).filter(z=>z>0).length;
    for(let h=1;h<=6;h++){
      const cc=hit-(ss[h]>0?1:0);
      if(n[j]===ns[j]){if(ss[h]) add(ss[h]+1,0,cc,w*ww,a+ns[j],2);}
      else{
        if(ss[h]) add(ss[h]+1,0,cc,w*ww*6n,a+ns[j]+1,2);
        add(ss[h]+2,0,cc,w*ww,a+ns[j]+1,2);
      }
    }
  }
}
if(mode==="root"){
  for(let r=1;r<=tot;r++) add(r,visited,0,w*bin(tot,r),a+tot,0);
}else{
  const other=tot-n[0];
  for(const [ss,ww] of comps(n[0])){
    const start=mode==="near"?1:2;
    const newS=ss.slice(start+c).filter(r=>r>0).length,visS=c+newS;
    for(let h=start;h<=6;h++)if(ss[h]) add(ss[h]+(h>=start+c?1:0),0,visS,w*ww,a+n[0],0);
    if(mode!=="near"&&ss[1]) add(ss[1],1,0,w*ww,a+n[0],-2);
    for(let r=0;r<=other;r++)if(r+ss[0]) add(r+ss[0],visited,visS,w*ww*bin(other,r),a+tot,0);
  }
}
}
return S;}
let worst=[];
for(const mode of ["generic","near","root"]){let maxN=0n,maxD=1n,label=[];for(let a=1;a<=3;a++)for(let b=0;b<=2;b++)for(let c=0;c<=2;c++){const S=row(a,b,c,mode), W=denom*v[idx(a,b,c)];if(S*10000n>=9995n*W)throw Error("contract failure "+[a,b,c,mode]);if(S*maxD>maxN*W){maxN=S;maxD=W;label=[a,b,c]}}worst.push({mode,label,n:maxN.toString(),d:maxD.toString(),ratio:Number(maxN)/Number(maxD)});}
console.log(JSON.stringify({result:"PASS",rows:81,denom:denom.toString(),worst}));
