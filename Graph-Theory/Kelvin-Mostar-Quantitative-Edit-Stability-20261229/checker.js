const assert=x=>{if(!x)throw Error("failure")};let seed=29511;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
let cases=0,ordinary=0,weighted=0,rows=0,nearLarge=0,sharp=0;
function test(A,force){
 let n=A.length,D=A.map(r=>r.reduce((a,b)=>a+b,0)),idx=Array.from({length:n},(_,i)=>i).sort((i,j)=>D[i]-D[j]||i-j);A=idx.map(i=>idx.map(j=>A[i][j]));D=idx.map(i=>D[i]);let dist=A.map((r,i)=>r.map((a,j)=>i===j?0:a?1:n+1));
 for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)dist[i][j]=Math.min(dist[i][j],dist[i][k]+dist[k][j]);if(dist[0].some(x=>x>n))return;
 cases++;let p=A.map((r,i)=>r.slice(i+1).reduce((a,b)=>a+b,0)),S=A.map((r,i)=>r.reduce((a,b,j)=>a+(j>i&&b?D[j]:0),0));
 let Mo=0,MoP=0,F=0,Fp=0,B=0,Bfirst=0,E=0,sumE=0,sumR=0,missH=0,missX=0;
 let q=Math.floor(n/3),q2=Math.floor((n+1)/3),cut=n-q,e=p.map((x,i)=>Math.max(0,Math.min(q,n-1-i)-x,x-Math.min(q2,n-1-i)));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
 if(A[i][j]){let a=0,b=0,c=0;for(let k=0;k<n;k++){a+=dist[i][k]<dist[j][k]?1:0;b+=dist[i][k]>dist[j][k]?1:0;c+=!A[i][k]&&!A[j][k]?1:0}let w=Math.abs(a-b),f=D[j]-D[i]+c;Mo+=w;MoP+=(D[i]+D[j])*w;F+=f;Fp+=(D[i]+D[j])*f;
 for(let k=j+1;k<n;k++){if(A[j][k]&&!A[i][k])B++;if(A[i][k]&&!A[j][k])Bfirst++}
 if(j<cut){E++;sumE+=e[i]+e[j];sumR+=A[i].slice(i+1,j+1).reduce((a,b)=>a+b,0);}
 } else if(i>=cut)missH++;else if(j>=cut)missX++;
 }
 let Phi=t=>t*(n-t)*(n-t-1),Psi=t=>Phi(t)*(n+t-1),M=0,MP=0,qo=0;for(let t=1;t<n;t++){M=Math.max(M,Phi(t));if(Psi(t)>MP){MP=Psi(t);qo=t}}let delta=M-Mo,dp=MP-MoP,U=p.reduce((a,x)=>a+x*(2*n-1-3*x)/2,0);
 assert(delta>=0&&dp>=0&&Mo<=F&&F<=U&&U<=M);assert(U-F===Bfirst+2*B);assert(e.reduce((a,b)=>a+b*b,0)<=delta);
 assert(sumR<=E+sumE+B);assert(sumE*sumE<=2*E*n*delta);assert(missH<=e.slice(cut).reduce((a,b)=>a+b,0));assert(missX<=E+e.slice(0,cut).reduce((a,b)=>a+b,0));ordinary++;
 let h=Math.floor(n/2),a=h*(n-1-h),bt=t=>a-t*(n-1-t),sig=[0];for(let t=1;t<=h;t++)sig[t]=sig[t-1]+D[n-t];let f=(t,x)=>n*a+(n-2*t)*(sig[t]-a)-bt(t)*x;let Q=0;for(let t=1;t<=h;t++)if(f(t,t)>=f(Q,Q))Q=t;let u=p.map((t,i)=>n*a+(n-2*t)*(S[i]-a)-bt(t)*D[i]);let UW=u.reduce((a,b)=>a+b,0),gap=0,dh=0,EL=0,cp=(n-Q)*(n-Q-1)-a;
 for(let i=0;i<n;i++){let G=(i<n-Q?f(Q,Q):f(n-1-i,D[i]))-u[i];assert(G>=0);gap+=G;rows++;if(i<n-Q){EL+=D[i]-p[i];if(p[i]<=h)assert(G>=bt(p[i])*(D[i]-p[i]))}else dh+=n-1-D[i]}
 assert(MoP<=Fp&&Fp<=UW&&UW<=Psi(Q)&&cp>=0&&Psi(Q)-UW===gap+cp*dh);weighted++;
 if(force&&n>=100&&dp<=0.00001*n**4){assert(Q>=.38*n&&Q<=.41*n);assert(cp>=.05*n*n);assert(dh<=20*dp/n/n);let edit=EL+dh;assert(edit<=10000*dp/n/n);nearLarge++}
}
for(let n=3;n<=6;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);for(let mask=0;mask<2**pairs.length;mask++){let A=Array.from({length:n},()=>Array(n).fill(0));for(let k=0;k<pairs.length;k++)if((mask>>k)&1){let[i,j]=pairs[k];A[i][j]=A[j][i]=1}test(A,false)}}
for(let z=0;z<500;z++){let n=7+rnd(17),A=Array.from({length:n},()=>Array(n).fill(0));for(let i=1;i<n;i++){let j=rnd(i);A[i][j]=A[j][i]=1}let den=rnd(100);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd(100)<den)A[i][j]=A[j][i]=1;test(A,false)}
for(let n of [100,120,150,200]){let Q=1,phi=t=>t*(n-t)*(n-t-1)*(n+t-1);for(let q=2;q<n;q++)if(phi(q)>phi(Q))Q=q;for(let z=0;z<5;z++){let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>+(i!==j&&(i<Q||j<Q))));for(let t=0;t<z;t++){let i=rnd(n),j=rnd(n);if(i!==j)A[i][j]=A[j][i]=1-A[i][j]}test(A,true)}for(let r=2;r<=Math.floor(n/10);r++){let d=phi(Q)-phi(Q+r);assert(d>0);let e=r*n-((Q+r)*(Q+r+1)-Q*(Q+1))/2;assert(e>0);assert(e*e>=d/20&&e*e<=20*d);sharp++}}
console.log({cases,ordinary,weighted,rows,nearLarge,sharp});
