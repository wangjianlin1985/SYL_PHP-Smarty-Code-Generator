unit FormUpdateClass;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,ClassDAO;

type
  TUpdateClassForm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Edt_ClassName: TEdit;
    Edt_FriendName: TEdit;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    classId: integer;
  public
    { Public declarations }
    procedure setClassId(classId:integer);
  end;

var
  UpdateClassForm: TUpdateClassForm;

implementation

uses MainForm;

{$R *.dfm}

procedure TUpdateClassForm.setClassId(classId:integer);
begin
  self.classId := classId;
end;

procedure TUpdateClassForm.Button1Click(Sender: TObject);
var className:string;
var projectId: integer;
var classDAO: TCLassDAO;
begin
 className := self.Edt_ClassName.Text;
  if className = '' then
  begin
    showMessage('类名称不能为空');
    exit;
  end;

  if  not ((className[1] >= 'A') and (className[1] <= 'Z')) then
  begin
    showMessage('类名首个字母必须大写');
    exit;
  end;

  if self.Edt_FriendName.Text = '' then
  begin
    showMessage('友好名称不能为空');
    exit;
  end;

  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);

  classDAO := TClassDAO.Create;

  classDAO.UpdateClass(projectId,classId,className,self.Edt_FriendName.Text);

  FormMain.LB_Object.Items[FormMain.LB_Object.ItemIndex] := className;

  showMessage('类名称更新成功');

  self.Close;
end;

procedure TUpdateClassForm.FormShow(Sender: TObject);
var classDAO: TClassDAO;
var friendName:string;
begin
  classDAO := TClassDAO.Create;
  friendName := classDAO.GetFriendNameById(classId);
  self.Edt_FriendName.Text := friendName;
  self.Edt_ClassName.Text := FormMain.LB_Object.Items[FormMain.LB_Object.ItemIndex];
end;

end.
