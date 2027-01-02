// Exact finite CRT, rank-one and line-power diagnostics for the rational-witness theorem.
// node check.js
"use strict";
const primes=[2,3,5,7,11,13,17,19,23,29], rows=[];
for(const p of primes){
  let checks=0;
  const mod=a=>((a%p)+p)%p;
  const trim=a=>{a=a.map(mod);while(a.length&&a.at(-1)===0)a.pop();return a};
  const eq=(a,b)=>JSON.stringify(trim(a))===JSON.stringify(trim(b));
  const check=(b,msg)=>{if(!b)throw Error("p="+p+" "+msg);checks++;};
  const mpow=(a,n)=>{let v=1;while(n--)v=mod(v*a);return v};
  const inv=a=>{if(mod(a)===0)throw Error("zero inverse");return mpow(a,p-2);};
  const add=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0)+(b[i]??0)));
  const sc=(a,b)=>trim(a.map(c=>c*b));
  const sub=(a,b)=>add(a,sc(b,-1));
  const mul=(a,b)=>{if(!a.length||!b.length)return [];let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return trim(c);};
  const divrem=(a,b)=>{
    a=trim(a);b=trim(b);if(!b.length)throw Error("zero divisor");
    let q=Array(Math.max(0,a.length-b.length+1)).fill(0),c=inv(b.at(-1));
    while(a.length>=b.length){let t=a.length-b.length,v=mod(a.at(-1)*c);q[t]=v;let d=Array(t).fill(0).concat(sc(b,v));a=sub(a,d);}
    return [trim(q),a];
  };
  const rem=(a,b)=>divrem(a,b)[1];
  const gcd=(a,b)=>{while(b.length){[a,b]=[b,rem(a,b)]}return a.length?sc(a,inv(a.at(-1))):[];};
  const deriv=a=>trim(a.slice(1).map((v,i)=>(i+1)*v));
  const powmod=(a,n,b)=>{let c=[1];while(n--)c=rem(mul(c,a),b);return c};
  const evalat=(a,t)=>{let b=0;for(let i=a.length-1;i>=0;i--)b=mod(t*b+a[i]);return b;};
  const subpower=(a,q)=>{let b=Array(Math.max(0,(a.length-1)*q+1)).fill(0);for(let i=0;i<a.length;i++)b[i*q]=a[i];return trim(b);};
  // Solve Hermite CRT by independent confluent linear-system solver over F_p.
  const hermite=(theta,vals)=>{
    let n=2*theta.length, A=[];
    for(let i=0;i<theta.length;i++){
      A.push(Array.from({length:n},(_,j)=>mpow(theta[i],j)).concat(mod(vals[i])));
      A.push(Array.from({length:n},(_,j)=>j?mod(j*mpow(theta[i],j-1)):0).concat(0));
    }
    for(let i=0;i<n;i++){
      let k=A.findIndex((r,j)=>j>=i&&r[i]!==0);if(k<0)throw Error("Hermite rank");
      [A[i],A[k]]=[A[k],A[i]];let c=inv(A[i][i]);A[i]=A[i].map(x=>mod(x*c));
      for(let j=0;j<n;j++)if(j!==i){let a=A[j][i];A[j]=A[j].map((x,k)=>mod(x-a*A[i][k]));}
    }
    // Force nonconstant by adding the monic product of squares; degree exactly 2r.
    let f=A.map(r=>r[n]),m=[1];
    for(const th of theta)m=mul(m,mul([mod(-th),1],[mod(-th),1]));
    return add(f,m);
  };
  for(let r=1;r<=Math.min(p-1,6);r++)for(let seed=0;seed<Math.min(p,4);seed++){
    let theta=Array.from({length:r},(_,i)=>i+1), vals=theta.map((_,i)=>mod(seed+i*i)),f=hermite(theta,vals),M=f.length-1;
    check(M===2*r,"nonconstant f");
    for(let b=0;b<r;b++){
      let t=vals[b],th=theta[b],h=[mod(-th),1],diff=sub(f,[t]);
      check(eq(rem(diff,mul(h,h)),[]),"CRT square");
      check(evalat(f,th)===t&&evalat(deriv(f),th)===0,"CRT direct");
      let [v0,rv]=divrem(diff,h);check(eq(rv,[])&&eq(rem(v0,h),[]),"split h factors");
      // Rational normal cubic forms [1,f,f²,f³], common homogeneous degree 3M.
      // Test scalar matrix diff*[1,f]^T[1,f] with all four slots in their exact span.
      let U=[h,mul(h,f)],V=[v0,mul(v0,f)];
      let central=[diff,mul(diff,f),mul(mul(diff,f),f)];
      check(eq(mul(U[0],V[0]),central[0]),"rank1 00");
      check(eq(mul(U[0],V[1]),central[1]),"rank1 01");
      check(eq(mul(U[1],V[0]),central[1]),"rank1 10");
      check(eq(mul(U[1],V[1]),central[2]),"rank1 11");
      check(U.every(a=>eq(rem(a,h),[]))&&V.every(a=>eq(rem(a,h),[])),"both cores vanish");
      // Dehomogenize the q distinct lines: R_q=F_p[T]/(T^q-theta).
      // Because gcd(q,p)=1 and theta !=0, R_q is reduced (separable polynomial).
      for(let q=2;q<=8;q++)if(q%p){
        let H=Array(q+1).fill(0);H[0]=mod(-th);H[q]=1;
        check(eq(gcd(H,deriv(H)),[1]),"squarefree lines");
        check(U.every(a=>eq(rem(subpower(a,q),H),[]))&&V.every(a=>eq(rem(subpower(a,q),H),[])),"all active vanish on every root");
        // Extras have g0=1 at y=1. Test a deterministic independent set of linear
        // combinations of monomials of degree t<q, and their positive powers
        // in the reduced quotient. Nonzero residues imply a nonzero geometric
        // restriction on at least one of the q lines.
        for(const d of [...new Set([1,Math.min(q-1,3),q-1])]){
          let polys=[];
          for(let u=0;u<=d;u++){let a=Array(u+1).fill(0);a[u]=1;polys.push(a);}
          for(let c=1;c<Math.min(p,5);c++)polys.push(Array.from({length:d+1},(_,i)=>mod(c*(i+1)+i*i+seed)));
          for(let a of polys){a=trim(a);if(!a.length)continue;
            check(!eq(rem(a,H),[]),"nonzero extras on some line");
            for(let j=1;j<=4;j++)check(!eq(powmod(a,j,H),[]),"positive power survives line residue");
          }
        }
      }
    }
  }
  rows.push({p,checks});
}
const total=rows.reduce((a,b)=>a+b.checks,0);console.log(JSON.stringify({rows,total}));

