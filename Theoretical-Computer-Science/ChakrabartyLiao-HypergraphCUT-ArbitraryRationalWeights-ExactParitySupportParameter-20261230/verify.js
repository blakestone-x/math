const assert=require('assert');
const pop=x=>{let z=0;while(x){x&=x-1;z++;}return z};
const dot=(x,y)=>pop(x&y)&1;
const subsets=(n)=>Array.from({length:1<<n},(_,x)=>x);
function masks(n,r){
  const m=Math.ceil(Math.log2(n)),mod=({1:3,2:7,3:11,4:19})[m],lim=1<<m;
  function mul(x,y){let z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&lim)x^=mod;}return z;}
  const out=[];
  for(let j=0;j<r;j++)for(let i=0;i<m;i++){let a=0;for(let v=0;v<n;v++){let z=1;for(let l=0;l<j;l++)z=mul(z,v);if(z>>i&1)a|=1<<v;}out.push(a);}
  for(let W=1;W<1<<n;W++)if(pop(W)<=r)assert(out.some(a=>dot(a,W)));
  return out;
}
function solve(n,r,k,edges){
  const lim=1<<n,den=1<<(r-1),L=k+1,A0=Array.from({length:n},(_,i)=>1<<i);
  const masklist=masks(n,r), cert=[];
  let queries=0;
  function actual(x){return den*edges.reduce((z,[e,w])=>z+((e&x)!==0&&(e&x)!==e?w:0),0)}
  function evalF(x){queries++;return actual(x)-cert.reduce((z,[t,p])=>z+p*dot(x,t),0)}
  function diff(as){let z=0;for(let J=0;J<1<<as.length;J++){let x=0;for(let j=0;j<as.length;j++)if(J>>j&1)x^=as[j];z+=(pop(J)&1?-1:1)*evalF(x);}return z;}
  for(let layer=0;layer<L;layer++){
    let A=A0.slice(),Z=[],U=[];
    while(A.length){
      let b=A.pop(),u=evalF(b);assert(u>=0);
      if(!u){Z.push(b);continue;}
      let S=0,units=[];
      while(pop(S)<r){
        let hit=0;
        for(let a of masklist){a&=~S;const d=diff([b,...units,a]);assert(d<=0);if(d<0){hit=a;break;}}
        if(!hit)break;
        while(pop(hit)>1){
          let first=0,h=0;
          for(let v=0;v<n;v++)if(hit>>v&1 && h++<Math.floor(pop(hit)/2))first|=1<<v;
          if(diff([b,...units,first])<0)hit=first;else hit^=first;
        }
        assert((hit&S)===0);S|=hit;units.push(hit);
      }
      let p=-diff([b,...units])/(1<<units.length);
      assert(Number.isSafeInteger(p)&&p>0);
      assert(pop(S)%2===0&&dot(b,S));
      assert(!cert.some(([t])=>t===S));
      const exact=edges.reduce((z,[e,w])=>z+((S&e)===S?w*(1<<(r+1-pop(e))):0),0);
      assert.equal(p,exact);
      assert(Z.every(z=>!dot(z,S)));
      cert.push([S,p]);U.push(S);
      A=A.map(a=>dot(a,S)?a^b:a);
      assert(A.every(a=>U.every(t=>!dot(a,t))));
    }
    // End-of-layer span property on all residual support vectors.
    for(let T=1;T<lim;T++)if(pop(T)%2===0&&edges.some(([e,w])=>w&&(T&e)===T)&&!cert.some(([t])=>t===T))assert(Z.every(z=>!dot(z,T)));
  }
  assert(cert.length<=L*n);
  for(let x=0;x<lim;x++){
    const f=actual(x),g=cert.reduce((z,[t,p])=>z+p*dot(x,t),0);
    const P=subsets(n).filter(T=>T&&pop(T)%2===0&&edges.some(([e,w])=>w&&(T&e)===T));
    const c=P.reduce((z,T)=>z+dot(x,T),0),cp=cert.reduce((z,[T])=>z+dot(x,T),0);
    assert(g<=f&&cp<=c&&((c<=k)===(cp<=k))&&(cp>k||(g===f&&cp===c)));
    if(cp<=k){
      let cutPairs=0;for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){let pair=(1<<u)|(1<<v);if(dot(x,pair)&&cert.some(([T])=>(T&pair)===pair)){cutPairs++;assert(cert.some(([T])=>T===pair));}}
      assert(cutPairs<=cp);
    }
    let crossed=edges.reduce((z,[e,w])=>z+(w&&(e&x)!==0&&(e&x)!==e?1:0),0);
    assert(c<=crossed*(1<<(r-2)));
  }
  return {queries,cert:cert.length,cuts:lim};
}
let instances=0,cuts=0,maxQ=0,maxSize=0;
for(let n=2;n<=4;n++){
  let E=subsets(n).filter(x=>pop(x)>=2);
  for(let m=0;m<1<<E.length;m++){
    let edges=E.filter((_,i)=>m>>i&1).map(e=>[e,1]);
    for(let k=0;k<=2;k++){let z=solve(n,n,k,edges);instances++;cuts+=z.cuts;maxQ=Math.max(maxQ,z.queries);maxSize=Math.max(maxSize,z.cert);}
  }
}
console.log('PASS exhaustive labeled simple hypergraphs n=2..4 and q=0..2:',instances,'instances;',cuts,'all-cut checks');
let seed=0x20a567f3;function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}
let more=0,moreCuts=0;
for(let i=0;i<120;i++){
  let n=5+rnd(4),r=2+rnd(n-1),k=rnd(3),edges=[];
  for(let e=1;e<1<<n;e++)if(pop(e)>=2&&pop(e)<=r&&rnd(6)===0)edges.push([e,1+rnd(4)]);
  let z=solve(n,r,k,edges);more++;moreCuts+=z.cuts;maxQ=Math.max(maxQ,z.queries);maxSize=Math.max(maxSize,z.cert);
}
console.log('PASS weighted mixed-rank seeded hypergraphs n=5..8:',more,'instances;',moreCuts,'all-cut checks');
console.log('PASS count thresholds, exact costs, graph crossing pair charges, structural original-cut bound, coefficient and basis invariants');
console.log('Maximum observed exact CUT queries:',maxQ,'; certificate terms:',maxSize);
