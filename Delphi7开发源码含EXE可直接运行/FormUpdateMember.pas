unit FormUpdateMember;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, MemberDAO, Member, ClassDAO,DB,ComCtrls;

type
  TUpdateMemberForm = class(TForm)
    Label1: TLabel;
    Edt_MemberName: TEdit;
    Label2: TLabel;
    Label4: TLabel;
    CB_MemberType: TComboBox;
    CB_MemberIsMust: TCheckBox;
    CB_QueryFlag: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Edt_MemberComment: TEdit;
    CB_MemberIsPri: TCheckBox;
    Label3: TLabel;
    Edt_MemberLength: TEdit;
    Label5: TLabel;
    CB_MemberIsDisplay: TCheckBox;
    CB_MemberQueryDisplay: TCheckBox;
    constructor Create(AOwner:TComponent;memberId:integer);reintroduce;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    memberId: integer;
  public
    { Public declarations }
  end;

var
  UpdateMemberForm: TUpdateMemberForm;

implementation

uses MainForm;

{$R *.dfm}

procedure TUpdateMemberForm.Button1Click(Sender: TObject);
var member: TMember;
var memberType:string;
var memberDAO:TMemberDAO;
var classId:integer;
var memberDataSet:TDataSet;
var listItem:TListItem;
var memberName: string;
begin
  if self.Edt_MemberName.Text = '' then
  begin
    showMessage('成员名称输入不能为空!');
    self.Edt_MemberName.SetFocus;
    exit;
  end;

  memberName := self.Edt_MemberName.Text;
  if  not ((memberName[1] >= 'a') and (memberName[1] <= 'z')) then
  begin
    showMessage('成员属性首个字母必须小写');
    exit;
  end;

  if ((self.CB_MemberType.Text <> '字符串')  and (self.CB_MemberType.Text <> '图片型')) then
  begin
    if self.CB_MemberIsMust.Checked = false then
    begin
      showMessage( self.CB_MemberType.Text +  '必须勾选是否必填标志!');
      exit;
    end;
  end;

  //接受当前的成员属性
  memberType := self.CB_MemberType.Text;

   //作为查询的字段只能是字符串型，日期型或复合类型
  if self.CB_QueryFlag.Checked then
  begin
    if (memberType = '整型') or (memberType='浮点型') or (memberType = '图片型') then
    begin
      showMessage('参与查询的字段不能是' + memberType);
      exit;
    end;
  end;

  member := TMember.Create;
  member.setMemberId(memberId);
  member.setProjectId(integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]));
  member.setClassId(integer(FormMain.LB_Object.Items.Objects[FormMain.LB_Object.ItemIndex]));
  member.setMemberName(self.Edt_MemberName.Text);
  member.setMemberType(self.CB_MemberType.Text);
  if memberType = '字符串' then member.setMemberLength(strtoint(self.Edt_MemberLength.Text));
  if self.CB_MemberIsPri.Checked then member.setMemberIsPri(1);
  if memberType = '整型' then member.setMemberIsInteger(1);
  if memberType = '浮点型' then member.setMemberIsFloat(1);
  if self.CB_MemberIsMust.Checked then member.setMemberIsMust(1);
  if self.CB_QueryFlag.Checked then member.setQueryFlag(1);
  if self.CB_MemberIsDisplay.Checked then member.setMemberIsDisplay(1);
  if not self.CB_MemberQueryDisplay.Checked then member.setMemberQueryDisplay(0);
  member.setMemberComment(self.Edt_MemberComment.Text);

  //建立业务层对象，执行添加成员属性操作
  memberDAO := TMemberDAO.Create;
  memberDAO.UpdateMember(member);

  //重新加载该类下面的所有成员属性
  classId := integer(FormMain.LB_Object.Items.Objects[FormMain.LB_Object.ItemIndex]);
  FormMain.LoadMemberByClassId(classId);

  showMessage('类成员属性更新成功!');
  self.Close;
end;

constructor TUpdateMemberForm.Create(AOwner:TComponent;memberId:integer);
begin
  inherited Create(AOwner);
  self.memberId := memberId;

end;

procedure TUpdateMemberForm.FormCreate(Sender: TObject);
var memberDAO: TMemberDAO;
var member: TMember;
var projectId: integer;
var classId: integer;
var classDAO: TClassDAO;
var classNameList: TStringList;
var index: integer;
begin
  self.CB_MemberType.Items.Clear;
  self.CB_MemberType.Items.Add('字符串');
  self.CB_MemberType.Items.Add('整型');
  self.CB_MemberType.Items.Add('浮点型');
  self.CB_MemberType.Items.Add('日期型');
  self.CB_MemberType.Items.Add('图片型');

  //这个可能是对象类型，所以需要查询当前项目其他的类对象
  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  classId := integer(FormMain.LB_Object.Items.Objects[FormMain.LB_Object.ItemIndex]);

  classDAO := TClassDAO.Create;
  classNameList := classDAO.QueryClassNameFromProjectExceptClassId(projectId,classId);
  for index:=0 to classNameList.Count-1 do
  begin
    self.CB_MemberType.Items.Add(classNameList[index]);
  end;


  memberDAO := TMemberDAO.Create;
  member := memberDAO.GetMemberById(memberId);
  self.Edt_MemberName.Text := member.getMemberName();
  self.CB_MemberType.ItemIndex := self.CB_MemberType.Items.IndexOf(member.getMemberType());
  self.CB_MemberType.Text := member.getMemberType();
  self.Edt_MemberLength.Text := inttostr(member.getMemberLength());
  if member.getMemberIsMust() = 1 then
    self.CB_MemberIsMust.Checked := true;
  if member.getQueryFlag() = 1 then
    self.CB_QueryFlag.Checked := true;
  if member.getMemberIsPri() = 1 then
    self.CB_MemberIsPri.Checked := true;
  if member.getMemberIsDisplay() = 1 then
    self.CB_MemberIsDisplay.Checked := true;
  if member.getMemberQueryDisplay() = 1 then
    self.CB_MemberQueryDisplay.Checked := true;

  self.Edt_MemberComment.Text := member.getMemberComment();



end;

procedure TUpdateMemberForm.Button2Click(Sender: TObject);
begin
  self.Close;
end;

end.
