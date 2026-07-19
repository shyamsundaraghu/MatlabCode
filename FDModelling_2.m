% Mechanical modelling - Frequency Domain
clc;clearvars;close all;

% Atomsphere parameters
p=1.21;    % Density of air
c=343;     % Speed of sound
Vb=0.15;
% Thiele-Small Parameters
Re=5;      % Resistance of the coil
Le=2.3e-3; % Inductance of the coil
Bl=27;     % Force factor of the coil
Mms=0.19;  % Moving mass
Vas=0.297; % Volume of air displaced by the diaphragm
Qms=7.2;
Qes=0.31;
Qts=0.29;
Sd=0.1225;

Cms=Vas/(p*c^2*Sd^2);       % Compliance of the spring
Cair=Vb/(p*c^2*Sd^2);
Cms=(Cms*Cair)/(Cms+Cair);
Rms=sqrt(Mms/Cms)/Qms;      % Mechanical resistance of the driver

% Frequency sweep settings
fmin=1;                    % Hz
fmax=20000;                 % Hz
Npts=500;
f=logspace(log10(fmin),log10(fmax),Npts);
w=2*pi*f;                   % Angular frequency
k=w/c;                      % Wavenumber
V0=5;
V=V0*ones(size(w));
Zms=Rms+1j.*w.*Mms+1./(1j.*w.*Cms);
Denom=(Bl)^2+(Re+1j.*w.*Le).*Zms;
U=((Bl).*V)./Denom;
X=U./(1j.*w);
I=(Zms.*V)./Denom;

%Plotting the response 
figure('Name','Driver response: 18Sound - 18lw 1400','Color','w')
semilogx(f,20*log10(abs(U)),'Color','r','LineWidth',1.8);
grid on; xlabel('Fequency Hz'); ylabel('|U(w)|m/s');
title('Frequency response - Cone Velocity');
legend('Cone Velocity')
