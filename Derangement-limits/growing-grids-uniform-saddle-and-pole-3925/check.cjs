"use strict";
const A=(x,msg)=>{if(!x)throw Error(msg);};
const kpow=(k,n)=>BigInt(k)**BigInt(n);
function scan(k,n,visit,word=[]){
  if(n===0){visit(word);return;}
  for(let i=0;i<k;i++){word.push(i);scan(k,n-1,visit,word);word.pop();}
}
function binom(n,j){let p=1n;for(let i=1;i<=j;i++)p=p*BigInt(n+1-i)/BigInt(i);return p;}
function good(word,patterns){
  let cursor=0;
  for(const pattern of patterns){
    while(cursor+pattern.length<=word.length&&!pattern.every((v,j)=>word[cursor+j]===v))cursor++;
    if(cursor+pattern.length>word.length)return false;
    cursor+=pattern.length;
  }
  return true;
}
function factor(k,r,m){
  const a=[];
  for(let n=0;n<=m;n++)a[n]=n===0?1n:BigInt(k)*a[n-1]-(n>=r?a[n-r]:0n);
  return a;
}
function mult(a,b,m){return Array.from({length:m+1},(_,n)=>Array.from({length:n+1},(_,j)=>a[j]*b[n-j]).reduce((s,x)=>s+x,0n));}
function brute(k,gaps,m,counters){
  const P=gaps.map(ps=>ps.reduce((s,p)=>s+p.length,0));
  function go(i,left){
    if(i===gaps.length)return left===0?1n:0n;
    let c=0n;
    for(let a=0;a<=left;a++){
      let ways=0n;
      scan(k,P[i]+a,word=>{counters.words++;if(good(word,gaps[i]))ways++;});
      if(ways)c+=ways*go(i+1,left-a);
    }
    return c;
  }
  return go(0,m);
}
let avoidance=0, product=0, geom=0;
const counters={words:0};
for(let k=2;k<=4;k++){
  for(let r=1;r<=k;r++){
    const p=Array.from({length:r},(_,i)=>i);
    for(let n=0;n<=6;n++){
      let avoids=0n;
      scan(k,n,w=>{if(!good(w,[p]))avoids++;});
      A(avoids===factor(k,r,n)[n],"avoidance recurrence");avoidance++;
    }
  }
  for(let B=1;B<=3;B++){
    for(const lens of [[],[1],[2],[1,2],[2,2], [k]]){
      for(let mask=0;mask<=1;mask++){
        const gaps=Array.from({length:B},()=>[]);
        lens.forEach((r,i)=>gaps[mask?i%B:0].push(Array.from({length:r},(_,j)=>(j+i)%k)));
        for(let m=0;m<=3;m++){
          let f=Array.from({length:m+1},(_,n)=>kpow(k,n)*binom(n+B-1,B-1));
          for(const r of lens)f=mult(f,factor(k,r,m),m);
          A(brute(k,gaps,m,counters)===f[m],"feasible coefficient");product++;
        }
      }
    }
  }
}
const moments=(a,b)=>{
  // probabilities (1-t)t^j, t=a/b, after clearing common denominator in the moments
  const d=b-a;
  return [a,d, a*b,d*d, a*(b*b+4n*a*b+a*a),d*d*d];
};
for(let B=1;B<=9;B++){
  for(let j=0;j<=30;j++){
    // Number of B nonnegative summands with sum j; exact tilted coefficients
    let c=[1n,...Array(j).fill(0n)], geomFactor=Array(j+1).fill(1n);
    for(let i=0;i<B;i++) c=mult(c,geomFactor,j);
    A(c[j]===binom(j+B-1,B-1),"negative binomial");
    if(j>=1)A(BigInt(j)*c[j]===BigInt(j+B-1)*c[j-1],"tilted ratio");geom++;
  }
}
for(let b=2n;b<=17n;b++)for(let a=1n;a<b;a++){
  const [p,q,v,dv,r,dr]=moments(a,b);
  // Third raw moment via conversion of the first three factorial moments.
  A(p===a&&q===b-a&&v===a*b&&dv===q*q&&dr===q*q*q&&r===a*q*q+6n*a*a*q+6n*a*a*a,"geom third moment");geom++;
}
console.log({avoidance,product,geometric:geom,bruteWords:counters.words});