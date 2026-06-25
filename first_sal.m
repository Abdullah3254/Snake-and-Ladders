function varargout = first_sal(varargin)

% Last Modified by GUIDE v2.5 16-Sep-2020 14:28:34

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @first_sal_OpeningFcn, ...
                   'gui_OutputFcn',  @first_sal_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before first_sal is made visible.
function first_sal_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to first_sal (see VARARGIN)

% Choose default command line output for first_sal
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
global pos pos2;
pos=[0,0];
pos2=[0,0];

board=imread('com.jpeg');
coin=imread('coin.png');
coin=imresize(coin,[40 40]);
coin2=coin;
coin2(:,:,1)=0;
coin2(:,:,3)=255;
coin_dat=imbinarize(rgb2gray(coin),0.5);
coin_dat=~coin_dat;

MainAxesSize = [800 600]; 
global coin_init MainCanvasHdl CoinCanvasHdl GameOverHdl coin_init2
global CoinCanvasHdl2
coin_init = [20,60;550,590];
coin_init2 = [10,50;550,590];

set(handles.board_axes, ...
            'Units', 'pixels',...
            'Position', [30 30 830 630], ...
            'color', [1 1 1], ...
            'XLim', [0 MainAxesSize(1)]-0.5, ...
            'YLim', [0 MainAxesSize(2)]-0.5, ...
            'YDir', 'reverse', ...
            'NextPlot', 'add', ...
            'Visible', 'on', ...
            'XTick',[], ...
            'YTick',[]);
MainCanvasHdl = image([0 MainAxesSize(1)-1], [0 MainAxesSize(2)-1], [],...
            'Parent', handles.board_axes,...
            'Visible', 'on');
        
CoinCanvasHdl = image(coin_init(1,:), coin_init(2,:), [],...
            'Parent', handles.board_axes,...
            'Visible', 'on');
CoinCanvasHdl2 = image(coin_init2(1,:), coin_init2(2,:), [],...
            'Parent', handles.board_axes,...
            'Visible', 'on');
GameOverHdl = text(400, 200, '*YOU WON*', ...
            'FontName', 'Arial', 'FontSize', 100,...
            'HorizontalAlignment', 'center',...
            'Color',[1 0 0], 'Visible','off',...
            'Parent',handles.board_axes);
F=[10,0,0;10,0,10;10,10,10;10,10,0];

B=[0,0,0;0,0,10;0,10,10;0,10,0];

R = [10,10,0;10,10,10;0,10,10;0,10,0];

L=[0,0,0;0,0,10;10,0,10;10,0,0];

U=[10,0,10;0,0,10;0,10,10;10,10,10];

D=[0,0,0;10,0,0;10,10,0;0,10,0];



fill3(F(:,1),F(:,2),F(:,3),'w','Parent',handles.dice_axes);
hold on
fill3(B(:,1),B(:,2),B(:,3),'w','Parent',handles.dice_axes);
fill3(R(:,1),R(:,2),R(:,3),'w','Parent',handles.dice_axes);
fill3(L(:,1),L(:,2),L(:,3),'w','Parent',handles.dice_axes);
fill3(U(:,1),U(:,2),U(:,3),'w','Parent',handles.dice_axes);
fill3(D(:,1),D(:,2),D(:,3),'w','Parent',handles.dice_axes);

axis off
axis square

plot3(10,5,5,'.','Markersize',50,...
    'Color','k','Parent',handles.dice_axes);  %one
plot3([8,2],[10,10],[8,2],'.','Markersize',50,...
    'Color','k','Parent',handles.dice_axes);  %two
plot3([0,0,0],[8,5,2],[8,5,2],'.','Markersize',50,...
    'Color','k','Parent',handles.dice_axes);  %three
plot3([8,2,8,2],[0,0,0,0],[8,8,2,2],'.',...
    'Markersize',50,'Color','k','Parent',handles.dice_axes);  %four
plot3([2,2,5,8,8],[2,8,5,2,8],[10,10,10,10,10],...
    '.','Markersize',50,'Color','k','Parent',handles.dice_axes);  %five
plot3([2,2,5,5,8,8],[2,8,2,8,2,8],[0,0,0,0,0,0],...
    '.','Markersize',50,'Color','k','Parent',handles.dice_axes);  %six        

        
set(MainCanvasHdl,'CData',board);
set(CoinCanvasHdl,'CData',coin,'AlphaData',coin_dat);
set(CoinCanvasHdl2,'CData',coin2,'AlphaData',coin_dat);

set(handles.roll2,'enable','off');

% UIWAIT makes first_sal wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = first_sal_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in roll.
function roll_Callback(hObject, eventdata, handles)
% hObject    handle to roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global coin_init CoinCanvasHdl pos GameOverHdl;
for i=0:5:360
    DefaultView = [i,i];
    set(gca,'View',DefaultView);
    pause(0.01);
end

view_angle=[90,0;180,0;270,0;0,0;0,90;0,270];
num=randi(6,1);


