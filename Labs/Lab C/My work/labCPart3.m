%labCPart3.m

%
%{
%}



clear;
clc;
close all;

%% Part 3.1 Task 1 - Instrument spectrograms

files = {'piano-C5.wav','trumpet-C5.wav','violin-C5.wav','flute-C5.wav'};

for i = 1:4

    [y,fs] = audioread(files{i}); %load instrument audio

    desired_window_duration = 0.04; %40ms
    window_length = 2^nextpow2(round(desired_window_duration*fs));
    overlap = round(window_length/2); %50% overlap
    nfft = window_length; %no zero padding

    %compute spectrogram
    [S,F,T] = spectrogram(y,window_length,overlap,nfft,fs);

    %plot spectrogram
    figure;
    imagesc(T,F,10*log10(abs(S)));
    set(gca,'YDir','normal');
    set(gcf,'color','w');
    xlabel('Time (seconds)');
    ylabel('Frequency (Hz)');
    title(files{i});
    colorbar;

end

%% Part 3.1 Task 2 - Compare window lengths

[y,fs] = audioread('flute-C5.wav');

durations = [0.005 0.1]; %5ms and 100ms windows

for i = 1:2

    window_length = round(durations(i)*fs);
    overlap = round(window_length/2); %50% overlap
    nfft = window_length; %no zero padding

    [S,F,T] = spectrogram(y,window_length,overlap,nfft,fs);

    figure;
    imagesc(T,F,10*log10(abs(S)+eps));
    set(gca,'YDir','normal');
    xlabel('Time (seconds)');
    ylabel('Frequency (Hz)');
    title(['Flute - ',num2str(durations(i)*1000),'ms window']);
    colorbar;

end

%% Part 3.2 Task 1 - Music spectrogram

[y,fs] = audioread('QueenAnotherOneBitesTheDust.mp3');

y = mean(y,2); %convert stereo to mono
y = y(179*fs+1:189*fs); %extract required 10s segment

%sound(y,fs); %listen to segment

window_length = round(0.04*fs); %40ms window
overlap = round(window_length/2); %50% overlap
nfft = window_length; %no zero padding

[S,F,T] = spectrogram(y,window_length,overlap,nfft,fs);

%plot spectrogram with original song timestamps
figure;
imagesc(T+179,F,10*log10(abs(S)+eps));
set(gca,'YDir','normal');
xlabel('Time (seconds)');
ylabel('Frequency (Hz)');
title('Another One Bites the Dust');
ylim([0 5000]);
colorbar;

%% Part 3.3 Task 1 - Speech window lengths

[y,fs] = audioread('OSR_us_000_0010_8k.wav');
%sound(y,fs);
%pause(32);
durations = [0.005 0.03 0.2]; %5ms, 30ms and 200ms

for i = 1:3

    window_length = round(durations(i)*fs);
    overlap = round(window_length/2); %50% overlap
    nfft = window_length; %no zero padding

    [S,F,T] = spectrogram(y,window_length,overlap,nfft,fs);

    %plot speech spectrogram
    figure;
    imagesc(T,F,10*log10(abs(S)+eps));
    set(gca,'YDir','normal');
    xlabel('Time (seconds)');
    ylabel('Frequency (Hz)');
    title(['Speech - ',num2str(durations(i)*1000),'ms window']);
    colorbar;

end

%% Part 3.3 Task 2 - Corrupt speech signal

f0 = 2500; %noise frequency in Hz
t = (0:length(y)-1)'/fs; %time vector

noise = 0.1*sin(2*pi*f0*t); %generate noise tone
yNoise = y + noise; %add noise to speech

sound(yNoise,fs);

window_length = round(0.03*fs); %30ms window
overlap = round(window_length/2);
nfft = window_length;

[S,F,T] = spectrogram(yNoise,window_length,overlap,nfft,fs);

%plot spectrogram of corrupted speech
figure;
imagesc(T,F,10*log10(abs(S)+eps));
set(gca,'YDir','normal');
xlabel('Time (seconds)');
ylabel('Frequency (Hz)');
title('Speech with 2500Hz interference');
colorbar;

% clear sound
% to end pesky runaways

%%TASK 3.4 