board=imread('sim.jpeg');
board=imresize(board,[350,490]);
coin=imread('coin.png');
coin=imresize(coin,[40 40]);
coin_dat=imbinarize(rgb2gray(coin),0.5);
coin_dat=~coin_dat;
MainFigureInitPos = [500 100];
MainFigureSize = [350 490];
MainAxesInitPos = [0 0]; 
MainAxesSize = [350 490]; 
pos;

coininit = [10,60;435,475];

MainFigureHdl=figure('Name', 'Snake and Ladder GAME', ...
            'NumberTitle' ,'off', ...
            'Units', 'pixels', ...
            'Position', [MainFigureInitPos, MainFigureSize], ...
            'MenuBar', 'figure', ...
            'Renderer', 'OpenGL',...
            'Color',[1 1 1]);
        
MainAxesHdl = axes('Parent', MainFigureHdl, ...
            'Units', 'pixels',...
            'Position', [0 0 350 490], ...
            'color', [1 1 1], ...
            'XLim', [0 MainAxesSize(1)]-0.5, ...
            'YLim', [0 MainAxesSize(2)]-0.5, ...
            'YDir', 'reverse', ...
            'NextPlot', 'add', ...
            'Visible', 'on', ...
            'XTick',[], ...
            'YTick',[]);
        
MainCanvasHdl = image([0 MainAxesSize(1)-1], [0 MainAxesSize(2)-1], [],...
            'Parent', MainAxesHdl,...
            'Visible', 'on');
        
CoinCanvasHdl = image(coininit(1,:), coininit(2,:), [],...
            'Parent', MainAxesHdl,...
            'Visible', 'on');
        
set(MainCanvasHdl,'CData',board);
set(CoinCanvasHdl,'CData',coin,'AlphaData',coin_dat);


%% 
coin_init = [0,0;600 600];
num=randi(6,1)
pos = [mod(pos(1)+num,10) floor((pos(2)+(pos(1)+num)/10))]

xpos=[20 60;100 140; 180 220; 260 300; 340 380;420 460;500 540;580 620; 670 710;750 790];
ypos=[550 590;490 530;430 470;370 410;310 350; 250 290;190 230;130 170;70 110;10 50];
if mod(pos(2)*10+pos(1),10)==0
    y=pos(2)-1;
    if mod(pos(2),2)==1
        x=1;
    else
        x=10;
    end
elseif mod(pos(2),2)==1
    x=11-pos(1);
else
    x=pos(1);
    y=pos(2);
end
coin_init(1,:)=xpos(x,:);
coin_init(2,:)=ypos(y+1,:)


