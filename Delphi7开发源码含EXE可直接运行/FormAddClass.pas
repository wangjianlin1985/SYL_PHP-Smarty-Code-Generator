unit FormAddClass;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,ClassDAO;

type
  TAddClassForm = class(TForm)
    Label1: TLabel;
    Edt_ClassName: TEdit;
    Label2: TLabel;
    Edt_FriendName: TEdit;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AddClassForm: TAddClassForm;

implementation

uses MainForm;

{$R *.dfm}

procedure TAddClassForm.Button1Click(Sender: TObject);
var className: string;
var classDAO: TClassDAO;
var projectId,recordSize: integer;
begin

   // className:= InputBox('请输入类名称','','');//参数分别为标题，提示，默认值
  className := self.Edt_ClassName.Text;
  if className='' then
  begin
    showmessage('类名称不能为空!');
    exit;
  end;
  if self.Edt_FriendName.Text = '' then
  begin
    showmessage('类名称不能为空!');
    exit;
  end;

  if  not ((className[1] >= 'A') and (className[1] <= 'Z')) then
  begin
    showMessage('类名首个字母必须大写');
    exit;
  end;

  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  classDAO := TClassDAO.Create;
  recordSize := classDAO.GetRecordCountByClassName(projectId,className);
  if(recordSize > 0) then
  begin
    showmessage('该类名称已经存在!');
    exit;
  end;



  classDAO.AddClass(projectId,className,self.Edt_FriendName.Text);


   //重新加载当前项目的所有类
  FormMain.LoadClassOfCurrentProject(projectId);

  showMessage('类名称添加成功！');

  self.Close;
end;

end.
