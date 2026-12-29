let ratios=0,endpoint=0,separation=0;
function leSurd(a,b,c){ // a+b sqrt(c) >=0 with each rational represented numerator denominator
 const [an,ad]=a,[bn,bd]=b,[cn,cd]=c;let A=an*bd,B=bn*ad;if(A>=0n&&B>=0n)return true;if(A<0n&&B<0n)return false;let diff=A*A*cd-B*B*cn;return A>=0n?diff>=0n:diff<=0n;}
for(let [u,v] of [[1,100],[1,1000],[1,13],[1,21],[2,211],[1,3],[1,2]]){let P=BigInt(u),D=BigInt(v),rn=D-P,rd=2n*D,N=7,S=rd**BigInt(N),levels=[[[0n,S]]],gaps=[];for(let n=0;n<N;n++){let next=[];for(let [a,b] of levels[n]){let l=(b-a)*rn/rd;gaps.push([a+l,b-l,n]);next.push([a,a+l],[b-l,b]);}levels.push(next);}
for(let i=0;i<gaps.length;i++)for(let j=i+1;j<gaps.length;j++){let [a,b,n]=gaps[i],[c,d,m]=gaps[j],small=n>=m?[a,b]:[c,d];let sep=c>=b?c-b:a-d;if(sep<0n||sep*P*rd <(small[1]-small[0])*rn*D)throw Error('separation');separation++;}
let pts=[...new Set(levels[5].flat().map(String))].map(BigInt).sort((a,b)=>a<b?-1:a>b?1:0);
for(let i=0;i<pts.length;i++)for(let j=i+1;j<pts.length;j++){let a=pts[i],b=pts[j],Q,lev;for(let n=0;n<N;n++){let z=levels[n].find(([x,y])=>x<=a&&b<=y);if(!z)break;Q=z;lev=n;}if(!Q)throw Error('parent');let [x,y]=Q,L=y-x,c=x+L*rn/rd,e=y-L*rn/rd;let R=b-a;let rl=c-a,rr=b-e;if(rl<0n||rr<0n||R!==e-c+rl+rr)throw Error('split');
if(rl||rr){let jodd=1,len=L*rn/rd;while(rl<=len*rn/rd&&rr<=len*rn/rd){jodd+=2;len=len*rn/rd*rn/rd;if(!len)throw Error('insufficient');}if(jodd>=3&&R*rd> (e-c)*rd+2n*len*rd*rd/rn)throw Error('odd geometry');}endpoint++;}
for(let j=3;j<=401;j+=2){if(P*100n>D)continue;let v=(j-1)/2,tn=rn**BigInt(v),td=rd**BigInt(v);let ln=rn**BigInt(j-1),ld=rd**BigInt(j-1);let Qn=P*ld+2n*ln*D,Qd=D*ld; // p+2rho^(j-1)
let A=[(td*td*rd+tn*tn*rn)*Qd-(rd+rn)*td*td*Qn,td*td*rd*Qd];
let B=[2n*(tn*Qd-td*Qn),td*Qd];
if(!leSurd(A,B,[rn,rd]))throw Error('ratio');ratios++;}}
console.log({ratios,endpoint,separation});