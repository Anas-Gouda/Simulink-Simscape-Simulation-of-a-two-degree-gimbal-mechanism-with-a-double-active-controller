function y = manifold(u)
lambda = 100;
m = tf([1 lambda],[1]);
r = 2;
m = m^r;
y = m*u ;
