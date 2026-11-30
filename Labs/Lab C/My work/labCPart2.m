%labCPart2.m
%{%}

%% Task 1 - Creating a signal with multiple notes

fs = 8000;       %Hz
note = [69 93];  %A4 (440Hz) and A6 (1760Hz)
d = [3 3];       %duration of both notes
start = [0 0];   %both notes start at t=0

%{ 
%listen to the 2 notes before proceeding 
sound(createNote(d(1),note(1),fs,0),fs); %play first note
pause(d(1)+1); %wait until note finishes + 1s
%sound(createNote(d(2),note(2),fs,0),fs); %play second note
%pause(d(2)+1); %wait before playing both notes
%}

music = createMusic(d,note,fs,start);
%sound(music,fs); %play both notes simultaneously

[X,f] = my_FFT(music,fs); %compute DFT

%plot frequency spectrum of both notes
figure;
plot(f,abs(X));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('DFT of simultaneous notes');
grid on;

%the frequencies are visably either side of the 1khz line so that will be
%mt thresh

%% Task 2 - Create lowpass and highpass vectors

fc = 1000; %cutoff frequency in Hz

HLP = zeros(size(f)); %initialise lowpass vector
HHP = zeros(size(f)); %initialise highpass vector

HLP(abs(f)<fc) = 1;  %allow low frequencies through
HHP(abs(f)>=fc) = 1; %allow high frequencies through

%{
%plot both ideal filter responses
figure;
plot(f,HLP,f,HHP);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Ideal LP and HP filters');
legend('Lowpass','Highpass');
grid on;
%}

%% Task 3 - Apply lowpass filter

XLP = X.*HLP; %remove high frequency components

%plot DFT of lowpass filtered signal
figure;
plot(f,abs(XLP));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('DFT of lowpass filtered signal');
grid on;

%convert filtered signal back to time domain
xLP = real(my_FFTinv(XLP));

sound(createNote(d(1),note(1),fs,0),fs);    %play the original snote
pause(d(1));                                % "gapless" plazback
sound(xLP,fs);                              %play lowpass filtered audio
pause(d(1) +1);

%% Task 4 - Apply highpass filter

XHP = X.*HHP; %remove low frequency components

%convert filtered signal back to time domain
xHP = real(my_FFTinv(XHP));

sound(createNote(d(2),note(2),fs,0),fs);    %play second note
pause(d(1));                                %gapless plazback
sound(xHP,fs); %play highpass filtered audio

%playback isnt actually gapless but truly they sound iodentical

%plot DFT of highpass filtered signal
figure;
plot(f,abs(XHP));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('DFT of highpass filtered signal');
grid on;