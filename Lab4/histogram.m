function [ ] = histogram(img,option  )
%for gray image
if option ==1
    [H,W]=size(img);
    histoCountArray=zeros(256,1);%1 to be the array one demintion
    for i=1:H
        for j=1:W
           histoCountArray((img(i,j)+1))= histoCountArray((img(i,j)+1))+1;
        end
    end
    bar(histoCountArray);
end
%for RGB image
if option ==2
    [H,W,L]=size(img);
    histoCountArray1=zeros(256,1);%1 to be the array one demintion
    histoCountArray2=zeros(256,1);
    histoCountArray3=zeros(256,1);
    for i=1:H
        for j=1:W
           histoCountArray1((img(i,j,1)+1))= histoCountArray1((img(i,j,1)+1))+1;
           histoCountArray2((img(i,j,2)+1))= histoCountArray2((img(i,j,2)+1))+1;
           histoCountArray3((img(i,j,3)+1))= histoCountArray3((img(i,j,3)+1))+1;
        end
    end
    bar(histoCountArray1);
    bar(histoCountArray2);
    bar(histoCountArray3);
end

end

