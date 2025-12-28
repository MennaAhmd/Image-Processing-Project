function gui_lab10

clc;
clear;

addpath('Lab10');

img = [];

f = figure('Name','Lab 10 - Adaptive & Morphology',...
           'Position',[250 140 1100 520]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original / Input');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[60 80 150 35],...
    'Callback',@loadImage);

% Operation Menu
popupOp = uicontrol('Style','popupmenu',...
    'String',{'Adaptive Gaussian Filter',...
              'Adaptive Mean Filter',...
              'Morphological Operation',...
              'Boundary Extraction'},...
    'Position',[260 85 260 30]);

% Option Menu (for morphology)
popupOption = uicontrol('Style','popupmenu',...
    'String',{'Dilation','Erosion'},...
    'Position',[260 40 260 30]);

% nh
uicontrol('Style','text','String','nh:',...
    'Position',[550 85 40 20]);
editH = uicontrol('Style','edit',...
    'String','3',...
    'Position',[600 80 70 30]);

% nw
uicontrol('Style','text','String','nw:',...
    'Position',[690 85 40 20]);
editW = uicontrol('Style','edit',...
    'String','3',...
    'Position',[740 80 70 30]);

% noise variance
uicontrol('Style','text','String','noise var:',...
    'Position',[840 85 80 20]);
editVar = uicontrol('Style','edit',...
    'String','10',...
    'Position',[930 80 70 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[450 25 200 45],...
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
    option = get(popupOption,'Value');

    nh = str2double(get(editH,'String'));
    nw = str2double(get(editW,'String'));
    noise_var = str2double(get(editVar,'String'));

    axes(ax2);
    cla;

    switch op

        % ========== Adaptive Gaussian ==========
        case 1
            if size(img,3) == 3
                gray = rgb2gray(img);
            else
                gray = img;
            end
            out = adaptive_gaussian_filter(gray, nh, nw);
            imshow(out);

        % ========== Adaptive Mean ==========
        case 2
            if size(img,3) == 3
                gray = rgb2gray(img);
            else
                gray = img;
            end
            out = adaptive_mean_filter(gray, nh, nw, noise_var);
            imshow(out);

        % ========== Morphological Ops ==========
        case 3
            out = morphological_ops(img, option);
            imshow(out);

        % ========== Boundary Extraction ==========
        case 4
            out = extract_boundary(img);
            imshow(out);
    end
end

end
