// Exact doubled (two-orientation) load and charge replay.
function verify(m,w){
 const D=w.length,P=D-m,a=(D-1)/2,E=w.reduce((s,x)=>s+x,0);
 const q=Array(D+1).fill(0);q[0]=-w[0];q[D]=-w[D-1];
 for(let t=1;t<D;t++)q[t]=t<a?w[t-1]-w[t]:t>a?w[t]-w[t-1]:w[t-1]+w[t]-2;
 const good=t=>m-1<=t&&t<=P+1;
 for(let t=1;t<D;t++)if(!good(t)&&q[t]+q[D-t]<0)throw Error("charge hypotheses");
 if(q.reduce((s,x,t)=>s+(good(t)?x:0),0)<0)throw Error("protected hypothesis");
 if(q.reduce((s,x)=>s+x,0)!==-2)throw Error("source charge");
 for(let j=0;j<m;j++){
   const F=[0];
   for(let i=0;i<m;i++){
     if(i===j)for(let s=0;s<P;s++)F.push(i+((s+1)%2));
     F.push(i+1);
   }
   const load=Array(m).fill(0),charge=Array(m+1).fill(0);
   for(let t=0;t<=D;t++)charge[F[t]]+=q[t]+q[D-t];
   for(let t=0;t<D;t++)load[Math.min(F[t],F[t+1])]+=w[t]+w[D-1-t];
   if(load.reduce((s,x)=>s+x,0)!==2*E)throw Error("bad load");
   for(let f=0;f<m;f++)if(f!==j&&m*load[f]>2*E)throw Error("off diagonal");
   for(let f=0;f<=m;f++)if(f===0||f===m?m*charge[f]<-2*E:charge[f]<0)throw Error("bad target charge");
 }
 return m;
}
let profiles=0,columns=0;
for(let m=3;m<=61;m+=2)for(let P=0;P<=2*m;P+=2)for(let B=1;B<=5;B++){
 const D=m+P,w=Array(D).fill(B);
 for(let t=0;t<(D-1)/2;t++){
   const a=1+(17*t+13*m+7*P+5*B)%(2*B-1);
   w[t]=a;w[D-1-t]=2*B-a;
 }
 columns+=verify(m,w);profiles++;
}
if(profiles!==4950||columns!==203350)throw Error(JSON.stringify({profiles,columns}));
console.log({profiles,columns});