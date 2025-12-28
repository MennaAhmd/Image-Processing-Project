function [stretchedImg] = myContrastStretching(img, option)

img = uint8(img);
L = 256;

if option == 1
    [H, W] = size(img);
    rmin = double(min(img(:)));
    rmax = double(max(img(:)));
    stretchedImg = zeros(H, W, 'uint8');

    for i = 1:H
        for j = 1:W
            stretchedImg(i,j) = uint8(((double(img(i,j)) - rmin) / (rmax - rmin)) * (L - 1));
        end
    end

    oldHist = zeros(L,1);
    newHist = zeros(L,1);
    for i = 1:H
        for j = 1:W
            oldHist(img(i,j)+1) = oldHist(img(i,j)+1) + 1;
            newHist(stretchedImg(i,j)+1) = newHist(stretchedImg(i,j)+1) + 1;
        end
    end

    figure;
    bar(0:L-1, oldHist, 'k');
    figure;
    bar(0:L-1, newHist, 'm');
end

if option == 2
    [H, W, C] = size(img);
    stretchedImg = zeros(H, W, C, 'uint8');

    for k = 1:C
        channel = img(:,:,k);
        rmin = double(min(channel(:)));
        rmax = double(max(channel(:)));

        for i = 1:H
            for j = 1:W
                stretchedImg(i,j,k) = uint8(((double(channel(i,j)) - rmin) / (rmax - rmin)) * (L - 1));
            end
        end

        oldHist = zeros(L,1);
        newHist = zeros(L,1);
        for i = 1:H
            for j = 1:W
                oldHist(channel(i,j)+1) = oldHist(channel(i,j)+1) + 1;
                newHist(stretchedImg(i,j,k)+1) = newHist(stretchedImg(i,j,k)+1) + 1;
            end
        end

        figure;
        bar(0:L-1, newHist);
    end
end
end
