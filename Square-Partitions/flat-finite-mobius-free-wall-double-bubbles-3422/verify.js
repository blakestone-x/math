const checks=(()=>{
const Q=10n**24n, fl=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b), ce=(a,b)=>-fl(-a,b);
const min=xs=>xs.reduce((a,b)=>a<b?a:b), max=xs=>xs.reduce((a,b)=>a>b?a:b);
const iv=x=>{let y=String(x),neg=y[0]==='-';if(neg)y=y.slice(1);let [a,b='']=y.split('.');let z=BigInt(a+b)*Q/(10n**BigInt(b.length));if(neg)z=-z;return [z,z];};
const hull=(a,b)=>[iv(a)[0],iv(b)[1]];
const A=(x,y)=>[x[0]+y[0],x[1]+y[1]], N=x=>[-x[1],-x[0]], U=(x,y)=>A(x,N(y)),M=(x,y)=>{const z=x.flatMap(a=>y.map(b=>a*b));return [fl(min(z),Q),ce(max(z),Q)];};
const D=(x,y)=>{if(y[0]<=0n)throw Error('division');let a=x.flatMap(u=>y.map(v=>fl(u*Q,v))),b=x.flatMap(u=>y.map(v=>ce(u*Q,v)));return [min(a),max(b)];};
function sqi(x){if(x<0n)throw Error('sqrt');if(x<2n)return x;let a=1n<<BigInt(Math.ceil(x.toString(2).length/2)),b=(a+x/a)>>1n;while(b<a){a=b;b=(a+x/a)>>1n;}return a;}
const S=x=>{let a=sqi(x[0]*Q),b=sqi(x[1]*Q);return [a,b*b===x[1]*Q?b:b+1n];};
const P=(x,n)=>Array.from({length:n}).reduce(a=>M(a,x),iv(1));
const F=n=>Array.from({length:n},(_,i)=>BigInt(i+1)).reduce((a,b)=>a*b,1n);
const at=(x,n)=> D(P(x,n),[F(n)*Q,F(n)*Q]);
const sc=(x,odd)=>{let t=iv(0),sg=1;for(let n=odd;n<=24;n+=2,sg=-sg){let a=at(x,n);t=A(t,sg>0?a:N(a));}
const e=at(iv(2.4),25)[1];return A(t,[-e,e]);};
const sin=x=>sc(x,1),cos=x=>sc(x,0);
const pi=hull("3.14159265358979","3.14159265358980"),q3=S(iv(3)),q2=S(iv(2)),qp=S(pi),kap=D(pi,iv(3)),sig=D(q3,iv(2)),h=A(kap,sig),k=M(iv(4),S(A(D(M(iv(2),pi),iv(3)),D(q3,iv(4))))) ,c=S(U(D(M(iv(8),pi),iv(3)),M(iv(2),q3)));
const m0=x=>D(U(x,M(sin(x),cos(x))),M(iv(2),P(sin(x),2))),j=x=>D(x,sin(x));
const checks=[];function inside(name,x,a,b){checks.push({name,lo:Number(x[0])/Number(Q),hi:Number(x[1])/Number(Q),pass:(a===null||x[0]>iv(a)[1])&&(b===null||x[1]<iv(b)[0])});}
for(const [p,ql,qu,hl,hu] of [[.8,.745,.746,6.77,6.78],[.93,.872,.873,7.11,7.12]]){const v=iv(p),sp=sin(v);inside('q'+p,D(sp,sin(A(kap,v))),ql,qu);let H=A(U(M(iv(2),pi),M(iv(2),U(v,M(sp,cos(v))))),M(M(iv(2),P(sp,2)),U(m0(A(kap,v)),m0(U(kap,v)))));inside('H'+p,H,hl,hu);}
for(const [H,R,T] of [[6.28,.75,-.073],[6.70,.88,-.049],[7.10,1,-.016]]){const a=U(M(M(iv(2),P(iv(.23),2)),P(iv(H),2)),M(iv(3),iv(R))),b=U(iv(.25),M(P(iv(.23),4),P(iv(H),2)));inside('disc'+H,U(iv(1),M(iv(4),M(a,b))),null,T);inside('a'+H,a,1,null);}
const th=iv(.239),di=iv(1.2735),up=A(M(iv(2),kap),th),lo=U(M(iv(2),kap),th);
inside('trial m',M(D(P(di,2),iv(2)),A(m0(lo),m0(th))),1.0003,1.0004);inside('trial n',M(D(P(di,2),iv(2)),U(m0(up),m0(th))),2.1319,2.132);inside('trial length',M(di,A(A(j(lo),j(up)),j(th))),7.857,7.858);
for(const [x,eta,a,b,c] of [[1,0,.267,.694,.221],[1,.08,.278,.671,.079],[1.46,0,.448,.9,-.018],[1.46,.08,.473,.898,-.16]]){let X=iv(x),Y=A(X,iv(eta)),T=A(iv(1),P(X,2)),SS=A(T,P(Y,2)),U0=A(T,M(iv(3),P(Y,2))),price=M(qp,A(iv(1),A(X,Y)));const E0=S(M(M(iv(6),q3),SS)),E1=A(M(D(sig,S(kap)),S(U0)),D(M(M(iv(3),S(kap)),SS),S(U0))),E2=M(iv(4),S(D(M(iv(2),T),U(iv(4),h))));for(const [i,E,f] of [[0,E0,a],[1,E1,b],[2,E2,c]])inside('corner '+x+' '+eta+' '+i,U(E,price),null,f);}
const B4=M(q2,S(A(pi,M(iv(4),U(D(iv(1),q3),D(pi,iv(6))))))),B8=S(M(iv(8),U(q2,iv(1))));inside('sqrt2K4',B4,2.59098,null);inside('K8',B8,1.82035,null);inside('margin',U(A(B4,M(iv(2),B8)),M(iv(3),qp)),.91430,null);inside('outer budget 1',U(k,M(iv(3.08),qp)),null,.901);inside('outer budget 2',U(iv(7.858),M(iv(3.92),qp)),null,.9101);
const AA=[D(q3,iv(6)),D(pi,iv(5)),D(M(iv(3),U(iv(4),h)),iv(4))],lim=[[.039,.24,1.24,.11],[.31,.15,.68,.77],[2.65,.59,.26,3.86]];
for(let i=0;i<3;i++){const a=AA[i],Z=i===0?M(iv(6),a):i===1?A(M(iv(3),a),sig):iv(4),r=S(D(a,iv(3))),alts=[A(M(M(iv(2),h),a),D(iv(2),iv(3))),M(k,r),A(iv(2),M(M(q2,c),r)),A(M(iv(4),a),M(c,r))];
for(let j=0;j<4;j++)inside('equal '+i+' '+j,U(alts[j],Z),lim[i][j],null);}
return checks;
})();
const failures=checks.filter(c=>!c.pass); console.log(JSON.stringify({tested:checks.length,failed:failures.length,checks},null,2)); if(failures.length) process.exitCode=1;
