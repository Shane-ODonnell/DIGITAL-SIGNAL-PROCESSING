%Lab B 


%https://uk.mathworks.com/help/signal/ug/introduction-to-filter-designer.html.

%part 1 IIR filters

%task 1 design an IIR FILTER
%minimum order, stable low pass butterworth filter with 
%fpb 1.5kHzand fsb 2.5kHz
%fs = 8 khz
%attenuation 1 dB @ PB  & @ SB = 60 dB

%% Part 3 - Task 1
[clean, Fs] = audioread('SpeechClean.wav');
[corrupt, Fs] = audioread('SpeechCorrupted.wav');

% Calculate Mean Square Error
MSE = mean((clean-corrupt).^2)

% Listen to recordings (low volume)
%sound(clean, Fs); pause(11); clear sound;
%sound(corrupt, Fs);
%pause(11);
%clear sound;

Hd_IIR = SpeechIIR();
IIR_filtered = Hd_IIR(corrupt);

MSE_IIR = mean((clean-IIR_filtered).^2)

sound(IIR_filtered,Fs); % very barelt the corruption is still audible
pause(11);
clear sound;

% FIR filter
Hd_FIR = SpeechFIR();
FIR_filtered = Hd_FIR(corrupt);

% Remove the 200-sample FIR delay
FIR_aligned = FIR_filtered(201:end);

% Calculate MSE
MSE_FIR = mean((clean(1:end-200)-FIR_aligned).^2)

% Listen to FIR output
sound(FIR_aligned,Fs);

 % still very barelt the corruption is still audible. might be a lil worse
 %on second listen the second is likelz better