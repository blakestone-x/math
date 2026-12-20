// Node or V8. Reproducible all-graph n=7 base and rooted-prime n<=8 audit.
const P=Uint8Array.from({length:512},(_,i)=>i.toString(2).replace(/0/g,'').length);
function code(A,n){
  const vertices=Array.from({length:n},(_,i)=>i).sort((u,v)=>P[A[u]]-P[A[v]]);
  const degree=vertices.map(v=>P[A[v]]), order=[];let minimum=Infinity;
  function rec(p,used,value){
    if(p===n){minimum=Math.min(minimum,value);return;}
    for(const v of vertices){
      if((used>>v&1)||P[A[v]]!==degree[p])continue;
      let next=value;
      for(let j=0;j<p;j++)next+=(A[v]>>order[j]&1)*2**(p*(p-1)/2+j);
      order[p]=v;rec(p+1,used|(1<<v),next);
    }
  }
  rec(0,0,0);return minimum;
}
function decode(k,n){
  const A=new Uint16Array(n);
  for(let i=1;i<n;i++)for(let j=0;j<i;j++)if(Math.floor(k/2**(i*(i-1)/2+j))%2){
    A[i]|=1<<j;A[j]|=1<<i;
  }
  return A;
}
function splitPrime(A,n){
  const N=(1<<n)-1;
  if(A.some(k=>P[k]<2))return false;
  for(let U=1;U<N;U+=2){
    if(P[U]<2||P[N^U]<2)continue;
    let first=0,match=true;
    for(let i=0;i<n;i++)if(U>>i&1){
      const W=A[i]&(N^U);
      if(W){if(first&&first!==W){match=false;break;}first=W;}
    }
    if(match)return false;
  }
  return true;
}
function run(){
  let keys=new Set([0]); const result=[];
  for(let old=1;old<=7;old++){
    const next=new Set, n=old+1, fortMasks=[];
    let prime=0,failed=0,noFort=0;
    for(let f=1;f<(1<<old);f++)if(P[f]<=4)fortMasks.push(f);
    const allMasks=fortMasks.concat(fortMasks.filter(f=>P[f]<4).map(f=>f|(1<<old)),[1<<old]);
    for(const k of keys){
      const A=decode(k,old),B=new Uint16Array(n);
      for(let m=0;m<(1<<old);m++){
        for(let i=0;i<old;i++)B[i]=A[i]|((m>>i&1)<<old);
        B[old]=m;
        if(old<7)next.add(code(B,n));
        if(n<7)continue;
        const valid=f=>B.every((row,j)=>(f>>j&1)||P[row&f]!==1);
        const has=fortMasks.some(valid);
        if(!has&&!allMasks.some(valid))noFort++;
        if(splitPrime(B,n)){prime++;if(!has)failed++;}
      }
    }
    result.push([n,keys.size,keys.size*(1<<old),next.size,prime,failed,noFort]);keys=next;
  }
  const expected=[[2,1,2,2,0,0,0],[3,2,8,4,0,0,0],[4,4,32,11,0,0,0],[5,11,176,34,0,0,0],[6,34,1088,156,0,0,0],[7,156,9984,1044,1958,0,0],[8,1044,133632,0,40376,0,12]];
  if(JSON.stringify(result)!==JSON.stringify(expected))throw Error(JSON.stringify(result));
  return result;
}
run();
