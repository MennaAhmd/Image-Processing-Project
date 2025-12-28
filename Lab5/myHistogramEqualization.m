function [equalizedImg] = myHistogramEqualization(img, option)

img = uint8(img);
L = 256; 

if option == 1
    [H, W] = size(img);
    histoCount = zeros(L,1);

    for i = 1:H
        for j = 1:W
            histoCount(img(i,j)+1) = histoCount(img(i,j)+1) + 1;
        end
    end

    pdf = histoCount / (H * W);
    cdf = cumsum(pdf);
    s = round((L-1) * cdf);

    equalizedImg = zeros(H, W, 'uint8');
    for i = 1:H
        for j = 1:W
            equalizedImg(i,j) = s(img(i,j)+1);
        end
    end

    newHist = zeros(L,1);
    for i = 1:H
        for j = 1:W
            newHist(equalizedImg(i,j)+1) = newHist(equalizedImg(i,j)+1) + 1;
        end
    end

    figure;
    bar(0:L-1, histoCount, 'k');
    figure;
    bar(0:L-1, newHist, 'm');
end

if option == 2
    [H, W, C] = size(img);
    equalizedImg = zeros(H, W, C, 'uint8');

    for k = 1:C
        channel = img(:,:,k);
        histoCount = zeros(L,1);

        for i = 1:H
            for j = 1:W
                histoCount(channel(i,j)+1) = histoCount(channel(i,j)+1) + 1;
            end
        end

        pdf = histoCount / (H * W);
        cdf = cumsum(pdf);
        s = round((L-1) * cdf);

        for i = 1:H
            for j = 1:W
                equalizedImg(i,j,k) = s(channel(i,j)+1);
            end
        end

        newHist = zeros(L,1);
        for i = 1:H
            for j = 1:W
                newHist(equalizedImg(i,j,k)+1) = newHist(equalizedImg(i,j,k)+1) + 1;
            end
        end

        figure;
        bar(0:L-1, histoCount);
        figure;
        bar(0:L-1, newHist);
    end
end
end