DefaultView = view_angle(num,:);
set(gca,'View',DefaultView);
if (pos(2)*10+pos(1)+num)>100
    num=0;
elseif (pos(2)*10+pos(1)+num)==100
    set(GameOverHdl,'visible','on');
end
pos = [mod(pos(1)+num,10) floor((pos(2)+(pos(1)+num)/10))];

xpos=[20 60;100 140; 180 220; 260 300; 340 380;420 460;500 540;580 620; 670 710;750 790];
ypos=[550 590;490 530;430 470;370 410;310 350; 250 290;190 230;130 170;70 110;10 50];

if mod(pos(2)*10+pos(1),10)==0
    y=pos(2)-1;
    if mod(y,2)==1
        x=1;
    else
        x=10;
    end
elseif mod(pos(2),2)==1
    x=11-pos(1);
    y=pos(2);
else
    x=pos(1);
    y=pos(2);
end
coin_init(1,:)=xpos(x,:);
coin_init(2,:)=ypos(y+1,:);

set(CoinCanvasHdl,'YData',coin_init(2,:),'XData',coin_init(1,:));

sl_init=[4 0;2 1;4 1;2 2;8 2;7 3;7 4;1 4; 4 5;5 7;4 9;6 9];

sl_fin=[6 5;0 5;5 5;8 5;0 1;3 0;6 1;9 7;8 8;2 3;1 7;2 4];
pause(0.5);
for i=1:length(sl_init)
    if sum(pos==sl_init(i,:))==2
        pos=[sl_fin(i,1),sl_fin(i,2)];
        
        break
    end
end

if mod(pos(2)*10+pos(1),10)==0
    y=pos(2)-1;
    if mod(y,2)==1
        x=1;
    else
        x=10;
    end
elseif mod(pos(2),2)==1
    x=11-pos(1);
    y=pos(2);
else
    x=pos(1);
    y=pos(2);
end
coin_init(1,:)=xpos(x,:);
coin_init(2,:)=ypos(y+1,:);

set(CoinCanvasHdl,'YData',coin_init(2,:),'XData',coin_init(1,:));
if ~(num==6)
    set(handles.roll2,'enable','on');
    set(handles.roll,'enable','off');
end
    
    


% --- Executes on button press in roll2.
function roll2_Callback(hObject, eventdata, handles)
% hObject    handle to roll2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global coin_init2 CoinCanvasHdl2 pos2 GameOverHdl;
for i=0:5:360
    DefaultView = [i,i];
    set(gca,'View',DefaultView);
    pause(0.01);
end

view_angle=[90,0;180,0;270,0;0,0;0,90;0,270];
num=randi(6,1);


DefaultView = view_angle(num,:);
set(gca,'View',DefaultView);
if (pos2(2)*10+pos2(1)+num)>100
    num=0;
elseif (pos2(2)*10+pos2(1)+num)==100
    set(GameOverHdl,'visible','on','Color',[0 0 1]);
end
pos2 = [mod(pos2(1)+num,10) floor((pos2(2)+(pos2(1)+num)/10))];

xpos2=[20 60;100 140; 180 220; 260 300; 340 380;420 460;500 540;580 620; 670 710;750 790];
ypos2=[550 590;490 530;430 470;370 410;310 350; 250 290;190 230;130 170;70 110;10 50];

if mod(pos2(2)*10+pos2(1),10)==0
    y=pos2(2)-1;
    if mod(y,2)==1
        x=1;
    else
        x=10;
    end
elseif mod(pos2(2),2)==1
    x=11-pos2(1);
    y=pos2(2);
else
    x=pos2(1);
    y=pos2(2);
end
coin_init2(1,:)=xpos2(x,:)-10;
coin_init2(2,:)=ypos2(y+1,:);

set(CoinCanvasHdl2,'YData',coin_init2(2,:),'XData',coin_init2(1,:));

sl_init=[4 0;2 1;4 1;2 2;8 2;7 3;7 4;1 4; 4 5;5 7;4 9;6 9];

sl_fin=[6 5;0 5;5 5;8 5;0 1;3 0;6 1;9 7;8 8;2 3;1 7;2 4];
pause(0.5);
for i=1:length(sl_init)
    if sum(pos2==sl_init(i,:))==2
        pos2=[sl_fin(i,1),sl_fin(i,2)];
        
        break
    end
end

if mod(pos2(2)*10+pos2(1),10)==0
    y=pos2(2)-1;
    if mod(y,2)==1
        x=1;
    else
        x=10;
    end
% elseif mod(pos2(2),2)==1
    x=11-pos2(1);
    y=pos2(2);
else
    x=pos2(1);
    y=pos2(2);
end
coin_init2(1,:)=xpos2(x,:)-10;
coin_init2(2,:)=ypos2(y+1,:);

set(CoinCanvasHdl2,'YData',coin_init2(2,:),'XData',coin_init2(1,:));
if ~(num==6)
    set(handles.roll,'enable','on');
    set(handles.roll2,'enable','off');
end
