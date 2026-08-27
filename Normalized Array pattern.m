% Array Factor Simulation
clear; clc;

% User inputs
Nx = input('Enter Nx (number of sub-arrays along x-axis): ');
Ny = input('Enter Ny (number of elements along y-axis): ');
theta_deg = input('Enter fixed elevation angle (deg): ');
phi_deg   = input('Enter end azimuth sweep angle (deg): ');

% Constants
f = 53e6;                     % Frequency (Hz)
c = 3e8;                      % Speed of light (m/s)
lambda = c / f;               % Wavelength (m)
dx = 0.7 * lambda;            % Spacing along x
dy = 0.7 * lambda;            % Spacing along y
k = 2 * pi / lambda;          % Wavenumber
Imn = 1;                      % Excitation coefficient (uniform)

% Convert elevation angle to radians
theta = deg2rad(theta_deg);

% Sweep azimuth from 0° to user-input φ
phi_range = linspace(0, phi_deg, phi_deg + 1);   % one value per degree
AF = zeros(size(phi_range));

% Double summation formula
for idx = 1:length(phi_range)
    phi_r = deg2rad(phi_range(idx));   % current azimuth in radians
    AF_temp = 0;
    for m = 1:(2*Nx)
        for n = 1:(2*Ny)
            AF_temp = AF_temp + Imn * exp(-1j * k * sin(theta) * ...
                (m * dx * cos(phi_r) + n * dy * sin(phi_r)));
        end
    end
    AF(idx) = abs(AF_temp);   % store magnitude
end

% Normalize
AF = AF / max(AF);

% Plot
figure;
plot(phi_range, AF, 'LineWidth', 2);
grid on;
xlabel('Azimuth Angle \phi (degrees)');
ylabel('Normalized Array Factor');
title(sprintf('Array Factor Pattern (\\theta = %g°)', theta_deg));
