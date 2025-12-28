function gui_lab5

clc;
clear;

addpath('Lab5');

img = [];
template = [];

% default values
c = 1;
gamma = 0.5;
option = 1;

f = figure('Name','Lab 5 - Image Processing',...
           'Position',[200 120 1100 520]);

% Axes
ax1 = axes('Position',[0.05 0.3 0.35 0.6]);
title('Original');

ax2 = axes('Position',[0.55 0.3 0.35 0.6]);
title('Result');

% Load Image
uicontrol('Style','pushbutton',...
    'String','Load Image',...
    'Position',[60 70 130 35],...
    'Callback',@loadImage);

% Load Template
uicontrol('Style','pushbutton',...
    'String','Load Template',...
    'Position',[60 20 130 35],...
    'Callback',@loadTemplate);

% Operation Menu
popupOp = uicontrol('Style','popupmenu',...
    'String',{'Log Transform','Power (Gamma)',...
              'Histogram Equalization','Template Matching'},...
    'Position',[240 70 230 30]);

% Option Menu
popupOption = uicontrol('Style','popupmenu',...
    'String',{'Gray','RGB'},...
    'Position',[240 20 230 30]);

% c value
uicontrol('Style','text','String','c:',...
    'Position',[520 70 30 20]);

editC = uicontrol('Style','edit',...
    'String','1',...
    'Position',[560 65 70 30]);

% gamma
uicontrol('Style','text','String','gamma:',...
    'Position',[650 70 50 20]);

editGamma = uicontrol('Style','edit',...
    'String','0.5',...
    'Position',[710 65 70 30]);

% Apply
uicontrol('Style','pushbutton',...
    'String','Apply',...
    'Position',[820 60 150 40],...
    'Callback',@applyOperation);

% ================= CALLBACKS =================

function loadImage(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    img = imread(fullfile(path,file));
    axes(ax1); imshow(img);
end

function loadTemplate(hObject, eventdata)
    [file,path] = uigetfile({'*.jpg;*.png;*.jpeg'});
    if isequal(file,0), return; end
    template = imread(fullfile(path,file));
end

function applyOperation(hObject, eventdata)

    if isempty(img)
        errordlg('Load image first!');
        return;
    end

    op = get(popupOp,'Value');
    option = get(popupOption,'Value');

    c = str2double(get(editC,'String'));
    gamma = str2double(get(editGamma,'String'));

    if isnan(c) || isnan(gamma)
        errordlg('Invalid parameters');
        return;
    end

    axes(ax2); cla;

    switch op

        % ================= Log Transformation =================
        case 1
            out = logTransformation(img, c, option);
            imshow(out);

        % ================= Power (Gamma) =================
        case 2
            out = powerTransformation(img, c, gamma, option);
            imshow(out);

        % ================= Histogram Equalization =================
        case 3
            out = myHistogramEqualization(img, option);
            imshow(out);

        % ================= Template Matching =================
        case 4
            if isempty(template)
                errordlg('Load template image first!');
                return;
            end
            myTemplateMatching(img, template, option);
    end
end

end
