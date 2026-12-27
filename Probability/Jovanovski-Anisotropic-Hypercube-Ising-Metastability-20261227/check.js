// Exact finite replay, node.js. Integers remain < 2^53.
const pop=x=>{x>>>=0;x-=((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0xF0F0F0F)*0x1010101)>>>24};
const fact=n=>{let z=1;for(let k=2;k<=n;k++)z*=k;return z};
let stateCases=0,fieldCases=0,criticalCases=0,descentCases=0;
for(let m=1;m<=4;m++){
const N=1<<m,NN=1<<N,all=NN-1;
for(let w of [Array(m).fill(1),Array.from({length:m},(_,i)=>m-i),Array.from({length:m},(_,i)=>i<Math.ceil(m/2)?2:1)]){
  let W=w.reduce((a,b)=>a+b,0),bs=new Int32Array(NN),sz=new Uint8Array(NN),profile=Array(N+1).fill(Infinity),count=Array(N+1).fill(0);
  for(let A=0;A<NN;A++){
    let b=0,s=pop(A);sz[A]=s;
    for(let x=0;x<N;x++)if(A&(1<<x))for(let i=0;i<m;i++)if(!(A&(1<<(x^(1<<i)))))b+=w[i];
    bs[A]=b;
    if(b<profile[s]){profile[s]=b;count[s]=1}else if(b===profile[s])count[s]++;
    stateCases++;
  }
  for(let s=0;s<=N;s++){
    let ds=[],ii=0;
    for(let i=0;i<m;i++){
      let period=1<<(i+1),r=s%period,f=Math.min(r,period-r);ii+=w[i]*f;ds.push((s-f)/2);
    }
    if(ii!==profile[s])throw Error("profile");
    let g=new Map(),gc=new Map();for(let i=0;i<m;i++){g.set(w[i],(g.get(w[i])||0)+1);let key=w[i]+":"+ds[i];gc.set(key,(gc.get(key)||0)+1)}
    let v=s===0?m:0;if(s>0)while((s%(1<<(v+1)))===0&&v<m)v++;
    let orbit=1<<(m-v);for(let a of g.values())orbit*=fact(a);for(let a of gc.values())orbit/=fact(a);
    if(orbit!==count[s])throw Error(JSON.stringify({m,w,s,orbit,count:count[s]}));
  }
  for(let h of [...new Set([1,17,Math.floor(67*W/2)+1,67*W-1])]){
    const E=Int32Array.from(bs,(b,i)=>67*b-h*sz[i]);let hval=h,G=0,arg=0,steps=[];
    for(let j=m;j>=1;j--){steps.push([j,hval]);G+=(1<<(j-1))*Math.max(0,67*w[j-1]-hval);hval=Math.abs(hval-67*w[j-1])}
    for(let [j,z] of steps.reverse())if(z<67*w[j-1])arg=(1<<(j-1))-arg;
    const scores=profile.map((b,s)=>67*b-h*s),best=Math.max(...scores),s0=scores.findIndex((v,s)=>s>0&&v<0);
    if(G!==best||scores[arg]!==best||scores.filter(v=>v===best).length!==1||arg%2!==1||s0<=arg)throw Error("gamma");
    const C=(1<<arg)-1;
    let minus=0,plus=0;
    for(let x=0;x<N;x++)if(E[C^(1<<x)]<G){if(C&(1<<x))minus++;else plus++}
    // Highest differing bit block formula.
    let dm=0,dp=0;
    for(let j=0;j<m;j++){
      let P=0,L=0;for(let i=j+1;i<m;i++)if(arg&(1<<i))P+=67*w[i];for(let i=0;i<j;i++)L+=67*w[i];
      let a=arg%(1<<j),b=(1<<j)-a,T=67*W-h;
      if(arg&(1<<j)){if(T>2*(L+P+67*w[j]))dm+=a;if(T>2*(L+P))dm+=b}
      else {if(T<2*(P+67*w[j]))dp+=a;if(T<2*P)dp+=b}
    }
    let J=0;for(let i=0;i<m;i++)if(arg&(1<<i))J+=67*w[i];if(67*W-h<2*J)dp++;
    if(dm!==minus||dp!==plus||!dm||!dp)throw Error("degrees");
    const reach=start=>{let seen=new Uint8Array(NN),q=[start];seen[start]=1;for(let t=0;t<q.length;t++)for(let x=0;x<N;x++){let B=q[t]^(1<<x);if(!seen[B]&&E[B]<G){seen[B]=1;q.push(B)}}return seen};
    const from0=reach(0),from1=reach(all);
    if(from0[all])throw Error("components");
    for(let B=1;B<all;B++){
      if(E[B]===G){criticalCases++;for(let x=0;x<N;x++){let D=B^(1<<x);if(E[D]<G&&!((B&(1<<x))?from0[D]:from1[D]))throw Error("gate")}}
      let x0=-1;
      outer:for(let x=0;x<N;x++)if(!(B&(1<<x)))for(let i=0;i<m;i++)if(B&(1<<(x^(1<<i)))){x0=x;break outer}
      let U=B;
      for(let t=0;t<s0;t++){U|=1<<(x0^t);if(E[U]>=E[B]+G)throw Error("trap")}
      if(E[U]>=E[B])throw Error("no descent");
      descentCases++;
    }
    fieldCases++;
  }
}
}
console.log({stateCases,fieldCases,criticalCases,descentCases,status:"PASS"});
