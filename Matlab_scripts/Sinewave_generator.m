% generate_sine_txt.m
% Create a sine wave and save as:
%   tscale 1e-6
%   Time Value
%   <time_in_units_of_1us> <value>
%
% Edit the "USER PARAMETERS" block and run this file.

%% USER PARAMETERS
outfile     = 'sine_temp_1MHz_-5_to_70.txt'; % output .txt
f_Hz        = 1e6;       % sine frequency (Hz)
v_min       = -5;        % minimum value (e.g., deg C)
v_max       = 70;        % maximum value
phase_deg   = 0;         % initial phase (degrees)
duration_s  = 10e-5;     % total duration (seconds)
dt_s        = 50e-10;     % time step (seconds)  -> 20 MSa/s (enough for 1 MHz)
tscale      = 1e-5;      % time scale for header (1e-6 = microseconds)

%% DERIVED SETTINGS
offset  = 0.5*(v_max + v_min);
ampl    = 0.5*(v_max - v_min);
phi_rad = deg2rad(phase_deg);

% Time vector (seconds)
t = 0:dt_s:duration_s;
% Sine wave
y = offset + ampl * sin(2*pi*f_Hz.*t + phi_rad);

% Convert time to units implied by tscale (e.g., microseconds if tscale=1e-6)
time_units = t / tscale;  % e.g., microseconds

%% WRITE TEXT FILE (Spectre/ADE dynamic parameter friendly)
fid = fopen(outfile, 'w');
assert(fid ~= -1, 'Failed to open output file.');

% Header lines (exact formatting expected by Spectre/ADE)
fprintf(fid, 'tscale %g\n', tscale);
fprintf(fid, 'Time Value\n');

% Data lines (whitespace-separated)
% Use %.6f for time to keep it compact but precise; adjust if you prefer integers
for i = 1:numel(time_units)
    fprintf(fid, '%.6f %.4f\n', time_units(i), y(i));
end
fclose(fid);

fprintf('Wrote %s with %d samples.\n', outfile, numel(time_units));

%% (Optional) Also write CSV for plotting elsewhere
%{
csvwrite = strrep(outfile, '.txt', '.csv');
fidc = fopen(csvwrite, 'w');
fprintf(fidc, 'Time,Value\n');
for i = 1:numel(time_units)
    fprintf(fidc, '%.6f,%.4f\n', time_units(i), y(i));
end
fclose(fidc);
fprintf('Wrote %s\n', csvwrite);
%}

%% VISUALIZATION — TIME DOMAIN
figure('Name','Sine Wave (Time Domain)','Color','w');
plot(time_units, y, 'LineWidth', 1.25);
grid on; box on;
xlabel(sprintf('Time (units of tscale = %.0g s)', tscale));
ylabel('Value (°C)');
title(sprintf('Sine: f = %.3g Hz, range = [%.1f, %.1f] °C', f_Hz, v_min, v_max));

% Optional zoomed-in window: show ~5 periods if available
period_s = 1./f_Hz;
win_s    = 5*period_s;
if duration_s >= win_s
    idx = t_s <= win_s;
    figure('Name','Zoom (first ~5 periods)','Color','w');
    plot(time_units(idx), y(idx), 'LineWidth', 1.25);
    grid on; box on;
    xlabel(sprintf('Time (units of tscale = %.0g s)', tscale));
    ylabel('Value (°C)');
    title('Zoomed View (~first 5 periods)');
end

%% VISUALIZATION — SPECTRUM (optional, simple magnitude spectrum)
% Basic single-sided amplitude spectrum (for sanity check)
N   = numel(y);
Fs  = 1/dt_s;                      % sample rate (Hz)
Y   = fft(y - mean(y));            % remove DC offset for clearer tone
P2  = abs(Y/N);
P1  = P2(1:floor(N/2)+1);
P1(2:end-1) = 2*P1(2:end-1);
f   = Fs*(0:floor(N/2))/N;

figure('Name','Magnitude Spectrum','Color','w');
plot(f/1e6, P1, 'LineWidth', 1.25);
grid on; box on;
xlim([0, min(10*f_Hz, Fs/2)/1e6]); % show up to 10x tone frequency or Nyquist
xlabel('Frequency (MHz)');
ylabel('Amplitude (arb.)');
title('Single-Sided Magnitude Spectrum');

%% (Optional) ALSO WRITE CSV FOR PLOTTING ELSEWHERE
%{
csvfile = strrep(outfile, '.txt', '.csv');
fidc = fopen(csvfile, 'w');
assert(fidc ~= -1, 'Failed to open CSV file.');
fprintf(fidc, 'Time,Value\n');
for i = 1:numel(t_units)
    fprintf(fidc, '%.6f,%.4f\n', t_units(i), y(i));
end
fclose(fidc);
fprintf('Wrote %s\n', csvfile);
%}
