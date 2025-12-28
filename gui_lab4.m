function gui_lab4

clc;
clear;

addpath('Lab4');

img = [];
grayImg = [];

% default values
offset = 1.5;
grayOption = 2;    % RGBTOGRAY option
dbOption = 1;      % Dark/Bright: 1=Multiply, 2=Divide

f = figure('Name','Lab 4 - Image Processing',...
           'Position',[250 150 1000 500]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[80 60 120 35],...
    'Callback',@loadImage);

% Operation Menu
popupOp = uicontrol('Style','popupmenu',...
    'String',{'Dark/Bright Gray','Dark/Bright RGB',...
              'Histogram','Negative','Contrast Stretching'},...
    'Position',[240 65 200 30]);

% Offset
uicontrol('Style','text',...
    'String','Offset:',...
    'Position',[470 65 50 20]);

editOffset = uicontrol('Style','edit',...
    'String','1.5',...
    'Position',[530 65 80 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[650 60 120 35],...
    'Callback',@applyOperation);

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

function applyOperation(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    offset = str2double(get(editOffset,'String'));
    if isnan(offset) || offset <= 0
        errordlg('Invalid offset value');
        return;
    end

    op = get(popupOp,'Value');

    axes(ax2);
    cla;

    switch op

        % ================= Dark / Bright Gray =================
        case 1
            if ndims(img) == 3
                grayImg = RGBTOGRAY(img, grayOption);
            else
                grayImg = img;
            end
            out = DarkOrBrightGray(grayImg, offset, dbOption);
            imshow(out);

        % ================= Dark / Bright RGB =================
        case 2
            out = DarkOrBrightRGB(img, offset, dbOption);
            imshow(out);

        % ================= Histogram =================
        case 3
            if ndims(img) == 3
                histogram(img, 2);
            else
                histogram(img, 1);
            end

        % ================= Negative =================
        case 4
            if ndims(img) == 3
                imageNegative(img, 2);
            else
                imageNegative(img, 1);
            end

        % ================= Contrast Stretching =================
        case 5
            if ndims(img) == 3
                out = myContrastStretching(img, 2);
            else
                out = myContrastStretching(img, 1);
            end
            imshow(out);
    end
end

end
