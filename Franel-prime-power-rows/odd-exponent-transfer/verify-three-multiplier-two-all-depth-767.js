"use strict";

function evalDriver(s,b1,b2,b3){
 const pow=i=>3n**BigInt(i), U=3**s, S=pow(3*s-1), m=pow(3*s+4);
 function mod(x){return (x%m+m)%m;}
 function inv(x){let a=mod(x),y=m,c=1n,k=0n;while(y){const j=a/y;[a,y]=[y,a-j*y];[c,k]=[k,c-j*k];}if(a!==1n)throw Error("not a unit");return mod(c);}
 let d=0n,w=0n,K=0n,T=0n;
 // c=(2/3)*log(-2)
 function log(){let r=0n;for(let i=1;i<=3*s+12;i++){let j=i,v=0;while(j%3===0){j/=3;v++;}r-=pow(i-v)*inv(BigInt(j));}return r;}
 d=mod(-2n*pow(s-1)*log()*BigInt(b1));
 for(let k=0;k<U;k++){
  if(k){let j=k,v=s;while(j%3===0){j/=3;v--;}
   const u=inv(BigInt(j));
   const L=mod(-BigInt(b1)*pow(v)*u-BigInt(b2)*pow(2*v)*u*u*inv(2n)-BigInt(b3)*pow(3*v-1)*u*u*u);
   if(k%3)d=mod(d+L);else w=mod(w+L);
  }
  const a=w+d,sign=k%2?-1n:1n;
  K=mod(K+sign*(a*a-w*w));T=mod(T+sign*(a*a*a-w*w*w));
 }
 if(K%S||T%(3n*S))throw Error("scale");
 return [Number(K/S*inv(2n)%9n),Number(T/(3n*S)*inv(2n)%9n)];
}

function mod(x,m){return (x%m+m)%m}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function topMoments(q){
 const pw=Array.from({length:4*q+55},(_,i)=>3n**BigInt(i));
 const prec=3*q+4,M=pw[prec],V=pw[prec+q+10],S=pw[3*q-1],P=3**q,U=P/3;
 const li=[null];
 function unitInv(d){return inv(BigInt(d),V);}
 for(let j=1;j<=prec+q+10;j++){let n=j,v=0;while(n%3===0){n/=3;v++}li[j]=[v,pw[v],inv(BigInt(n),M)]}
 function log(y,v0){let s=0n,yp=1n;for(let j=1;j<li.length&&j*v0<prec+q+10;j++){const [v,d,c]=li[j];yp=yp*y%V;if(j*v0-v>=prec)continue;s+=BigInt(j%2?1:-1)*(yp/d%M)*c;}return mod(s,M);}
 function pow(x,e){let y=1n;while(e){if(e%2)y=y*x%M;x=x*x%M;e=Math.floor(e/2);}return y;}
 const logR=BigInt(2*(P-U))*log(V-3n,1);
  let w=0n,d=mod(-logR,M), out=[];
  for(let i=0;i<3;i++){
    let m=0n,kk=0n,t=0n,qq=0n,rr=0n;
    for(let k=i*U;k<(i+1)*U;k++){
        if(k){let a=k,v=q;while(a%3===0){a/=3;v--}let y=mod(-2n*pw[v]*unitInv(a),V);
        if(k%3) d=mod(d+log(y,v),M); else if(k%U) w=mod(w+log(y,v),M);}
        let s=k%2?-1n:1n;if(i%2)s=-s;
        let a=mod(w+d,M);
        m+=s*d;kk+=s*(a*a-w*w);t+=s*(a*a*a-w*w*w);qq+=s*(a*a*a*a-w*w*w*w);rr+=s*(a*a*a*a*a-w*w*w*w*w);
    }
    out.push([[m,pw[3*q-3],1n],[kk,pw[3*q-2],2n],[t,pw[3*q],2n],[qq,pw[3*q],8n],[rr,pw[3*q],40n]].map(([n,p,f])=>{n=mod(n,M);if(n%p)throw Error("size");return Number(mod(n/p*inv(f,M),27n));}));
  }
 return out;
}

function check(q){
 const s=q-1;
 const cases=[[1,0,0,5,3],[1,1,0,8,3],[1,0,1,6,6],[0,1,0,3,0],[0,1,1,3,0],[1,1,1,0,6],[2,4,8,3,3],[2,8,42,8,6]];
 const raw=cases.map(([a,b,c,k,t])=>{const x=evalDriver(s,a,b,c);if(x[0]!==k||x[1]!==t)throw Error("driver moments");return x;});
 const moments=topMoments(q);
 if(JSON.stringify(moments)!==JSON.stringify([[1,2,15,24,0],[17,20,15,24,0],[25,2,15,24,0]]))throw Error("top moments");
 const [m,k,t,Q]=moments[1];
 const c4=((Q-32*m-24*k-12*t)%27+27)%27;
 const c5=((9-96*m-96*k)%27+27)%27;
 if(c4!==8||c5!==21)throw Error("top assembly");
 console.log(JSON.stringify({q,rawDriverKTmod9:raw,topMomentsMod27:moments,c4,c5}));
}
for(let q=4;q<=9;q++)check(q);
