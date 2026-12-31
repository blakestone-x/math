const range=n=>Array.from({length:n},(_,i)=>i);function path(r,b,h){let a=[];const D=x=>range(r).map(i=>x-i),R=t=>range(r).map(i=>Math.max(t-i,0)),U=(x,j)=>range(r).map(i=>x-Math.max(i-j,0));const join=(x,y)=>x.concat(y);const add=(x,j)=>x.map(t=>t+j);const push=x=>a.push(x);
for(let t=0;t<2*r-1;t++)push(range(2*r).map(i=>Math.max(t-i,0)));
let J1=b-r+1;for(let j=0;j<J1;j++)push(range(2*r).map(i=>2*r-1-i+j));
for(let j=0;j<r-h;j++)push(join(D(b+r+j),U(b,j)));
let H=b+2*r-h;for(let t=0;t<r-1;t++)push(join(D(H+t),R(t)));
let J2=b-3*r+1+h;let x=join(D(H+r-1),R(r-1));for(let j=0;j<J2;j++)push(add(x,j));
for(let j=0;j<r-1+h;j++)push(join(U(2*b,j),D(b-2*r+h+j)));
let A=b-r-1+2*h;for(let s=0;s<r;s++)push(join(range(r).map(i=>A+Math.max(s-i,0)),U(A,s)));
let G=A+r;for(let t=0;t<r-1;t++)push(join(D(G+t),R(t)));
let J3=b-r+1-h;x=join(D(G+r-1),R(r-1));for(let j=0;j<J3;j++)push(add(x,j));
for(let j=0;j<r;j++)push(join(range(r).map(i=>2*b-Math.max(i-j+1-h,0)),range(r).map(i=>b-Math.max(i-j+h,0))));
return a}
function check(r,b,h){let l=range(2*r).map(i=>i<r?2*b:b);l[h?2*r-1:r-1]--;let p=path(r,b,h),hist=Array(2*r+1).fill(0);let s=new Set;for(let j=0;j<p.length;j++){let x=p[j],key=x.join(",");if(s.has(key))throw Error("repeat");s.add(key);if(x.some((v,i)=>v<0||v>l[i]||(i&&v>x[i-1])))throw Error(JSON.stringify({r,b,h,j,x,l}));let y=x.map((v,i)=>v<l[i]&&(!i||x[i-1]>v)?v+1:0);for(let i=y.length-2;i>=0;i--)y[i]=Math.max(y[i],y[i+1]);if(y.join(",")!==p[(j+1)%p.length].join(","))throw Error(JSON.stringify({r,b,h,j,x,y,expected:p[(j+1)%p.length]}));hist[x.reduce((s,v,i)=>s+(v>(x[i+1]??0)),0)]++}
let expected=Array(2*r+1).fill(0);for(let j=0;j<2*r;j++)expected[j]++;for(let j=r;j<2*r;j++)expected[j]+=2;expected[r]+=r;expected[r+1]++;for(let j=r+2;j<2*r;j++)expected[j]+=2;for(let j=3;j<2*r;j+=2)expected[j]++;expected[2*r]=3*b-5*r+3;
if(hist.join()!==expected.join())throw Error(JSON.stringify({r,b,h,hist,expected}));return p.length}
let cases=0,steps=0;for(let r=2;r<=100;r++)for(let b=3*r;b<=3*r+20;b++)for(let h=0;h<2;h++){steps+=check(r,b,h);cases++}
console.log(JSON.stringify({cases,steps}));
