%% FILTERED VS ORIGINAL SIGNAL

% definition of sampling frequency and time
fs = 1000;
t = 0 : 1/fs : 1 - 1/fs;

% definition of frequencies of original signals
f1 = 50; % let f1 be an low vibration or power line noise(interference)
f2 = 120; 
clean_signal = sin(2*pi*f1*t) + 0.6*sin(2*pi*f2*t);

% adding white Gauss noise for mocking real life noise
rng(0); % fixed seed for reproducibility
noise = 1.2*randn(size(t));
noisy_signal = clean_signal + noise;

plot(t(1:1000) , noisy_signal(1:1000));

% creation of filter
fc = 150; % cutoff frequency 
% cutoff frequency must be greater than frequencies of original signals -
% approximately greater than 30 percent of it. digital filters cannot perform an ideal
% sharp cutoff at exactly 120 Hz, they have a gradual transition band (roll-off).
order = 4; % filter order (making order 4 gives us a balanced cut.

[b, a] = butter(order, fc / (fs/2), 'low');
filtered_signal= filtfilt(b, a, noisy_signal);

N = length(t);
f_axis =(0:N/2-1)*(fs/N); % Nyquist border is 500 so we take the half of our sample. (0-500)

Y_noisy = abs(fft(noisy_signal)/N);
P_noisy = 2*Y_noisy(1:N/2);

Y_filtered = abs(fft(filtered_signal)/N);
P_filtered = 2*Y_filtered(1:N/2);


figure; 
plot(f_axis, P_filtered);
%%
figure;
subplot(2,2,1);
plot(t(1:1000), noisy_signal(1:1000), 'b', 'LineWidth', 1);
hold on;
plot(t(1:1000), clean_signal(1:1000), 'r', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title("Time Domain: Clean Signal vs. Noisy Signal");
legend('Noisy Signal', 'Clean Signal');
grid on;
xlim([0 0.1]);

subplot(2,2,2);
plot(t(1:1000), filtered_signal(1:1000), 'b', 'LineWidth', 1);
hold on;
plot(t(1:1000), clean_signal(1:1000), 'r', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title("Time Domain: Clean Signal vs. Filtered Signal");
legend('Filtered Signal', 'Clean Signal');
grid on;

xlim([0 0.1]);

subplot(2,2,3);
plot(f_axis, P_noisy, 'Color', [0.4 0.4 0.4]);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title("Frequency Domain: Noisy Signal(FFT)");
grid on;

subplot(2,2,4);
plot(f_axis, P_filtered, 'b');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title("Frequency Domain: Filtered Signal(FFT)");
grid on;

saveas(gcf, 'signal_filtering_results.png');