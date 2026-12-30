const SCALE=1000000000000n,Z=0n,O=SCALE;
function f(x){let neg=x.startsWith('-');if(neg)x=x.slice(1);let [a,b='']=x.split('.');if(b.length>12)throw Error('too many digits');return (neg?-1n:1n)*(BigInt(a)*SCALE+BigInt(b.padEnd(12,'0')))}
function floor(a,b){if(b<0n){a=-a;b=-b}let q=a/b;if(a<0n&&a%b!==0n)q--;return q}
function ceil(a,b){return -floor(-a,b)}
function add(a,b){return[a[0]+b[0],a[1]+b[1]]}
function neg(a){return[-a[1],-a[0]]}
function sub(a,b){return add(a,neg(b))}
function mul(a,b){let c=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[floor(c.reduce((x,y)=>x<y?x:y),O),ceil(c.reduce((x,y)=>x>y?x:y),O)]}
function div(a,b){if(b[0]<=0n)throw Error("denominator");let c=[[a[0]*O,b[0]],[a[0]*O,b[1]],[a[1]*O,b[0]],[a[1]*O,b[1]]];return[c.map(([x,y])=>floor(x,y)).reduce((x,y)=>x<y?x:y),c.map(([x,y])=>ceil(x,y)).reduce((x,y)=>x>y?x:y)]}
const I=x=>[x,x],one=I(O),two=I(2n*O),PI=[3141592653589n,3141592653590n],PI2=div(PI,two),PI4=div(PI,I(4n*O));
function sq(a){if(a[0]>=0n)return mul(a,a);if(a[1]<=0n)return mul(neg(a),neg(a));return[0n,mul(I((-a[0]>a[1]?-a[0]:a[1])),I((-a[0]>a[1]?-a[0]:a[1])))[1]]}
function atSmall(a){let aa=mul(a,a),p=a,sum=I(0n);for(let j=0;j<18;j++){let term=div(p,I(BigInt(2*j+1)*O));sum=add(sum,j%2?neg(term):term);p=mul(p,aa)}let err=div(p,I(37n*O));return[sum[0]-1n,sum[1]+err[1]+1n]}
function atanPos(x){if(x===0n)return I(0n);if(x>O){let r=div(one,I(x));return sub(PI2,[atanPos(r[0])[0],atanPos(r[1])[1]])}if(x>O/2n){let z=div(I(O-x),I(O+x));return sub(PI4,atSmall(z))}return atSmall(I(x))}
function atanI(a){return[atanPos(a[0])[0],atanPos(a[1])[1]]}
function logSmall(z){let r=div(sub(z,one),add(z,one)),r2=mul(r,r),p=r,sum=I(0n);for(let j=0;j<16;j++){sum=add(sum,div(p,I(BigInt(2*j+1)*O)));p=mul(p,r2)}let rem=div(p,mul(I(33n*O),sub(one,r2)));let lo=mul(two,sum),hi=mul(two,add(sum,rem));return[lo[0]-1n,hi[1]+1n]}
const LOG2=logSmall(I(2n*O));
function logPos(q){let n=0;while(q[0]>=2n*O){q=div(q,two);n++}return add(logSmall(q),mul(I(BigInt(n)*O),LOG2))}
function atanhPos(x){if(x===0n)return I(0n);return div(logPos(div(I(O+x),I(O-x))),two)}
function th(h,y){if(h===0n)return y===0n?I(0n):PI2;return atanI(div(I(y),I(h)))}
function Q(H,Y,s,L,k){let r=div(Y,add(one,sq(Y))),g=mul(sub(one,sq(H)),r);let t=[th(H[1],Y[0])[0],th(H[0],Y[1])[1]];let v=add(sub(g,mul(s,t)),mul(L,atanI(Y)));if(k!==0n){let ah=[atanhPos(H[0])[0],atanhPos(H[1])[1]];v=sub(v,mul(I(k),ah));}return v}
function der(H,Y,s,L,k){let hh=sq(H),yy=sq(Y),D=add(hh,yy);if(D[0]<=0n)return null;let V=add(one,yy);let dh=add(neg(div(mul(mul(two,H),Y),V)),div(mul(s,Y),D));if(k!==0n)dh=sub(dh,div(I(k),sub(one,hh)));let dy=add(sub(div(mul(sub(one,hh),sub(one,yy)),sq(V)),div(mul(s,H),D)),div(L,V));return[dh,dy]}
function upper(H,Y,s,L,k){let a=Q(H,Y,s,L,k)[1],D=der(H,Y,s,L,k);if(!D)return a;let h=(H[0]+H[1])/2n,y=(Y[0]+Y[1])/2n;let q=Q(I(h),I(y),s,L,k)[1],dh=[H[0]-h,H[1]-h],dy=[Y[0]-y,Y[1]-y];let b=q+mul(D[0],dh)[1]+mul(D[1],dy)[1];return a<b?a:b}
function verify(s,k,cap,cut){let L=I(f('0.525549')),S=I(f(s)),K=f(k),C=f(cap),T=cut===null?null:f(cut),stack=[[[0n,T===null?O:f('0.999')],[0n,10n*O]]],n=0,accepted=0,pruned=0,max=-(1n<<60n);while(stack.length){let[H,Y]=stack.pop();n++;if(n>300000)return {fail:"budget",n,accepted,pruned};if(T!==null&&upper(H,Y,S,L,0n)<T){pruned++;continue;}let u=upper(H,Y,S,L,K);if(u<=C){accepted++;if(u>max)max=u;continue;}let h=H[1]-H[0],y=Y[1]-Y[0];if(h<100n&&y<100n)return{fail:"box",H:H.map(String),Y:Y.map(String),u:String(u),n};if(h>=y/2n){let m=(H[0]+H[1])/2n;stack.push([[H[0],m],Y],[[m,H[1]],Y])}else{let m=(Y[0]+Y[1])/2n;stack.push([H,[Y[0],m]],[H,[m,Y[1]]])}}return{n,accepted,pruned,max:String(max),cap:String(C)}}


const cases=[["0.664418","0","0.052852",null],["0.724932","0","0.000083",null],["0.714728","0","0.006235",null],["0.704524","0","0.014304",null]];
const expected=[[["0.664418","0","0.052852",null],{"n":1371,"accepted":686,"pruned":0,"max":"52851994220","cap":"52852000000"}],[["0.724932","0","0.000083",null],{"n":10557,"accepted":5279,"pruned":0,"max":"82998837","cap":"83000000"}],[["0.714728","0","0.006235",null],{"n":2531,"accepted":1266,"pruned":0,"max":"6234986533","cap":"6235000000"}],[["0.704524","0","0.014304",null],{"n":2199,"accepted":1100,"pruned":0,"max":"14303995946","cap":"14304000000"}]];
const results=cases.map(c=>[c,verify(...c)]);if(JSON.stringify(results)!==JSON.stringify(expected))throw Error("bare mismatch");console.log(JSON.stringify(results,null,2));
