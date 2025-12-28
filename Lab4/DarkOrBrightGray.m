function [ newgray ] = DarkOrBrightGray( gray,offset,option );

[H,W]=size(gray);
newgray = zeros(H,W,'uint8');
for i=1:H
    for j=1:W
        if option==1
            newgray(i,j)=uint8(gray(i,j)*offset);
        end
        if option==2
            newgray(i,j)=uint8(gray(i,j)/offset);
        end
    end
end

end

