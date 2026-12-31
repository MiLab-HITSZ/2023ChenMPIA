function [C,FL,F,indexlist] = Cloning(A,nC,FrontNo_low,FrontNo)
    q = chen_clone_counts(cat(1,A.obj),FrontNo,nC,'equation');
    C = [];
    FL = [];
    F = [];
    indexlist=[];
    
    for i = 1 : length(A)
        C = [C,repmat(A(i),1,q(i))];
        indexlist = [indexlist,repmat(i,1,q(i))];
        FL = [FL;repmat(FrontNo_low(i,:),q(i),1)];
        F = [F;repmat(FrontNo(i),q(i),1)];
    end
end