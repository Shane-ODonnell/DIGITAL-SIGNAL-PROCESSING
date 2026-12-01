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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%calculate sampling frequency from timestamps
Dwelltime = mean(time(2:end)-time(1:end-1));
BW = 1/Dwelltime;
fs = BW;

window_length = round(5*fs); %5s window
overlap = round(window_length/2); %50% overlap
nfft = window_length; %no zero padding

%compute and plot baseline spectrogram
[S,F,Ts] = spectrogram(ECG-mean(ECG),window_length,overlap,nfft,fs);

subplot(233);                           % previous plots are at 231,232 234
imagesc(Ts,F,10*log10(abs(S)+eps));
set(gca,'YDir','normal');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
title('Baseline spectrogram');
ylim([0 10]);
colorbar;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%calculate sampling frequency for AF recording
Dwelltime = mean(time(2:end)-time(1:end-1));
BW = 1/Dwelltime;
fs = BW;

window_length = round(5*fs); %5s window
overlap = round(window_length/2);
nfft = window_length;

%compute and plot AF spectrogram
[S,F,Ts] = spectrogram(ECG-mean(ECG),window_length,overlap,nfft,fs);

subplot(236);
imagesc(Ts,F,10*log10(abs(S)+eps));
set(gca,'YDir','normal');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
title('AFib spectrogram');
ylim([0 10]);
colorbar;