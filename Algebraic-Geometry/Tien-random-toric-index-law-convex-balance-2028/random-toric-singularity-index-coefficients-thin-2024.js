function coeff(r,k){
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const F=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}if(!d)throw Error();let g=gcd(n,d);return [n/g,d/g]};
const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),sub=(a,b)=>F(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]);
const scale=(a,n)=>F(a[0]*n,a[1]);
function clip(P,L,c){let out=[];for(let i=0;i<P.length;i++){let u=P[i],v=P[(i+1)%P.length],val=p=>sub(add(scale(p[0],L[0]),scale(p[1],L[1])),F(c));let a=val(u),b=val(v),A=a[0]<=0n,B=b[0]<=0n;if(A)out.push(u);if(A!==B){let t=div(a,sub(a,b));out.push([add(u[0],mul(t,sub(v[0],u[0]))),add(u[1],mul(t,sub(v[1],u[1])))])}}return out}
function area2(P){let z=F(0);for(let i=0;i<P.length;i++){let u=P[i],v=P[(i+1)%P.length];z=add(z,sub(mul(u[0],v[1]),mul(u[1],v[0])))}return F(z[0]<0n?-z[0]:z[0],z[1])}
let low=F(0),cells=0;function walk(P,x,y,A,B,i){if(i===r){if(B<k){low=add(low,area2(P));cells++}return}for(let w=1;w<=k+r-1;w++){let W=BigInt(w),L=[W*y[0]-x[0],W*y[1]-x[1]],M=[x[0]-(W+1n)*y[0],x[1]-(W+1n)*y[1]];let R=clip(clip(P,L,1),M,-1);if(!R.length ||area2(R)[0]===0n)continue;let C=w*B-A;if(C<=0)throw Error("nonpositive");walk(R,y,L,B,C,i+1)}}
walk([[F(0),F(1)],[F(1),F(0)],[F(1),F(1)]],[1n,0n],[0n,1n],0,1,0);let tail=sub(F(1),low);return {tail:tail.map(String).join("/"),cells};
}
const expected=[[{"tail":"0/1","cells":1},{"tail":"0/1","cells":1},{"tail":"0/1","cells":1},{"tail":"0/1","cells":1},{"tail":"0/1","cells":1}],[{"tail":"2/3","cells":1},{"tail":"1/3","cells":2},{"tail":"1/5","cells":3},{"tail":"2/15","cells":4},{"tail":"2/21","cells":5}],[{"tail":"13/15","cells":2},{"tail":"5/7","cells":4},{"tail":"2/5","cells":7},{"tail":"34/105","cells":9},{"tail":"17/105","cells":13}],[{"tail":"191/210","cells":3},{"tail":"169/210","cells":6},{"tail":"139/210","cells":11},{"tail":"562/1155","cells":15},{"tail":"17942/45045","cells":22}],[{"tail":"3238/3465","cells":4},{"tail":"1028/1155","cells":8},{"tail":"2449/3003","cells":16},{"tail":"166/231","cells":22},{"tail":"20681/45045","cells":31}],[{"tail":"941/990","cells":5},{"tail":"27449/30030","cells":11},{"tail":"278297/340340","cells":21},{"tail":"136687/180180","cells":30},{"tail":"66403/97812","cells":43}]];
for(let r=0;r<expected.length;r++)for(let k=2;k<=6;k++){let x=coeff(r,k);if(x.tail!==expected[r][k-2].tail||x.cells!==expected[r][k-2].cells)throw Error("mismatch");}console.log("All 30 exact rational coefficients PASS");

