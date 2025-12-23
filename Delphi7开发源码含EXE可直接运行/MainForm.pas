unit MainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, GIFImage, ExtCtrls, StdCtrls, ComCtrls, ShellAPI, ProjectDAO, ClassDAO,
  DB, ADODB,FormUpdateMember,FormAddMember,MemberDAO, AutoCode,FormAddClass,FormUpdateClass,Member;


const
    WM_PRIMARY_ERROR = WM_USER + 100;    //自定义主键设置错误消息
    WM_TASK_FINISH = WM_USER + 101;      //自定义消息提示任务完成
    WM_DISPLAY_MEMBER_SET_ERROR = WM_USER + 102; //自定义显示成员设置错误
type
  TFormMain = class(TForm)
    MainMenu1: TMainMenu;
    F1: TMenuItem;
    F2: TMenuItem;
    Image1: TImage;
    GroupBox1: TGroupBox;
    LB_Object: TListBox;
    CB_Project: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    LV_Member: TListView;
    P1: TMenuItem;
    A1: TMenuItem;
    D1: TMenuItem;
    A2: TMenuItem;
    S1: TMenuItem;
    M1: TMenuItem;
    C1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ADOConnection1: TADOConnection;
    GroupBox2: TGroupBox;
    Memo_State: TMemo;
    Timer1: TTimer;
    sql1: TMenuItem;
    N4: TMenuItem;
    procedure F2Click(Sender: TObject);
    procedure Image1Click(Sender: TObject);


    procedure FormCreate(Sender: TObject);
    procedure CB_ProjectKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure D1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure A2Click(Sender: TObject);
    procedure CB_ProjectChange(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure S1Click(Sender: TObject);
    procedure M1Click(Sender: TObject);
    procedure LB_ObjectClick(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure LV_MemberDblClick(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure A1Click(Sender: TObject);
    procedure S2Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure LB_ObjectDblClick(Sender: TObject);
    procedure sql1Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
 

  private
    { Private declarations }
    currentProjectIndex: integer; //记录当前选中的项目的索引
    packageName:string;  //包名

    procedure ShowPrimaryError(var msg:TMSG);message WM_PRIMARY_ERROR;

    procedure ShowTaskFinishMessage(var msg:TMSG);message WM_TASK_FINISH;

    procedure ShowDispalyMemberSetError(var msg:TMSG);message WM_DISPLAY_MEMBER_SET_ERROR;


  public
    {当检查到某个项目的类主键设置错误的时候会向本窗体发送WM_PRIMARY_ERROR消息，这个errorClassId保存的是错误的classid}
    errorClassId: integer;
    { Public declarations }
    procedure LoadProject();     //加载所有项目
    //加载当前项目的所有类
    procedure LoadClassOfCurrentProject(projectId:integer);
    //加载某个类下面所有的成员属性
    procedure LoadMemberByClassId(classId:integer);
  end;

var
  FormMain: TFormMain;

implementation

uses DataBaseSql;

{$R *.dfm}

//主键设置错误消息
procedure TFormMain.ShowPrimaryError(var msg:TMSG);
var classId: integer;
var classDAO: TClassDAO;
var className: string;
begin
  classId := errorClassId;
  classDAO := TClassDAO.Create;
  className := classDAO.GetClassNameById(classId);
  showMessage(className + '表主键设置错误，每个类只能设置一个主键!');
end;

//显示成员设置错误
procedure TFormMain.ShowDispalyMemberSetError(var msg:TMSG);
var classId: integer;
var classDAO: TClassDAO;
var className: string;
begin
  classId := errorClassId;
  classDAO := TClassDAO.Create;
  className := classDAO.GetClassNameById(classId);
  showMessage(className + '表显示成员设置错误，每个类有且只能设置一个显示成员!');
end;

procedure TFormMain.ShowTaskFinishMessage(var msg:TMSG);
begin
   Application.MessageBox('所有代码生成完毕!','任务提示',mb_Iconinformation+MB_OK);
   ShellExecute(Handle, 'open', 'Explorer.exe', pchar(ExtractFileDir(ParamStr(0)) + '\projects\' + self.CB_Project.Text), nil, SW_SHOWNORMAL);
end;



procedure TFormMain.F2Click(Sender: TObject);
var projectName:string;
var projectDAO: TProjectDAO;
var recordSize: integer;
begin
  projectName:= InputBox('请输入工程名称','','');//参数分别为标题，提示，默认值
  if projectName='' then
  begin
    showmessage('工程名称不能为空!');
    exit;
  end;

  projectDAO := TProjectDAO.Create;
  recordSize := projectDAO.GetRecordCountByProjectName(projectname);
  if(recordSize > 0) then
  begin
    showmessage('该工程名称已经存在!');
    exit;
  end;

  projectDAO.AddProjectName(projectName);

  //重新加载项目
  self.LoadProject;

  
  showMessage('工程名称添加成功！');






end;


//删除项目
procedure TFormMain.D1Click(Sender: TObject);
var projectId: integer;
var projectDAO: TprojectDAO;
begin
  if (self.CB_Project.ItemIndex < 0) then
  begin
    showMessage('未有任何项目被选中!');
    exit;
  end;

  if Application.MessageBox('确认删除当前项目吗?','删除提示',mb_Iconinformation+MB_OKCANCEL) = mrCancel then
    exit;

  projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);
  projectDAO := TProjectDAO.create;
  projectDAO.DeleteProject(projectId);

  self.currentProjectIndex := -1;
  
  showmessage('删除成功!');

  loadProject();

  
end;

procedure TFormMain.Image1Click(Sender: TObject);
begin
  ShellExecute(self.Handle,'open','Explorer.exe','http://www.shuangyulin.com',nil,SW_SHOWNORMAL);
end;


procedure TFormMain.FormCreate(Sender: TObject);
begin
  self.currentProjectIndex := -1;
  self.packageName := 'php_'; //默认表名前缀
  self.LoadProject;


end;

procedure TFormMain.CB_ProjectKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  exit;
end;



//修改项目名称
procedure TFormMain.N1Click(Sender: TObject);
var projectName:string;
var projectDAO: TProjectDAO;
var projectId:integer;
begin
  if(self.CB_Project.ItemIndex < 0) then
  begin
    showmessage('当前未有任何项目被选中!');
    exit;
  end;

  projectName:= InputBox('请输入项目名称','','');//参数分别为标题，提示，默认值
  if projectName='' then
  begin
    showmessage('工程项目名称不能为空!');
    exit;
  end;

  projectDAO := TProjectDAO.Create;

  projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);
  projectDAO.UpdateProjectName(projectId,projectName);

  self.currentProjectIndex :=  CB_Project.ItemIndex;

  //sleep(2000);
  showMessage('工程名称修改成功！');

  self.currentProjectIndex := CB_Project.ItemIndex;

  //重新加载项目
  self.LoadProject;




end;


//添加类
procedure TFormMain.A2Click(Sender: TObject);
var className:string;
var classDAO: TClassDAO;
var recordSize: integer;
var projectId: integer;
begin

  if(self.CB_Project.ItemIndex < 0) then
  begin
    showmessage('当前未有任何项目被选中!');
    exit;
  end;

  AddClassForm := TAddClassForm.Create(self);
  AddClassForm.ShowModal; 

end;


//加载当前项目的所有类
procedure TFormMain.LoadClassOfCurrentProject(projectId:integer);
var classDAO:TClassDAO;
var classNameList: TStringList;
var index:integer;
begin

  self.LB_Object.Items.Clear;


  classDAO := TClassDAO.Create;
  classNameList := classDAO.GetAllClass(projectId);


  for index:=0 to classNameList.Count-1  do
  begin
    self.LB_Object.Items.AddObject(classNameList.Strings[index],classNameList.Objects[index]);
  end;

  //如果存在类，就显示第一个类下面所有的成员
  if(classNameList.Count > 0) then
  begin
     LB_Object.ItemIndex := 0;
     LoadMemberByClassId(integer(classNameList.Objects[0]));
  end;


end;

procedure TFormMain.LoadMemberByClassId(classId:integer);
var memberDAO: TMemberDAO;
var memberDataSet: TDataSet;
var listItem: TListItem; 
begin
  self.LV_Member.Items.Clear;
  memberDAO := TMemberDAO.Create;
  memberDataSet := memberDAO.QueryMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    listItem := LV_Member.Items.Add;
    listItem.Caption := memberDataSet.FieldByName('memberId').Value;
    listItem.SubItems.Add(memberDataSet.FieldByName('memberName').Value) ;
    listItem.SubItems.Add(memberDataSet.FieldByName('memberType').Value) ;
    listItem.SubItems.Add(memberDataSet.FieldByName('memberLength').Value) ;
    if(integer(memberDataSet.FieldByName('memberIsPri').Value)=1) then
      listItem.SubItems.Add('是')
    else
       listItem.SubItems.Add('否');

    if(integer(memberDataSet.FieldByName('memberIsMust').Value)=1) then
      listItem.SubItems.Add('是')
    else
      listItem.SubItems.Add('否');

    
    if(integer(memberDataSet.FieldByName('queryFlag').Value)=1) then
      listItem.SubItems.Add('是')
    else
      listItem.SubItems.Add('否');

    if(integer(memberDataSet.FieldByName('memberIsDisplay').Value)=1) then
      listItem.SubItems.Add('是')
    else
       listItem.SubItems.Add('否');

    
    if(integer(memberDataSet.FieldByName('memberQueryDisplay').Value)=1) then
      listItem.SubItems.Add('是')
    else
      listItem.SubItems.Add('否');

    listItem.SubItems.Add(memberDataSet.FieldByName('memberComment').Value);

    memberDataSet.Next;
  end;
  memberDataSet.Free;


end;

procedure TFormMain.LoadProject();
var projectDAO:TProjectDAO;
var projectNameList: TStringList;
var index:integer;
var projectId: integer;
var projectName: string;
begin

  self.CB_Project.Items.Clear;

  projectDAO := TProjectDAO.Create;
  projectNameList := projectDAO.GetAllProjectName;
  for index:=0 to projectNameList.Count-1  do
  begin
    //   self.CB_Project.Items.Add(projectNameList.Strings[index]);
    projectName :=  projectNameList.Strings[index];
    self.CB_Project.Items.AddObject(projectName,projectNameList.Objects[index]);

  end;

  self.LB_Object.Items.Clear;
  if(projectNameList.Count > 0) then
  begin
    self.CB_Project.ItemIndex := 0;
    if(self.currentProjectIndex <> -1) then
      self.CB_Project.ItemIndex := self.currentProjectIndex;
    projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);
    self.LoadClassOfCurrentProject(projectId);

  end;


end;


procedure TFormMain.CB_ProjectChange(Sender: TObject);
var itemIndex:integer;
var projectId: integer;
begin
  self.LV_Member.Items.Clear;
  itemIndex := self.CB_Project.ItemIndex;
  if(itemIndex >= 0) then
  begin
    projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);
    self.LoadClassOfCurrentProject(projectId);
  end;
end;

procedure TFormMain.N2Click(Sender: TObject);
var classDAO: TClassDAO;
var className: string;
var classId,projectId: integer;
begin
  if(self.LB_Object.ItemIndex < 0) then
  begin
    showMessage('没有类被选中!');
    exit;
  end;

  classId := integer(self.LB_Object.Items.Objects[self.LB_Object.ItemIndex]);
  UpdateClassForm := TUpdateClassForm.Create(self);
  updateClassForm.setClassId(classId);
  updateClassForm.ShowModal; 

end;

//删除类
procedure TFormMain.S1Click(Sender: TObject);
var classId:integer;
var classDAO: TClassDAO;
begin
  if(self.LB_Object.ItemIndex < 0) then
  begin
    showMessage('没有类被选中!');
    exit;
  end;

 if Application.Messagebox('确认删除此类对象！','提示',mb_Iconinformation+MB_OKCANCEL) = mrCancel then exit;

  classId := integer(self.LB_Object.Items.Objects[self.LB_Object.ItemIndex]);
  classDAO := TClassDAO.Create;
  classDAO.DeleteClass(classId);

  self.LB_Object.Items.Delete(self.LB_Object.ItemIndex);

  showMessage('类对象删除成功!');

end;

procedure TFormMain.M1Click(Sender: TObject);
var AddMemberForm:TAddMemberForm;
begin

  if self.LB_Object.ItemIndex < 0 then
  begin
    showMessage('请先选择类对象');
    exit;
  end;

  AddMemberForm := TAddMemberForm.Create(self);
  AddMemberForm.ShowModal;

end;

procedure TFormMain.LB_ObjectClick(Sender: TObject);
var classItemIndex: integer;
var classId: integer;
begin
  classItemIndex := self.LB_Object.ItemIndex;
  if(classItemIndex >= 0) then
  begin
    classId := integer(self.LB_Object.Items.Objects[classItemIndex]);
    self.LoadMemberByClassId(classId);

  end;

  
end;

procedure TFormMain.N3Click(Sender: TObject);
var memberId: integer;
var updateMemberForm:TUpdateMemberForm;

begin
  if self.LV_Member.Selected = nil then
  begin
    showMessage('请先选择一个成员');
    exit;
  end;
  memberId := strtoint(self.LV_Member.Selected.Caption);
  updateMemberForm := TUpdateMemberForm.Create(self,memberId);
  updateMemberForm.ShowModal;
end;

procedure TFormMain.LV_MemberDblClick(Sender: TObject);
begin
  if (self.LB_Object.ItemIndex >= 0) and (self.LV_Member.ItemIndex <0) then
    self.M1Click(Sender)
  else
    self.N3Click(Sender);
end;

procedure TFormMain.C1Click(Sender: TObject);
var memberDAO: TMemberDAO;
var memberId: integer;
var classId: integer;
begin
  if self.LV_Member.Selected = nil then
  begin
    showMessage('请先选择一个成员');
    exit;
  end;

  if Application.MessageBox('确定删除当前成员属性?','删除提示',mb_Iconinformation+MB_OKCANCEL) = mrCancel then
    exit;

  memberId := strtoint(self.LV_Member.Selected.Caption);
  memberDAO := TMemberDAO.Create;
  memberDAO.DeleteMember(memberId);

  showMessage('成员属性删除成功');

  classId := integer(self.LB_Object.Items.Objects[self.LB_Object.ItemIndex]);
  self.LoadMemberByClassId(classId);



end;

procedure TFormMain.A1Click(Sender: TObject);
var packageName:string;
var projectId: integer;
var autoCode: TAutoCode;
begin
  if self.CB_Project.ItemIndex < 0 then
  begin
    showMessage('没有一个工程被选中！');
    exit;
  end;

  showMessage('如果以前生成了该项目，最好先删除原来的目录!');

  projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);

  FormMain.Memo_State.Lines.Clear;

  autoCode := TAutoCode.Create(projectId,self.packageName,true);

  // 线程执行完自动销毁
  autoCode.FreeOnTerminate := true;
  //autoCode.OnTerminate := DlThreadTerminate;
  // 唤醒线程,开始执行Execute里的内容
  autoCode.Resume ;


