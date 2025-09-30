%% Signals and Systems Lab 5
% Part 2
% 2-1
%loaded hello.mat

% 2-3
% N =1000
% Alpha = 0.5
% y[n] = x[n] + 0.5x[n-1000]

% 2-4
a = [1]; %a values
b = [1 zeros(1,999) 0.5]; %b values

n = 0:3999; % discrete n values
delta = [1 zeros(1,length(n)-1)]; % impulse at 1

h_1 = filter(b, a, delta);

% plot h1n
figure;
subplot(3,1,1);
stem(n, h_1,'LineWidth',2);
xlabel('n'); ylabel('h_1[n]');
title('SS Impulse Response h1[n]');
grid on;

% Part 3
% 3-3 
b = 1;
a = [1 zeros(1,999) 0.5];

delta = [1 zeros(1, 3999)];

h_2 = filter(b, a, delta);

% plot h2n
subplot(3,1,2);
stem(n, h_2, 'LineWidth',2);
xlabel('n'); ylabel('h_2[n]');
title('SS Impulse Response h2[n]');
grid on;

% 3-4
h_3 = conv(h_1, h_2);
n3 = 0:length(h_3)-1; % h_3 is wider than h1 and h2
% plot h3n
subplot(3,1,3);
stem(n3, h_3, 'LineWidth',2);
xlabel('n'); ylabel('h_3[n]');
title(' SS Convolution Result h3[n]');
grid on;

% 3-5 
b = 1;
a = [1 zeros(1,999) 0.5];

z = filter(b, a, y);

% plot yn and zn
figure;

subplot(2,1,1);
plot(y); title('SS Echo signal y[n]');
xlabel('t'); ylabel('y[n]')

subplot(2,1,2);
plot(z); title('SS Restored signal z[n]');
xlabel('t'); ylabel('z[n]')

% sound(y,8000);
% sound(z,8000);

% 3-6
% parameters
N = 5000;
alpha = 0.75;
a = 1;
b = [1 zeros(1,N-1) alpha];

y = filter(b, a, x);
z = filter(b, a, y);

n = 0:length(x)-1; % n value from x length

figure;
subplot(3,1,1);
plot(n, x, 'LineWidth', 1.5); 
title('SS Input Signal x[n]');
xlabel('n'); ylabel('x[n]');
grid on;

subplot(3,1,2);
plot(n, y, 'LineWidth', 1.5);
title('SS Echo Signal y[n]');
xlabel('n'); ylabel('y[n]');
grid on;

subplot(3,1,3);
plot(n, z, 'LineWidth', 1.5);
title('SS Restored Signal z[n]');
xlabel('n'); ylabel('z[n]');
grid on;

sound(y,8000)