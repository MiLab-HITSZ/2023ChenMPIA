function [q,weight] = chen_clone_counts(obj,layer,nC,mode)
% Clone only after mapping each unique objective vector back to its own layer.
% 'equation' implements MPUAV (24)-(25) and MPIA (6)-(7).
% The latter paper's other methods keep their separate released rules.
    layer = reshape(layer,1,[]);
    assert(~isempty(obj) && size(obj,1)==numel(layer) && nC>=1 && nC==floor(nC));
    assert(all(isfinite(obj(:))) && all(isfinite(layer)) && all(layer>=1));
    [u,ia,ic] = unique(obj,'rows','first');
    if strcmp(mode,'comparator-aima')
        cd = CrowdingDistance(u);
    else
        cd = CrowdingDistance(u,layer(ia));
    end
    cd = reshape(cd(ic),1,[]);
    assert(~any(isnan(cd)) && all(cd>=0),'Invalid crowding distances');
    finite = isfinite(cd);
    if ~any(finite)
        cd(:) = 1;
    else
        cd(~finite) = 2*max(cd(finite));
    end
    weight = cd;
    if strcmp(mode,'equation')
        weight = weight + (max(layer) - layer);
    elseif ~any(strcmp(mode,{'comparator-aima','comparator-nnia'}))
        error('Unknown cloning rule');
    end
    if sum(weight)<=0
        weight = ones(size(layer));
    end
    if strcmp(mode,'comparator-aima')
        q = round(nC*weight/sum(weight));
    else
        q = ceil(nC*weight/sum(weight));
    end
    assert(sum(q)>0 && all(isfinite(q)) && all(q>=0),'Empty or invalid clone set');
end
