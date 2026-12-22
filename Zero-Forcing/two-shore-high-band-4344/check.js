
const P=10n**16n;
const v=(n,d=1n)=>BigInt(n)*P/BigInt(d);
const mul=(x,y)=>x*y/P, div=(x,y)=>x*P/y;
const ceil=(n,d)=> (n+d-1n)/d;
const max=(...a)=>a.reduce((x,y)=>x>y?x:y),min=(...a)=>a.reduce((x,y)=>x<y?x:y);
const atanh2=z=>{let w=z,s=0n;for(let j=1n;j<=39n;j+=2n){s+=w/j;w=mul(mul(w,z),z);}return 2n*s;};
const LN2=atanh2(P/3n);
const ll=x=>{if(x<P)throw 'x<1';let k=0n;while(x>=2n*P){x/=2n;k++;}return k*LN2+atanh2(div(x-P,x+P));};
// for all inputs here (<=10^5), ln x is between ll(x) and ll(x)+10^-11; see rational error in prose
const err=100000n;
const positive=x=>{if(!x)return [0n,0n];const lo=ll(div(P,x));return [-mul(x,lo+err)-2n,-mul(x,lo)+2n];};
const H=(a,r)=>{const A=positive(a),R=positive(r),D=positive(a-r);return [A[0]-R[1]-D[1],A[1]-R[0]-D[0]];};
const lower=(t,X,E,q=P)=>{if(t<=0n)return 0n;const z=P+ceil(2n*E*q,t),zlo=P+2n*E*q/t;return (t*q/P)*ll(P+mul(X,zlo))/z;};
const M=v(481,1000), Q=2n*M, X=div(3n*M-P,P-2n*M), bound=v(73,1000);
const ck1=([l,L,d,D])=>{
 if(l+d>M)return true;
 const s=M-L, i=max(0n,M-L-D);
 return max(lower(s,X,v(3,2)-2n*l+2n*D),lower(l,P,v(3,2)-2n*(M-L)+L/2n+1n,Q),lower(l+d,P,v(3,2)-2n*i+L+2n*D,Q))>bound;
};
const total=H(P-M,M)[1];
const ck2=([a,A,l,L])=>{
 if(l>P-a)return true;
 const f=3n*(2n*A-P), x=div(2n*M+a-P,P-2n*M),q=v(181,219), t=max(0n,P-A-L-2n*f),u=min(v(3,10),max(0n,l-f));
 return max(lower(t,x,3n*A+2n*t),lower(u,q,3n*A+u/2n+1n))+H(a,M)[0]>total;
};
const split=(initial,ck)=>{let stack=[initial],n=0;while(stack.length){const b=stack.pop();n++;if(ck(b))continue;
 const [a,A,l,L]=b;
 if(max(A-a,L-l)<P/100000n)throw [b.map(String),n];
 if(A-a>L-l){const h=(a+A)/2n;stack.push([a,h,l,L],[h,A,l,L]);}
 else {const h=(l+L)/2n;stack.push([a,A,l,h],[a,A,h,L]);}
 }return n;};
const ans1=split([0n,M,0n,M],ck1),ans2=split([v(505,1000),P-M,0n,v(495,1000)],ck2);
const b=v(495,1000);
if(total-H(b,M)[0]>=bound||H(P-b,b)[1]>=bound)throw 'endpoint';
console.log({small_shore_boxes:ans1,large_shore_boxes:ans2});
