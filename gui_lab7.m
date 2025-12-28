function gui_lab7

clc;
clear;

addpath('Lab7');

img = [];
F_shift = [];

f = figure('Name','Lab 7 - Frequency Domain',...
           'Position',[250 140 1000 500]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[80 70 140 35],...
    'Callback',@loadImage);

% Operation Menu
popupOp = uicontrol('Style','popupmenu',...
    'String',{'Fourier Magnitude','Fourier Phase','Inverse Fourier'},...
    'Position',[260 75 220 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[540 65 180 45],...
    'Callback',@applyOperation);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    img = imread(fullfile(path,file));
    axes(ax1);
    imshow(img);
end

function applyOperation(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    op = get(popupOp,'Value');

    axes(ax2);
    cla;

    switch op

        % ============== Fourier Magnitude ==============
        case 1
            if size(img,3) == 3
                gray = rgb2gray(img);
            else
                gray = img;
            end

            gray = double(gray);
            F = fft2(gray);
            F_shift = fftshift(F);

            magnitude = log(1 + abs(F_shift));
            imshow(magnitude, []);

        % ============== Fourier Phase ==============
        case 2
            if size(img,3) == 3
                gray = rgb2gray(img);
            else
                gray = img;
            end

            gray = double(gray);
            F = fft2(gray);
            F_shift = fftshift(F);

            phase = angle(F_shift);
            imshow(phase, []);

        % ============== Inverse Fourier ==============
        case 3
            if isempty(F_shift)
                errordlg('Apply Fourier first!');
                return;
            end

            F_ishift = ifftshift(F_shift);
            rec = ifft2(F_ishift);
            rec = uint8(real(rec));
            imshow(rec);
    end
end

end
