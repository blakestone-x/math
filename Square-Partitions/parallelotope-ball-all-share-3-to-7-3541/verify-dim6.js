const G=(a,b)=>b?G(b,a%b):a<0n?-a:a;const Q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const g=G(a,b);return[a/g,b/g];};const A=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),N=x=>[-x[0],x[1]],D=(x,y)=>A(x,N(y)),M=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),V=(x,y)=>Q(x[0]*y[1],x[1]*y[0]),P=(x,k)=>Q(x[0]**BigInt(k),x[1]**BigInt(k)),lt=(x,y)=>D(y,x)[0]>0n, fl=x=>Number(x[0])/Number(x[1]);const sum=(r,n)=>{let v=Q(0);for(let j=0;j<=n;j++)v=A(v,M(Q(j%2?-1:1,2*j+1),P(r,2*j+1)));return v;};const pL=Q(3141592653589n,10n**12n),pU=Q(3141592653590n,10n**12n);if(!lt(pL,D(M(Q(16),sum(Q(1,5),11)),M(Q(4),sum(Q(1,239),4))))||!lt(D(M(Q(16),sum(Q(1,5),12)),M(Q(4),sum(Q(1,239),5))),pU))throw 'pi';const S=(m,t,s,c)=>m===0?t:D(M(Q(m-1,m),S(m-2,t,s,c)),M(Q(1,m),M(P(s,m-1),c)));const caps=Qq=>{const x=V(D(Q(1),P(Qq,2)),A(Q(1),P(Qq,2))),z=V(M(Q(2),Qq),A(Q(1),P(Qq,2))),r=V(z,x),tL=sum(V(x,z),19),tU=sum(V(x,z),20);const cu=M(V(Q(16,5),pL),A(S(6,D(M(pU,Q(1,2)),tL),z,x),M(P(r,6),S(6,tU,x,z))));const e6=M(V(Q(8388608,3),P(pU,3)),M(P(r,30),P(S(4,tL,x,z),6)));return[cu,e6];};const ps=[6250,6420,6530,6640,6740,6820,6890,6341];const keep=ps.map(q=>caps(Q(q,10000)));
const C=[155536,169359,178540,187895,196540,203547,209739,162878].map(x=>Q(x,1000000));
const E=[846786,889724,916794,943242,966708,985062,1000803,869928].map(x=>Q(x,1000000));
const L=Q(23,20), u=Q(9999,10000);
function require(b,label){if(!b) throw Error(label);}
for(let i=0;i<ps.length;i++){
 const q=Q(ps[i],10000), x=V(D(Q(1),P(q,2)),A(Q(1),P(q,2))), z=V(M(Q(2),q),A(Q(1),P(q,2)));
 require(lt(Q(0),V(x,z))&&lt(V(x,z),Q(1)),'arctan argument '+(i+1));
 require(lt(Q(0),S(4,sum(V(x,z),19),x,z)),'positive lower area '+(i+1));
 require(lt(keep[i][0],C[i]),'cap upper share '+(i+1));
 require(lt(P(E[i],6),keep[i][1]),'cap lower perimeter '+(i+1));
}
const nv=i=>M(M(Q(243,2),P(pU,3)),P(C[i],5));
const p4=i=>M(M(P(L,2),M(Q(8),P(pU,2))),P(C[i],3));
const p3=i=>M(M(P(L,3),M(Q(9,2),pU)),P(C[i],2));
require(lt(nv(0),P(M(u,E[0]),6)),'native anchor');
for(const i of [1,2,3])require(lt(p4(i),P(M(u,E[i-1]),4)),'rank four '+(i+1));
for(const i of [4,5,6])require(lt(p3(i),P(M(u,E[i-1]),3)),'rank three '+(i+1));
require(lt(Q(1),M(u,E[6])),'median tail');
require(lt(nv(7),P(V(Q(1),L),6)),'large L crossing');
require(lt(V(Q(1),L),M(u,E[7])),'large L ratio');
console.log('All exact d=6 guards passed');