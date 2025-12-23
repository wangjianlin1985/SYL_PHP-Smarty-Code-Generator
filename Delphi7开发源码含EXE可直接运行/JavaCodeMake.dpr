program JavaCodeMake;

uses
  Forms,
  MainForm in 'MainForm.pas' {FormMain},
  DbHelper in 'DbHelper.pas',
  UProcParameter in 'UProcParameter.pas',
  ProjectDAO in 'ProjectDAO.pas',
  ClassDAO in 'ClassDAO.pas',
  GIFImage in 'gifimage.pas',
  FormAddMember in 'FormAddMember.pas' {AddMemberForm},
  Member in 'Member.pas',
  MemberDAO in 'MemberDAO.pas',
  FormUpdateMember in 'FormUpdateMember.pas' {UpdateMemberForm},
  AutoCode in 'AutoCode.pas',
  FileOperate in 'FileOperate.pas',
  FormAddClass in 'FormAddClass.pas' {AddClassForm},
  FormUpdateClass in 'FormUpdateClass.pas' {UpdateClassForm},
  DataBaseSql in 'DataBaseSql.pas' {DataBaseSqlForm},
  UIOperate in 'UIOperate.pas',
  PHPOperate in 'PHPOperate.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TDataBaseSqlForm, DataBaseSqlForm);
  Application.Run;
end.
