function [spec f]=ComputeSpectrum(signal,time)
% given a signal with actual timestamps, return spectrum and vector of
% frequencies

Samples=size(signal,2); % check number of samples
% samples have corresponding timestamps, which may not be constant
Dwelltime=mean(time(2:end)-time(1:end-1)); % take diff between times and get average
BW=1/Dwelltime; % get a frequency value fs
clear f;
f=-BW/2:BW/Samples:BW/2-BW/Samples; % space frequencies -fs/2 to fs/2
d=signal;
spec=abs(fftshift(fft(d-mean(d)))); % subtract mean from signal and get fft
