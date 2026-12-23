function [value,stop,direction] = crossing(x,xsStar)
% 只記錄地表蚯蚓數由下往上通過平衡值的時刻。
value = x(1)-xsStar;
stop = 0;
direction = 1;
end
