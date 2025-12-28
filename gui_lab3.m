function gui_lab3

clc;
clear;

addpath('Lab3');

img = [];
grayImg = [];

option = 2;      % for RGBTOGRAY
threshold = 128; % for Binary

f = figure('Name','Lab 3 - Image Processing',...
           'Position',[300 200 900 450]);

% Axes
ax1 = axes('Position',[0.05 0.25 0.25 0.6]);
title('Original');

ax2 = axes('Position',[0.375 0.25 0.25 0.6]);
title('Gray');

ax3 = axes('Position',[0.70 0.25 0.25 0.6]);
title('Binary');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[100 50 120 35],...
    'Callback',@loadImage);

% RGB to Gray
uicontrol('Style','pushbutton',...
    'String','RGB ? Gray',...
    'Position',[260 50 120 35],...
    'Callback',@rgb2gray_cb);

% RGB to Binary
uicontrol('Style','pushbutton',...
    'String','RGB ? Binary',...
    'Position',[420 50 120 35],...
    'Callback',@rgb2bin_cb);

% Gray to Binary
uicontrol('Style','pushbutton',...
    'String','Gray ? Binary',...
    'Position',[580 50 120 35],...
    'Callback',@gray2bin_cb);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0)
        return;
    end
    img = imread(fullfile(path,file));
    axes(ax1);
    imshow(img);
end

function rgb2gray_cb(hObject, eventdata)
    if isempty(img)
        errordlg('Load image first!');
        return;
    end
    grayImg = RGBTOGRAY(img, option);
    axes(ax2);
    imshow(grayImg);
end

function rgb2bin_cb(hObject, eventdata)
    if isempty(img)
        errordlg('Load image first!');
        return;
    end
    bin = RGBTOBINARY(img, threshold);
    axes(ax3);
    imshow(bin);
end

function gray2bin_cb(hObject, eventdata)
    if isempty(grayImg)
        errordlg('Convert to Gray first!');
        return;
    end
    bin = GrayToBinary(grayImg, threshold);
    axes(ax3);
    imshow(bin);
end

end
