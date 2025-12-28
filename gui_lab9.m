function gui_lab9

clc;
clear;

addpath('Lab9');

img = [];

f = figure('Name','Lab 9 - Noise Models',...
           'Position',[250 140 1050 520]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Noisy Image');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[60 80 150 35],...
    'Callback',@loadImage);

% Noise Type
popupNoise = uicontrol('Style','popupmenu',...
    'String',{'Gaussian Noise','Rayleigh Noise',...
              'Salt & Pepper Noise','Uniform Noise'},...
    'Position',[250 85 240 30]);

% Param 1
uicontrol('Style','text','String','Param 1:',...
    'Position',[530 90 60 20]);
editP1 = uicontrol('Style','edit',...
    'String','10',...
    'Position',[600 85 70 30]);

% Param 2
uicontrol('Style','text','String','Param 2:',...
    'Position',[690 90 60 20]);
editP2 = uicontrol('Style','edit',...
    'String','5',...
    'Position',[760 85 70 30]);

% Param 3
uicontrol('Style','text','String','Param 3:',...
    'Position',[850 90 60 20]);
editP3 = uicontrol('Style','edit',...
    'String','0.5',...
    'Position',[920 85 70 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply Noise',...
    'Position',[420 30 200 40],...
    'Callback',@applyNoise);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    img = imread(fullfile(path,file));
    axes(ax1);
    imshow(img);
end

function applyNoise(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    noiseType = get(popupNoise,'Value');

    p1 = str2double(get(editP1,'String'));
    p2 = str2double(get(editP2,'String'));
    p3 = str2double(get(editP3,'String'));

    if isnan(p1) || isnan(p2) || isnan(p3)
        errordlg('Invalid parameters');
        return;
    end

    axes(ax2);
    cla;

    switch noiseType

        % ============== Gaussian Noise ==============
        case 1
            out = noise_gaussian(img, p1, p2);
            imshow(out);

        % ============== Rayleigh Noise ==============
        case 2
            out = rayleigh_noise(img, p1, p2);
            imshow(out);

        % ============== Salt & Pepper Noise ==============
        case 3
            out = salt_pepper_noise(img, p1, p2);
            imshow(out);

        % ============== Uniform Noise ==============
        case 4
            out = uniform_noise(img, p1, p2, p3);
            imshow(out);
    end
end

end
