function gui_lab8

clc;
clear;

addpath('Lab8');

img = [];

f = figure('Name','Lab 8 - Frequency Domain Filters',...
           'Position',[250 140 1050 520]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Filtered Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[70 75 140 35],...
    'Callback',@loadImage);

% Filter Type
popupFilter = uicontrol('Style','popupmenu',...
    'String',{'Ideal Filter','Butterworth Filter','Gaussian Filter'},...
    'Position',[250 80 220 30]);

% Pass Type
popupPass = uicontrol('Style','popupmenu',...
    'String',{'Low Pass','High Pass'},...
    'Position',[250 35 220 30]);

% D0
uicontrol('Style','text','String','D0:',...
    'Position',[520 80 40 20]);
editD0 = uicontrol('Style','edit',...
    'String','30',...
    'Position',[570 75 70 30]);

% n (Butterworth only)
uicontrol('Style','text','String','n:',...
    'Position',[660 80 30 20]);
editN = uicontrol('Style','edit',...
    'String','2',...
    'Position',[700 75 70 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[820 60 180 45],...
    'Callback',@applyFilter);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    img = imread(fullfile(path,file));
    if size(img,3) == 3
        imgGray = rgb2gray(img);
    else
        imgGray = img;
    end
    axes(ax1);
    imshow(imgGray);
    img = imgGray;
end

function applyFilter(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    filterType = get(popupFilter,'Value');
    passType   = get(popupPass,'Value') - 1; % 0 LP, 1 HP

    D0 = str2double(get(editD0,'String'));
    n  = str2double(get(editN,'String'));

    if isnan(D0) || D0 <= 0
        errordlg('Invalid D0 value');
        return;
    end

    axes(ax2);
    cla;

    switch filterType

        % ============== Ideal Filter ==============
        case 1
            out = idealFilter(img, D0, passType);
            imshow(out, []);

        % ============== Butterworth Filter ==============
        case 2
            if isnan(n) || n <= 0
                errordlg('Invalid n value');
                return;
            end
            out = butterworthFilter(img, D0, n, passType);
            imshow(out, []);

        % ============== Gaussian Filter ==============
        case 3
            out = gaussianFilter(img, D0, passType);
            imshow(out, []);
    end
end

end
