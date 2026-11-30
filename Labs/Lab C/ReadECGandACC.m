% this code will read in the ECG data and plot time signal and mag spectrum
clear all;


%BR
% regular heartbeat data in this file
T=readtable('14May6amBR.csv');

% first adn 2nd column are the data we want
time=T.Var1;
ECG=T.Var2;

figure(1);
subplot(231); % plot raw data
plot(time,ECG);
ylabel('ECG [mV]');
xlabel('time [s]')
title('Baseline recording - time domain')
signal=ECG;
[spec f]=ComputeSpectrum(signal',time');

subplot(232);
plot(f,spec) %plots entire spectrum, it will be symmetric recall!
xlim([0 10]) % limit to just look at 0 to 10 Hz
xlabel('frequency [Hz]')
title('Spectrum of baseline recording')


%AF
% abnormal data in here
T=readtable('14May545AF.csv');
time=T.Var1;
ECG=T.Var2;

subplot(234);
plot(time,ECG);
ylabel('ECG [mV]');
xlabel('time [s]')
title('Triggered and suspected AFib in time')
signal=ECG;
[spec f]=ComputeSpectrum(signal',time');

subplot(235);
plot(f,spec)
xlim([0 10])
xlabel('frequency [Hz]')
title('Spectrum of triggered and suspected AFib')


