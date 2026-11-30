%labCPart1.m

%%{
%}

clear;
clc;
close all;

%% Task 1 - Defining note parameters

fs = 8000;      % Hz
note = 69;      %midi note 69 (A4 440gz)
d = 3;          %duration 3 seconds
start = 0;      % start at t=0

%% Task 2 - Creating a note

%{

[x,t] = createNote(d,note,fs,start); %generate note and time vector

[X,f] = my_FFT(x,fs); %compute DFT and frequency vector

%plot magnitude of DFT against frequency
figure;
plot(f,abs(X));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('DFT of note 69 (A4)');
grid on;

%}

%% Task 4 - Creating a melody

fs = 8000;                 %Hz
note = [60 62 64 65 67 69]; %notes C4 D4 E4 F4 G4 A4
d = [1 1 1 1 1 1];        %duration of each note in seconds
start = [0 1 2 3 4 5];    %start time of each note

%create melody using the 6 successive notes
music = createMusic(d,note,fs,start);

sound(music,fs); %play melody

%% Task 5 - Observing a melody

[X,f] = my_FFT(music,fs); %compute DFT of melody

%plot frequency spectrum of the 6 notes
figure;
plot(f,abs(X));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('DFT of melody');
grid on;
xlim([-600 600]); %zoom in to distinguish individual notes