end;

procedure TFormMain.S2Click(Sender: TObject);
var tempName:string;
begin

  tempName := InputBox('命名空间输入框','请输入一个命名空间名如:           ',self.packageName);
  if(tempName = '') then
  begin
    showMessage('命名空间名输入不能为空!');
    exit;
  end;
  self.packageName := tempName;
end;

procedure TFormMain.Timer1Timer(Sender: TObject);
begin
ShellExecute(Handle, 'open', 'Explorer.exe', 'http://www.shuangyulin.com', nil, SW_SHOWNORMAL);
self.Timer1.Enabled := false;
end;

procedure TFormMain.LB_ObjectDblClick(Sender: TObject);
begin
  
   self.N2Click(Sender);
end;

procedure TFormMain.sql1Click(Sender: TObject);
var className:string;
var classDAO: TClassDAO;
var recordSize: integer;
var projectId: integer;
begin

  if(self.CB_Project.ItemIndex < 0) then
  begin
    showmessage('当前未有任何项目被选中!');
    exit;
  end;
  projectId := integer(self.CB_Project.Items.Objects[CB_Project.ItemIndex]);
  DataBaseSqlForm := TDataBaseSqlForm.Create(self);
  DataBaseSqlForm.setProjectId(projectId);
  DataBaseSqlForm.setDbprefix(self.packageName);
  DataBaseSqlForm.ShowModal;
end;



procedure TFormMain.N4Click(Sender: TObject);
var tempName:string;
begin
  tempName := InputBox('表前缀输入框','请输入一个表名前缀如:           ',self.packageName);
  if(tempName = '') then
  begin
    showMessage('前缀输入不能为空!');
    exit;
  end;
  self.packageName := tempName;
end;

end.
