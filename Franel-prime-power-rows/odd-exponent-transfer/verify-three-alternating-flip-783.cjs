"use strict";
function ok(b,s){if(!b)throw Error(s);}
function row(n){let b=1n,a=[b];for(let k=1;k<=n;k++){b=b*BigInt(n-k+1)/BigInt(k);a.push(b);}return a;}
ok(4n*37n**2n-2n*40n**2n>0n && (4n*37n**2n-2n*40n**2n)**2n>2n*40n**4n,"cosine bound");
ok(27n*50n**3n>32n*47n**3n,"mode base");
ok(1200n*185n**599n<188n**599n && 201n*185n**3n<200n*188n**3n,"uniform threshold");
ok(5n*27n**2n<4n*32n**2n && 5n*27n**8n<2n*32n**8n,"large-U gap");
ok(4n*row(14)[7]<2n**14n,"bottom peak");
let n=0;
for(let U=5;U<200;U+=2){const P=5*U,N=3*U-1,B=row(N);
 for(let m=2;m<=4;m++){
  const M=BigInt(m);const W=B.reduce((r,x,i)=>r+((i%2===0)===(i<U||i>=2*U)?1n:-1n)*x**M,0n);
  const r1=BigInt(m*(P-U)),r2=BigInt(m*(3*P-1)),u1=32n**r1,u2=40n**r2;
  const rhs=4n*B[U-1]**M*27n**r1*u2+37n**r2*2n**BigInt(m*N)*u1;
  ok((W<0n?-W:W)*u1*u2>rhs,[U,m].join(","));n++;
 }
}
ok(n===294,"coverage");console.log("294 exact parent-versus-child majorant comparisons; rational threshold checks passed.");
