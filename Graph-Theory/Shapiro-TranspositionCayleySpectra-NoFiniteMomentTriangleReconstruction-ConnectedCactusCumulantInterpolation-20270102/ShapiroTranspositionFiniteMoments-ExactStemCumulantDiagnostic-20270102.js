// Exact integer diagnostic for Shapiro finite-moment cactus construction.
// Run with Node.js; no dependencies. The general proof is separate.
function moments(n,edges,r){
  const id=Array.from({length:n},(_,i)=>String.fromCharCode(65+i)).join("");
  let m=new Map([[id,1n]]), out=[1n];
  for(let k=1;k<=r;k++){
    let w=new Map();
    for(const [s,c] of m) for(const [a,b] of edges){
      let t=s.split(""); [t[a],t[b]]=[t[b],t[a]]; t=t.join("");
      w.set(t,(w.get(t)??0n)+c);
    }
    m=w; out.push([...m.values()].reduce((s,c)=>s+c*c,0n));
  }
  return out;
}
function binom(n,k){let a=1n; for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i); return a;}
function cumulants(v){
  let c=[0n];
  for(let k=1;k<v.length;k++){
    let x=v[k]; for(let j=1;j<k;j++)x-=binom(2*k-1,2*j-1)*c[j]*v[k-j];
    c.push(x);
  }
  return c.slice(1);
}
function det(M){
  let A=M.map(x=>x.slice()),d=1n,sg=1n;
  for(let i=0;i<A.length-1;i++){
    let j=i; while(j<A.length&&A[j][i]===0n)j++;
    if(j===A.length)return 0n;
    if(j!==i){[A[i],A[j]]=[A[j],A[i]]; sg=-sg;}
    const p=A[i][i];
    for(let h=i+1;h<A.length;h++)for(let k=i+1;k<A.length;k++){
      const z=p*A[h][k]-A[h][i]*A[i][k];
      if(z%d!==0n)throw Error("nonexact Bareiss division"); A[h][k]=z/d;
    }
    d=p;
  }
  return A.at(-1).at(-1)*sg;
}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function test(r){
  const L=2*r+1, stem=Array.from({length:L},(_,i)=>[i,i+1]);
  const base=cumulants(moments(L+1,stem,r));
  const stars=Array.from({length:r},(_,i)=>{
    const m=i+1, es=[...stem,...Array.from({length:m},(_,j)=>[L,L+1+j])];
    return cumulants(moments(L+1+m,es,r)).map((x,j)=>x-base[j]);
  });
  const C=g=>cumulants(moments(L+g,[...stem,...Array.from({length:g},(_,i)=>[L+i,L+(i+1)%g])],r)).map((x,j)=>x-base[j]);
  const C3=C(3),C4=C(4),rhs=C4.map((x,i)=>x-C3[i]);
  const D=Array.from({length:r},(_,i)=>stars.map(s=>s[i])),d=det(D);
  if(d===0n)throw Error("singular D");
  let q=d<0n?-d:d;
  let b=Array.from({length:r},(_,j)=>det(D.map((row,i)=>row.map((x,k)=>j===k?rhs[i]:x)))*(d<0n?-1n:1n));
  const g=b.reduce(gcd,q); q/=g;b=b.map(x=>x/g);
  if(!D.every((row,i)=>row.reduce((s,x,j)=>s+x*b[j],0n)===q*rhs[i]))throw Error("relation fails");
  const gg=q+b.reduce((s,x)=>s+(x>0n?x:0n),0n),hh=q+b.reduce((s,x)=>s+(x<0n?-x:0n),0n);
  const M=gg>hh?gg:hh, n=M*BigInt(L+1)+2n*q+b.reduce((s,x,j)=>s+(x>0n?x*BigInt(j+1):0n),0n);
  const nh=M*BigInt(L+1)+3n*q+b.reduce((s,x,j)=>s+(x<0n?-x*BigInt(j+1):0n),0n);
  if(n!==nh)throw Error("orders differ");
  console.log("PASS r="+r+" q="+q+" b=("+b.join(",")+") n="+n);
}
for(let r=1;r<=4;r++)test(r);


function subcubic(r){
  const L=2*r+1, stem=Array.from({length:2*L},(_,i)=>[i,i+1]);
  const base=cumulants(moments(2*L+1,stem,r));
  const H=Array.from({length:r+1},(_,m)=>{
    let es=[...stem,...Array.from({length:m},(_,j)=>[j===0?L:2*L+j,2*L+j+1])];
    return cumulants(moments(2*L+1+m,es,r)).map((x,j)=>x-base[j]);
  });
  const C=g=>cumulants(moments(2*L+g,[...stem,...Array.from({length:g},(_,i)=>[2*L+i,2*L+(i+1)%g])],r)).map((x,j)=>x-base[j]);
  const C3=C(3),C4=C(4),rhs=C4.map((x,i)=>x-C3[i]);
  const E=Array.from({length:r},(_,j)=>Array.from({length:r},(_,i)=>i===0?H[1][j]:H[i+1][j]-2n*H[i][j]+H[i-1][j]));
  if(!E.every((row,i)=>row.every((x,j)=>j<=i||x===0n)&&row[i]!==0n))throw Error("not triangular");
  const d=det(E);let q=d<0n?-d:d;
  let b=Array.from({length:r},(_,j)=>det(E.map((row,i)=>row.map((x,k)=>j===k?rhs[i]:x)))*(d<0n?-1n:1n));
  const g=b.reduce(gcd,q);q/=g;b=b.map(x=>x/g);
  if(!E.every((row,i)=>row.reduce((s,x,j)=>s+x*b[j],0n)===q*rhs[i]))throw Error("relation fails");
  let c=Array(r+1).fill(0n);c[1]+=b[0];
  for(let k=2;k<=r;k++){c[k]+=b[k-1];c[k-1]-=2n*b[k-1];c[k-2]+=b[k-1]}
  c.shift();
  if(!H.every((_,j)=>j===r||H.slice(1).reduce((s,row,k)=>s+row[j]*c[k],0n)===q*rhs[j]))throw Error("expanded relation fails");
  const gg=q+c.reduce((s,x)=>s+(x>0n?x:0n),0n),hh=q+c.reduce((s,x)=>s+(x<0n?-x:0n),0n);
  const M=gg>hh?gg:hh,n=M*BigInt(2*L+1)+2n*q+c.reduce((s,x,j)=>s+(x>0n?x*BigInt(j+1):0n),0n);
  const nh=M*BigInt(2*L+1)+3n*q+c.reduce((s,x,j)=>s+(x<0n?-x*BigInt(j+1):0n),0n);
  if(n!==nh)throw Error("orders differ");
  console.log("PASS SUBCUBIC r="+r+" diag="+E.map((row,i)=>row[i]).join(",")+" q="+q+" c=("+c.join(",")+") n="+n);
}
for(let r=1;r<=4;r++)subcubic(r);
