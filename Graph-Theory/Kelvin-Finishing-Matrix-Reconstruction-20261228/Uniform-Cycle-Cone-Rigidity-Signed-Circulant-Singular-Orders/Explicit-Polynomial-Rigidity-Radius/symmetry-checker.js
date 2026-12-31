let checks=0,rows=0;
for(let n=4;n<=36;n++){
 const cd=(x,y)=>(y-x+n)%n,non=(x,y)=>{let d=cd(x,y);return d>1&&d<n-1};
 function coeff(x,y,z,w){let L=cd(x,y)-1,M=n-2-L;let zcw=cd(x,z),wcw=cd(x,w);if(zcw===0||wcw===0||zcw===L+1||wcw===L+1)return 0;
 if(zcw<=L&&wcw>L+1)return zcw*(wcw-(L+1));
 if(wcw<=L&&zcw>L+1)return(n-zcw)*(L+1-wcw);
 return 0;}
 for(let x=0;x<n;x++)for(let y=0;y<n;y++)if(non(x,y)){
 let sum=0,L=cd(x,y)-1,M=n-2-L,B=L*(L+1)*M*(M+1);
 for(let z=0;z<n;z++)for(let w=0;w<n;w++)if(non(z,w)){
 let a=coeff(x,y,z,w),b=coeff(z,w,x,y);
 if(a!==b)throw Error(JSON.stringify([n,x,y,z,w,a,b]));checks++;sum+=a;
 }
 if(2*sum!==B)throw Error("rowsum");rows++;
 }
}
console.log({checks,rows})