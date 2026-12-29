
function parity(x){let p=0;while(x){p^=1;x&=x-1;}return p;}
function defect(M){let n=M.length,k=M[0].reduce((x,y)=>x+y),lam=k*(k-1)/(n-1);if(!Number.isInteger(lam))throw Error('lambda');let mu=k-lam,E=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>M[i].reduce((z,v,c)=>z+v*M[j][c],0)-(i===j?k:lam)));let s=E.flat().reduce((z,v)=>z+v*v,0);
let i=E.findIndex(r=>r.some(Boolean));if(i<0)return {s,rank2:false,mu,E};
let j=E[i].findIndex(Boolean),a=E[i][j],rank2=true;for(let r=0;r<n;r++)for(let c=0;c<n;c++)if(a*E[r][c]!==E[r][i]*E[j][c]+E[r][j]*E[i][c])rank2=false;
return {s,rank2,mu,E};}
function sw(M,rows,cols){let N=M.map(r=>r.slice());for(let i of rows)for(let j of cols)N[i][j]=1-N[i][j];return N;}
let counts={switches:0,rank2:0,equality:0,rects:0,recovers:0,other:0};
function check(M){let {s,rank2,mu,E}=defect(M); if(!rank2)return;counts.rank2++;if(s<8*(mu-1))throw Error('bound');if(s!==8*(mu-1))return;counts.equality++;
let i=E.findIndex(r=>r.some(Boolean)),j=E[i].findIndex(Boolean);
let rows=E[j].map((v,k)=>v?k:-1).filter(x=>x>=0),x=E[j].map(Math.sign);
let t=M[0].map((_,c)=>rows.reduce((z,r)=>z+x[r]*M[r][c],0));
let cols=t.map((v,c)=>Math.abs(v)*2===rows.length?c:-1).filter(x=>x>=0);
// This may include small B mode when X=2; search based on E* factor supports instead, and both row supports.
let T=M[0].map((_,j)=>M.map(r=>r[j])),F=defect(T).E,ii=F.findIndex(r=>r.some(Boolean)),jj=F[ii].findIndex(Boolean);
let rr=[E[i],E[j]].map(v=>v.map((a,k)=>a?k:-1).filter(x=>x>=0)),cc=[F[ii],F[jj]].map(v=>v.map((a,k)=>a?k:-1).filter(x=>x>=0));let hit=false;
for(let r of rr)for(let c of cc){if(r.length*c.length!==4*(mu-1))continue;let N=sw(M,r,c);if(N.some(x=>x.reduce((a,b)=>a+b)!==M[0].reduce((a,b)=>a+b)))continue;if(N[0].some((_,j)=>N.reduce((a,r)=>a+r[j],0)!==M[0].reduce((a,b)=>a+b)))continue;if(defect(N).s===0)hit=true;}
if(!hit)throw Error('recovery');counts.recovers++;}
let state=8127339;function rnd(n){state=(1664525*state+1013904223)>>>0;return state%n;}
for(let d=3;d<=6;d++){let n=(1<<d)-1,D=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>parity((i+1)&(j+1))));
for(let rep=0;rep<120;rep++){let i=rnd(n),j=rnd(n);if(i===j)j=(j+1)%n;let P=[],Q=[];for(let c=0;c<n;c++)if(D[i][c]!==D[j][c])(D[i][c]?P:Q).push(c);
let a=P[rnd(P.length)],b=Q[rnd(Q.length)],M=sw(D,[i,j],[a,b]);let f=defect(M);if(f.s!==8*(f.mu-1)||!f.rank2)throw Error('switch');counts.switches++;check(M);
let t=1+rnd(P.length),cols=P.slice(0,t).concat(Q.slice(0,t));let X=sw(D,[i,j],cols),g=defect(X);if(g.s!==8*t*(g.mu-t))throw Error('rect');counts.rects++;check(X);
let N=D.map(r=>r.slice());for(let s=0;s<3;s++){let p=rnd(n),q=rnd(n);if(p===q)q=(q+1)%n;let A=[],B=[];for(let c=0;c<n;c++)if(N[p][c]!==N[q][c])(N[p][c]?A:B).push(c);if(A.length&&B.length)N=sw(N,[p,q],[A[rnd(A.length)],B[rnd(B.length)]]);}counts.other++;check(N);
}}
console.log(counts);

