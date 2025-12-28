function [out] = nonlinearFilter(img, mh, mw, option)
    [h, w, c] = size(img);
    out = zeros(h, w, c);
    
    ph = floor(mh / 2);
    pw = floor(mw / 2);
    imgPadded = padarray(img, [ph, pw], 'replicate', 'both');
    
    imgPadded = double(imgPadded);
    out = double(out);
    
    for k = 1 : c
        for i = 1 : h
            for j = 1 : w
                subImg = zeros(mh, mw);
                for x = 1 : mh
                    for y = 1: mw
                        subImg(x, y) = imgPadded(i+x-1, j+y-1, k);
                    end
                end
                
                if option == 1
                    out(i, j, k) = median(subImg(:));
                elseif option == 2
                    out(i, j, k) = min(subImg(:));
                elseif option == 3
                    out(i, j, k) = max(subImg(:));
                elseif option == 4
                    out(i, j, k) = (min(subImg(:)) + max(subImg(:))) / 2;
                end
            end
        end
    end

    out = uint8(out);
    
    figure;
    subplot(1,2,1); imshow(img);
    titles = {'Median Filter', 'Min Filter', 'Max Filter', 'Midpoint Filter'};
    subplot(1,2,2); imshow(out); title(titles{option});
end