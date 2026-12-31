const assert=(x,m)=>{if(!x)throw Error(m)};
const bases=[];
for(let d=2;d<=8;d++){const N=1<<d; let f;
 for(let a=1;a<N&&!f;a++){
  // companion polynomial multiplication matrix; irreducibility not required, only invertible and I+invertible
  let m=x=>((x<<1)&(N-1))^((x>>(d-1))?a:0);
  if(new Set(Array.from({length:N},(_,x)=>m(x))).size===N&&new Set(Array.from({length:N},(_,x)=>x^m(x))).size===N)f=m;
 }
 bases.push({N,mul:(x,y)=>x^y,inv:x=>x,h:1,f});
}
for(let {k,f} of [{"k":3,"f":[12,28,16,20,4,9,14,17,31,7,35,22,25,15,29,34,19,5,10,30,0,3,8,13,23,1,33,11,6,24,27,32,2,18,21,26]},{"k":9,"f":[52,39,42,45,85,88,91,11,4,62,12,5,18,13,24,27,65,68,44,37,40,43,46,51,0,94,97,9,101,104,107,56,22,25,67,70,73,76,79,82,48,86,89,3,6,100,103,106,55,58,61,64,30,33,34,53,2,96,99,17,16,15,57,1,26,29,50,74,38,41,36,84,71,90,93,7,10,102,14,31,59,23,63,66,32,35,75,78,81,49,87,92,95,98,8,19,105,54,20,60,28,21,69,72,77,80,83,47]}]){let m=6*k,N=2*m;const mul=(x,y)=>((x%m+(x>=m?-1:1)*(y%m)+m)%m)+m*((x>=m)^(y>=m));bases.push({N,mul,inv:x=>x>=m?x:(m-x)%m,h:m/2,f:x=>f[x]});}
let cases=0,outs=0;
for(const {N,mul,inv,h,f} of bases){
 const fi=Array(N);for(let x=0;x<N;x++)fi[f(x)]=x;
 const t=x=>fi[mul(h,f(x))],b=x=>Number(x>t(x));
 for(let n=2;n<=120;n+=2)if(n%3){let seen=[new Set(),new Set(),new Set()];
  for(let x=0;x<N;x++)for(let j=0;j<n;j++){let s=j>=n/2,y=s?mul(h,x):x,X=s?mul(h,f(y)):f(y),J=(2*j+b(y))%n;
   let vals=[[X,J],[mul(x,X),(j+J)%n],[mul(inv(x),X),(n+J-j)%n]];
   vals.forEach(([v,w],i)=>{let key=v*n+w; assert(!seen[i].has(key),[N,n,x,j,i]);seen[i].add(key);outs++})
  }cases++;
 }
}
console.log({cases,outs});