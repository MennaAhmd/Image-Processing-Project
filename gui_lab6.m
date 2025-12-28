function gui_lab6

clc;
clear;

addpath('Lab6');

img = [];

% default values
edgeType = 1;     % 1 Sobel, 2 Roberts
edgeOption = 1;   % direction
filterOption = 1;

mh = 3;
mw = 3;

f = figure('Name','Lab 6 - Spatial Filtering',...
           'Position',[200 120 1100 520]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[50 70 140 35],...
    'Callback',@loadImage);

% Operation Menu
popupOp = uicontrol('Style','popupmenu',...
    'String',{'Edge Detection','Line Sharpening',...
              'Point Detection','Point Sharpening',...
              'Average Filter','Weighted Average Filter',...
              'Nonlinear Filter'},...
    'Position',[220 75 240 30]);

% Option Menu
popupOption = uicontrol('Style','popupmenu',...
    'String',{'Option 1','Option 2','Option 3','Option 4'},...
    'Position',[220 30 240 30]);

% Mask size
uicontrol('Style','text','String','Mask h:',...
    'Position',[500 75 60 20]);
editH = uicontrol('Style','edit','String','3',...
    'Position',[560 70 60 30]);

uicontrol('Style','text','String','Mask w:',...
    'Position',[640 75 60 20]);
editW = uicontrol('Style','edit','String','3',...
    'Position',[700 70 60 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[820 60 180 45],...
    'Callback',@applyOperation);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    img = imread(fullfile(path,file));
    axes(ax1); imshow(img);
end

function applyOperation(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    op = get(popupOp,'Value');
    option = get(popupOption,'Value');

    mh = str2double(get(editH,'String'));
    mw = str2double(get(editW,'String'));

    axes(ax2);
    cla;

    switch op

        % ================= Edge Detection =================
        case 1
            if option <= 2
                edgeType = 1; % Sobel
            else
                edgeType = 2; % Roberts
            end
            out = edgeDetectionAll(img, edgeType, option);
            imshow(out);

        % ================= Line Sharpening =================
        case 2
            out = lineSharpening(img, option);
            imshow(out);

        % ================= Point Detection =================
        case 3
            out = pointDetection(img);
            imshow(out);

        % ================= Point Sharpening =================
        case 4
            out = pointSharpening(img);
            imshow(out);

        % ================= Average Filter =================
        case 5
            out = myAverageFilter(img, mh, mw);
            imshow(out);

        % ================= Weighted Average =================
        case 6
            out = weightedAverageFilter(img);
            imshow(out);

        % ================= Nonlinear Filter =================
        case 7
            out = nonlinearFilter(img, mh, mw, option);
            imshow(out);
    end
end

end
