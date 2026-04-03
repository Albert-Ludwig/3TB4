[x, fs] = audioread('C:\Users\Hongliang Qi\Desktop\MECHTRON 3TB4\LAB3\tut3\L03_Group1.wav');
L = length(x);
NFFT = 2^nextpow2(L);
X = fft(x,NFFT)/fs;
f = fs/2*linspace(0,1,NFFT/2+1);

figure;   % ✅ 加这一行
plot(f, 2*abs(X(1:NFFT/2+1)));

fkill = 0.5;
coeff = firgr(100, [0, fkill-0.1, fkill, fkill+0.1, 1], [1,1,0,1,1], {'n','n','s','n','n'});

figure;   % ✅ 加这一行
freqz(coeff, 1);

fid = fopen('C:\Users\Hongliang Qi\Desktop\MECHTRON 3TB4\LAB3\tut3\L03_Group1_new.wav', 'w');
for i = 1:length(coeff)
    fprintf(fid, 'coeff[%3.0f]=%10.0f;\n', i-1, 32768*coeff(i));
end
fclose(fid);

y = filtfilt(coeff, 1, x);
Y = fft(y, NFFT)/L;
sound(3*y, fs);

figure;   % ✅ 再加这一行
subplot(2,1,1);
plot(f,2*abs(X(1:NFFT/2+1)));
xlabel('frequency (Hz)');
ylabel('|X(f)|');

subplot(2,1,2);
plot(f, 2*abs(Y(1:NFFT/2+1)));
xlabel('frequency (Hz)');

audiowrite('C:\Users\Hongliang Qi\Desktop\MECHTRON 3TB4\LAB3\tut3\L03_Group1_Filtered.wav', y, fs);
1