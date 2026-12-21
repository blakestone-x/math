function check(m,groups,E){const D=groups.reduce((u,[n,d])=>u+n*d,0),SD=groups.reduce((u,[n,d,l,s])=>u+n*d*s,0); if(D<16*m||E*D<72*(D+SD)*m)throw Error("guard");const Z=BigInt(D*m), EZ=BigInt(E)*Z;
const corr=Array(m).fill(0n),ch=Array(m+1).fill(0n),maxActivation=Array(m).fill(0n);
let ops=0;
for (const [n,d,l,s,a,rootIsA,attachSameAsRoot] of groups) for(let aEven=0;aEven<2;aEven++){
  const left=!aEven,sink=left?0:m-1,dir=left?-1:1;
  const jump=e=>left?Math.max(0,e-d):Math.min(m-1,e+d);
  const k=Array(m).fill(1);let e=left?m-1:0;
  for(;e!==sink;e+=dir)k[jump(e)]+=k[e];
  for(e=0;e<m;e++){if(e===sink)continue;ops++;
    const j=jump(e), mass=BigInt(3*d*k[e]); if(mass>maxActivation[e])maxActivation[e]=mass;
    const w=BigInt(n)*mass;
    const aAt=x=>x+((x&1)!==(aEven?0:1)?1:0);
    const fromA=aAt(e),toA=aAt(j),fromB=2*e+1-fromA,toB=2*j+1-toA;
    ch[fromA]-=w*BigInt(a);ch[toA]+=w*BigInt(a);ch[fromB]+=w*BigInt(a+1);ch[toB]-=w*BigInt(a+1);
    const tip=rootIsA?toA:toB;
    const from=Boolean(rootIsA)===Boolean(attachSameAsRoot)?fromA:fromB;
    const dist=Math.abs(tip-from);if(dist>l||(l-dist)%2)throw Error("stem");
    corr[e]-=w*BigInt(dist+s);corr[j]+=w*BigInt(s);
    for(let z=Math.min(tip,from);z<Math.max(tip,from);z++)corr[z]+=w;
  }
}
if(corr.reduce((a,b)=>a+b,0n)!==0n)throw Error("load");
const q=corr.map(c=>BigInt(E*D)-c);
for(let i=0;i<m;i++){if(2n*BigInt(E)*maxActivation[i]>q[i]||4n*BigInt(m)*q[i]<3n*EZ||4n*BigInt(m)*q[i]>5n*EZ)throw Error("probability");}
for(let i=0;i<=m;i++){const final=BigInt(E)*ch[i]-(q[i]??0n)-(q[i-1]??0n);if(i>0&&i<m&&final<0n)throw Error("interior");if((i===0||i===m)&&final*BigInt(m)<-BigInt(E)*EZ)throw Error("endpoint");}
return ops;}
let tests=0,ops=0;
for(let m=3;m<=601;m+=2){let gg=[[Math.ceil(m/3),Math.min(m-1,82),101,2,1,1,0],[Math.ceil(m/4),Math.min(m-1,95),100,3,2,0,1],[Math.ceil(m/6),Math.min(m-1,120),121,5,0,1,0]];if(gg.reduce((u,[n,d])=>u+n*d,0)<16*m)continue;ops+=check(m,gg,m*600);tests++}
for(let m=503;m<=701;m+=2){const n=Math.floor((m-2)/3);ops+=check(m,[[n,Math.min(999,m-1),1000,2,1,1,1]],1002*n+2*n-2);tests++}
if(tests!==391||ops!==661460)throw Error("unexpected replay count");
