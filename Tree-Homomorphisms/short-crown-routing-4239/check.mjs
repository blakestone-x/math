function check(m,groups,E){const D=groups.reduce((u,[n,d])=>u+n*d,0),SD=groups.reduce((u,[n,d,l,s])=>u+n*d*s,0); const dmax=Math.max(...groups.map(g=>g[1])); if(3*D<8*(m+dmax-2)||E*D<12*(D+SD)*m)throw Error("guard");const Z=BigInt(5*D*m), EZ=BigInt(E)*Z;
const corr=Array(m).fill(0n),ch=Array(m+1).fill(0n),maxActivation=Array(m).fill(0n);
let ops=0;
for (const [n,d,l,s,a,rootIsA,attachSameAsRoot] of groups) for(let aEven=0;aEven<2;aEven++){
  const left=!aEven,sink=left?0:m-1,dir=left?-1:1;
  const jump=e=>left?Math.max(0,e-d):Math.min(m-1,e+d);
  const k=Array(m).fill(1);let e=left?m-1:0;
  for(;e!==sink;e+=dir)k[jump(e)]+=k[e];
  for(e=0;e<m;e++){if(e===sink)continue;ops++;
    const j=jump(e), mass=BigInt(6*d*k[e]); if(mass>maxActivation[e])maxActivation[e]=mass;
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
if(corr.some(c=>c>6n*BigInt(D+SD)*BigInt(m)||c< -12n*BigInt(D+SD)*BigInt(m)))throw Error('row bounds');
const q=corr.map(c=>BigInt(5*E*D)-c);
for(let i=0;i<m;i++){if(2n*BigInt(E)*maxActivation[i]>q[i]||10n*BigInt(m)*q[i]<9n*EZ||5n*BigInt(m)*q[i]>6n*EZ)throw Error("probability");}
for(let i=0;i<=m;i++){const final=BigInt(E)*ch[i]-(q[i]??0n)-(q[i-1]??0n);if(i>0&&i<m&&(final<0n||ch[i]<12n*BigInt(D)))throw Error("interior");if((i===0||i===m)&&final*BigInt(m)<-BigInt(E)*EZ)throw Error("endpoint");}
return ops;}

let profiles=0, operations=0;
for(let m=3;m<=251;m+=2) {
 for(let s=0;s<4;s++){
 const short=Math.min(m-1,10), long=Math.min(m-1,51+(m%5)), v=Math.ceil(m/2);
 const gs=[[v,1,1,s,0,1,0],[v,short,short,2,1,0,short%2===0],[v,long,long,5,2,1,long%2===0]];
 operations+=check(m,gs,200*m);profiles++;
 }
}
for(let m=103;m<=603;m+=2) {
 const k=Math.floor((m-2)/3), u=Math.floor(k/10);
 const gs=[[u,1,1,2,1,1,0],[k-u,10,10,2,1,1,1]];
 operations+=check(m,gs,40*m);profiles++;
}
if(profiles!==751||operations!==731408)throw Error({profiles,operations});
console.log({profiles,operations});
