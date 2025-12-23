unit AutoCode;

interface

uses ClassDAO,Classes,SysUtils,FileOperate,MemberDAO,Member,DB,Windows,EntityOperate,BLLOperate,DALOperate,ASPXOperate,UIOperate,PHPOperate;

type TAutoCode = class(TThread)
  private
    projectId: integer; //项目编号
    packageName:string; //包名
  public
    constructor Create(projectId:integer;packageName:string;CreateSuspend: Boolean);reintroduce;
    {移动工具类代码}
    procedure MoveTestUtilCode();
    {拷贝备份资源文件}
    procedure CopyBakCode(packageName:string);

  protected
     {自动生成代码}
    procedure Execute; override;

end;



implementation

uses MainForm;

constructor TAutoCode.Create(projectId:integer;packageName:string;CreateSuspend: Boolean);
begin
  inherited Create(CreateSuspend);
  self.projectId := projectId;
  self.packageName := packageName;
end;




{移动工具类代码}
procedure TAutoCode.MoveTestUtilCode();
var targetFileString:string;
var targetdir,targetPath:string;
begin
   //读取配置文件模版文件
   targetFileString := TFileOperate.GetFileContentString('template/src/com/packageName/utils/CardIdFieldValidator.java');
   //替换模版中的配置属性
   targetFileString := StringReplace (targetFileString,'$packageName', self.packageName ,  [rfReplaceAll]);
   //生成目标文件
   targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\src\com\' + packageName + '\utils';
   targetPath :=  targetdir + '\CardIdFieldValidator.java';
   TFileOperate.WriteFileContentString(targetdir,targetPath,targetFileString);

   FormMain.Memo_State.Lines.Add('projects/' + FormMain.CB_Project.Text + '/src/com/' + packageName + '/utils/CardIdFieldValidator.java移动完毕!');



   CopyFile('template/src/com/packageName/action/LoginAction-login_CheckLogin-validation.xml',Pchar('projects/' + FormMain.CB_Project.Text + '/src/com/' + packageName + '/action/LoginAction-login_CheckLogin-validation.xml'),false);
   FormMain.Memo_State.Lines.Add('projects/' + FormMain.CB_Project.Text + '/src/com/' + packageName + '/action/LoginAction-login_CheckLogin-validation.xml移动完毕!');


end;

{拷贝备份资源文件}
procedure TAutoCode.CopyBakCode(packageName:string);
var srcDir,desDir:string;
begin
  FormMain.Memo_State.Lines.Add('正在移动资源文件。。。');
  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\.settings';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\.settings';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/.settings文件夹完毕！');

  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\admin';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/admin文件夹完毕！');

  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\attachments';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\attachments';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/attachments文件夹完毕!');

 
  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\cache';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\cache';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/cache文件夹完毕！');

  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\images';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\images';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/images文件夹完毕！');


  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\include';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\include';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/include文件夹完毕！');

  
  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\smarty';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\smarty';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/smarty文件夹完毕！');

  srcDir :=  ExtractFileDir(ParamStr(0)) + '\bak\templates';
  desDir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\templates';
  TFileOperate.DoCopyDir(srcDir,desDir,true);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/include文件夹完毕！');

  
  CopyFile('bak/.buildpath',Pchar('projects/' + FormMain.CB_Project.Text + '/.buildpath'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/.buildpath完毕!');

  CopyFile('bak/.project',Pchar('projects/' + FormMain.CB_Project.Text + '/.project'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/.project完毕!');

  CopyFile('bak/about.php',Pchar('projects/' + FormMain.CB_Project.Text + '/about.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/about.php完毕');
  
  CopyFile('bak/code.php',Pchar('projects/' + FormMain.CB_Project.Text + '/code.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/code.php完毕!');

  CopyFile('bak/config.inc.php',Pchar('projects/' + FormMain.CB_Project.Text + '/config.inc.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/config.inc.php完毕!');

  CopyFile('bak/download.php',Pchar('projects/' + FormMain.CB_Project.Text + '/download.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/download.php完毕!');

  CopyFile('bak/footer.php',Pchar('projects/' + FormMain.CB_Project.Text + '/footer.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/footer.php完毕!');

  CopyFile('bak/friendlink.php',Pchar('projects/' + FormMain.CB_Project.Text + '/friendlink.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/friendlink.php完毕!');

  CopyFile('bak/guestbook.php',Pchar('projects/' + FormMain.CB_Project.Text + '/guestbook.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/guestbook.php完毕!');

  CopyFile('bak/header.php',Pchar('projects/' + FormMain.CB_Project.Text + '/header.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/header.php完毕!');

  CopyFile('bak/index.php',Pchar('projects/' + FormMain.CB_Project.Text + '/index.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/index.php完毕!');

  CopyFile('bak/job.php',Pchar('projects/' + FormMain.CB_Project.Text + '/job.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/job.php完毕!');
  
  CopyFile('bak/news.php',Pchar('projects/' + FormMain.CB_Project.Text + '/news.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/news.php完毕!');
  
  CopyFile('bak/newsc.php',Pchar('projects/' + FormMain.CB_Project.Text + '/newsc.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/newsc.php完毕!');
  
  CopyFile('bak/picture.php',Pchar('projects/' + FormMain.CB_Project.Text + '/picture.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/picture.php完毕!');
  
  CopyFile('bak/pictures.php',Pchar('projects/' + FormMain.CB_Project.Text + '/pictures.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/pictures.php完毕!');

  CopyFile('bak/produce.php',Pchar('projects/' + FormMain.CB_Project.Text + '/produce.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/produce.php完毕!');
  
  CopyFile('bak/produces.php',Pchar('projects/' + FormMain.CB_Project.Text + '/produces.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/produces.php完毕!');

  CopyFile('bak/ucenter.php',Pchar('projects/' + FormMain.CB_Project.Text + '/ucenter.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/ucenter.php完毕!');

  CopyFile('bak/user.php',Pchar('projects/' + FormMain.CB_Project.Text + '/user.php'),False);
  FormMain.Memo_State.Lines.Add('移动projects/' + FormMain.CB_Project.Text + '/user.php完毕!');


  FormMain.Memo_State.Lines.Add('移动资源文件完毕!');

end;


procedure TAutoCode.Execute;
var classDAO: TClassDAO;
var classNameList: TStringList;
var index: integer;
var className: string;
var DALOperate: TDALOperate;
begin
  classDAO := TClassDAO.Create;
  classNameList := classDAO.GetAllClass(self.projectId);

  //首先验证所有的类中是否存在主键没被设置或设置的数目过多的错误
  if not classDAO.CheckPrimaryIsOk(classNameList) then
    exit;

  //验证每个表必须设置一个显示字段
  if not classDAO.CheckDisplayMemberIsSet(classNameList) then
    exit;



  //生成Entity层代码
  //TEntityOperate.MakeEntityFile(self.packageName,classNameList);

  //生成BLL层代码
  //TBLLOperate.MakeBLLFile(self.packageName,classNameList);

  //生成DAL业务逻辑层实现代码
  //DALOperate := TDALOperate.Create;
  //DALOperate.MakeDALFile(self.packageName,classNameList);

  //生成界面层代码
  //TASPXOperate.Create.MakeASPXFile(self.packageName,classNameList);

  //生成界面层代码
  TUIOperate.Create.MakeUIFile(self.packageName,classNameList);


  //生成业务代码
  TPHPOperate.Create.MakePHPFile(self.packageName,classNameList);

  
  //拷贝备份文件
  self.CopyBakCode(self.packageName);

  Sendmessage(FormMain.Handle,WM_TASK_FINISH,0,0);





end;

end.
