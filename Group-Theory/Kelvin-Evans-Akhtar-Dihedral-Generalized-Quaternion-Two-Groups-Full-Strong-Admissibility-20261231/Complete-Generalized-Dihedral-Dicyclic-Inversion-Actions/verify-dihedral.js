const mod=(x,m)=>(x%m+m)%m,N=36,G=72;
function mul(a,b){let j=a>=N?1:0,l=b>=N?1:0,s=j?-1:1;let x=a%N,y=b%N;return (j^l)*N+mod(x%4+s*(y%4),4)+4*mod(Math.floor(x/4)%3+s*(Math.floor(y/4)%3),3)+12*mod(Math.floor(x/12)+s*Math.floor(y/12),3)}
function inv(a){return a>=N?a:mod(-(a%4),4)+4*mod(-(Math.floor(a/4)%3),3)+12*mod(-Math.floor(a/12),3)}
const f=[46,34,45,60,29,37,57,44,31,58,30,11,47,28,5,16,7,54,0,65,14,23,24,66,8,35,59,15,20,64,68,42,41,56,67,6,2,17,22,62,43,71,39,27,36,69,53,38,70,63,9,48,25,13,32,40,49,18,4,33,10,1,26,19,3,61,52,50,51,21,12,55];
function verify(f,mul,inv){let n=f.length;for(let a of [f,f.map((y,x)=>mul(x,y)),f.map((y,x)=>mul(inv(x),y))])if(a.some(x=>x<0||x>=n)||new Set(a).size!==n)throw Error('not SCM');return 3*n}
let values=verify(f,mul,inv);
// Central involution h is (2,0,0,0) in A=C4×C3².
let h=2;for(let x=0;x<G;x++)if(mul(x,h)!==mul(h,x)||mul(h,h)!==0)throw Error('central involution');
let fi=new Int32Array(G);f.forEach((y,x)=>fi[y]=x);let b=new Int8Array(G).fill(-1);for(let y=0;y<G;y++)if(b[y]<0){let z=fi[mul(h,f[y])];if(z===y)throw Error('fixed point');b[y]=0;b[z]=1}
let F=new Array(2*G);for(let y=0;y<G;y++){F[y]=f[y]+G*b[y];let hy=mul(h,y);F[G+hy]=mul(h,f[y])+G*b[y]}
const mul2=(x,y)=>mul(x%G,y%G)+G*((x>=G?1:0)^(y>=G?1:0)),inv2=x=>inv(x%G)+(x>=G?G:0);
let extensionValues=verify(F,mul2,inv2);console.log(JSON.stringify({seedInputs:G,seedOutputValues:values,extendedInputs:2*G,extendedOutputValues:extensionValues}));