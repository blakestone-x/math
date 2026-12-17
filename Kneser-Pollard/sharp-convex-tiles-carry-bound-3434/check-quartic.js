// Verify the degree-four polynomial identity in Section 3.
// All arithmetic is exact. The substitutions x=z+v+u, y=z+v
// give a polynomial of degree at most four in each of u,v,z.
// Thus the 5 x 5 x 5 tensor interpolation grid certifies equality.
const J=(l2,d2,p2,q2)=>24n*d2*l2*l2-4n*(p2+q2)*l2**3n+l2**4n;
// J uses doubled arguments and returns 384 times the simplex integral.
const positive=x=>x>0n?x:0n;
const sector=(x,y,z)=>{
  const D=x*y+y*z+z*x,p=x+z,q=y+z,a2=y+z,b2=x+z,c2=x+y;
  return J(c2,2n*D,2n*p,2n*q)
    -J(positive(x-z),2n*D-p*a2,2n*p,2n*q-a2)
    -J(positive(y-z),2n*D-q*b2,2n*p-b2,2n*q);
};
let checks=0;
for(let u=0n;u<5n;u++) for(let v=0n;v<5n;v++) for(let z=1n;z<6n;z++){
  const y=z+v,x=y+u,D=x*y+y*z+z*x;
  const lhs=sector(x,y,z)+sector(y,z,x)+sector(z,x,y);
  const rhs=27n*D*D+3n*z*z*(6n*x*y-2n*(x+y)*z+z*z)-(2n*x-y-z)*(y-z)**3n;
  if(lhs!==4n*rhs) throw Error(`Mismatch at ${x}, ${y}, ${z}`);
  checks++;
}
if(checks!==125) throw Error("Wrong grid size");
console.log("PASS: 125 exact interpolation checks");
