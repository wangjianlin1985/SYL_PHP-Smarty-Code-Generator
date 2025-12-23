unit ClassDAO;

interface
uses DbHelper,DB,Classes,SysUtils,Windows;

type
  TClassDAO=class

  private
    dbHelper:TDbHelper;
  public
    constructor Create();reintroduce;
    {根据类名返回该类名的记录数目}
    function GetRecordCountByClassName(projectId:integer;className: String): integer;
    {向项目中加入一个类}
    procedure AddClass(projectId:integer;className:String;friendName:string);
    {删除项目中的一个类}
    procedure DeleteClass(classId:integer);
    //根据类项目编号和名称更新类名
    procedure UpdateClass(projectId:integer;classId:integer;className:string;friendName:string);
    {//返回所有的类信息}
    function GetAllClass(projectId:integer):TStringList;
    {验证所有的类是否主键设置错误}
    function CheckPrimaryIsOk(classNameList:TStringList):Boolean;
    {验证所有类必须设置一个显示成员}
    function CheckDisplayMemberIsSet(classNameList:TStringList):Boolean;

    {从某个工程中查询出了某个类对象外的其他所以类}
    function QueryClassNameFromProjectExceptClassId(projectId:integer;classId:integer):TStringList;

    {根据类编号获取类名称}
    function GetClassNameById(classId:integer):string;
    {根据类编号获取友好名称}
    function GetFriendNameById(classId:integer):string;
    {根据类名称获取类编号}
    function GetClassIdByClassName(projectId:integer;className:string):integer;

end;

implementation

uses MainForm;

constructor TClassDAO.Create();
begin
  inherited Create;
end;


{根据类编号获取类名称}
function TClassDAO.GetClassNameById(classId:integer):string;
var sql:string;
var dbHelper: TDBHelper;
begin
  sql := 'select className from t_class where classId=' + inttostr(classId);
  dbHelper := TDbHelper.Create('');
  Result := dbHelper.GetFirstFieldAsStr(sql);
end;

 {根据类编号获取友好名称}
function TClassDAO.GetFriendNameById(classId:integer):string;
var sql:string;
var dbHelper: TDBHelper;
begin
  sql := 'select friendName from t_class where classId=' + inttostr(classId);
  dbHelper := TDbHelper.Create('');
  Result := dbHelper.GetFirstFieldAsStr(sql);
end;


{根据类名称获取类编号}
function TClassDAO.GetClassIdByClassName(projectId:integer;className:string):integer;
var sql:string;
var dbHelper: TDBHelper;
begin
  sql := 'select classId from t_class where projectId=' + inttostr(projectId) + ' and className=''' + className + '''';
  dbHelper := TDbHelper.Create('');
  Result := dbHelper.GetFirstFieldAsInt(sql);
end;



{根据类名返回该类名的记录数目}
function TClassDAO.GetRecordCountByClassName(projectId:integer;className: String): integer;
var sql:string;
var dbHelper: TDbHelper;
var recordSize: integer;
begin
  sql := 'select count(*) from t_class where projectId=' + inttostr(projectId) + ' and className=''' + className + '''';
  dbHelper := TDbHelper.create('');
  recordSize := dbHelper.GetFirstFieldAsInt(sql);
  Result := recordSize;
end;

{向项目中加入一个类}
procedure TClassDAO.AddClass(projectId:integer;className:String;friendName:string);
var sql:string;
begin
  sql := 'insert into t_class(projectId,className,friendName) values (' + inttostr(projectId) + ',''' + className + ''',''' + friendName + ''')';
  dbHelper := TDbHelper.Create('');
  dbHelper.ExecSql(sql);

end;


{删除项目中的一个类}
procedure TClassDAO.DeleteClass(classId:integer);
var sql:string;
var sql2: string;
begin
  sql := 'delete from t_class where classId=' + inttostr(classId) ;
  sql2 := 'delete from t_member where classId=' + inttostr(classId);
  dbHelper := TDbHelper.Create('');
  dbHelper.ExecSql(sql);
  dbHelper.ExecSql(sql2);

end;

//根据类项目编号和名称更新类名
procedure TClassDAO.UpdateClass(projectId:integer;classId:integer;className:string;friendName:string);
var sql:string;
var classDAO: TClassDAO;
var oldClassName: string;
begin
  classDAO := TClassDAO.Create;
  oldClassName := classDAO.GetClassNameById(classId);
  dbHelper := TDBHelper.Create('');
  sql := 'update t_class set friendName=''' + friendName + ''',className=''' + className + ''' where classId=' + inttostr(classId);
  dbHelper.ExecSql(sql);
  sql := 'update t_member set memberType=''' + className + ''' where projectId=' + inttostr(projectId) + ' and memberType=''' + oldClassName + '''';
  dbHelper.ExecSql(sql);

end;


{//根据项目编号查询该项目下所有的类信息}
function TClassDAO.GetAllClass(projectId:integer):TStringList;
var classNameDataSet: TDataSet;
var classNameList:TStringList;
var sql:string;
var className:string;
var classId: integer;
begin
  classNameList := TStringList.Create;
  sql := 'select classId,className from t_class where projectId=' + inttostr(projectId);
  dbHelper := TDbHelper.Create('');
  classNameDataSet := dbHelper.OpenSql(sql);
  classNameDataSet.First;
  while not classNameDataSet.Eof do
  begin
    className := classNameDataSet.FieldByName('className').Value;
    classId := strtoint(classNameDataSet.FieldByName('classId').Value);
    classNameList.AddObject(className,Tobject(classId));
    classNameDataSet.Next;
  end;
  classNameDataSet.Free;
  Result := classNameList;
end;

{验证所有的类是否主键设置错误}
function TClassDAO.CheckPrimaryIsOk(classNameList:TStringList):Boolean;
var index:integer;
var sql:string;
var classId: integer;
var count: integer;
begin
  Result := true;
  for index:= 0 to classNameList.Count-1 do
  begin
    classId := integer(classNameList.Objects[index]);
    sql := 'select count(*) from t_member where classId=' + inttostr(classId) + ' and memberIsPri=1';
    dbHelper := TDBHelper.Create('');
    count := dbHelper.GetFirstFieldAsInt(sql);
    if count <> 1 then
    begin
      //Sendmessage(FormMain.Handle,WM_PRIMARY_ERROR,0,0);
      FormMain.errorClassId := classId;
      Sendmessage(FormMain.Handle,WM_PRIMARY_ERROR,0,0);
      Result := false;
      exit;
    end;
  end;
end;

{验证所有类必须设置一个显示成员}
function TClassDAO.CheckDisplayMemberIsSet(classNameList:TStringList):Boolean;
var index:integer;
var sql:string;
var classId: integer;
var count: integer;
begin
  Result := true;
  for index:= 0 to classNameList.Count-1 do
  begin
    classId := integer(classNameList.Objects[index]);
    sql := 'select count(*) from t_member where classId=' + inttostr(classId) + ' and memberIsDisplay=1';
    dbHelper := TDBHelper.Create('');
    count := dbHelper.GetFirstFieldAsInt(sql);
    if count <> 1 then
    begin
      //Sendmessage(FormMain.Handle,WM_PRIMARY_ERROR,0,0);
      FormMain.errorClassId := classId;
      Sendmessage(FormMain.Handle,WM_DISPLAY_MEMBER_SET_ERROR,0,0);
      Result := false;
      exit;
    end;
  end;

end;


{从某个工程中查询出了某个类对象外的其他所以类}
function TClassDAO.QueryClassNameFromProjectExceptClassId(projectId:integer;classId:integer):TStringList;
var classNameDataSet: TDataSet;
var classNameList:TStringList;
var sql:string;
var className:string;
var classId_db:integer;
begin
  classNameList := TStringList.Create;
  sql := 'select classId,className from t_class where classId<>' + inttostr(classId) + ' and projectId=' + inttostr(projectId);
  dbHelper := TDbHelper.Create('');
  classNameDataSet := dbHelper.OpenSql(sql);
  classNameDataSet.First;
  while not classNameDataSet.Eof do
  begin
    className := classNameDataSet.FieldByName('className').Value;
    classId_db := strtoint(classNameDataSet.FieldByName('classId').Value);
    classNameList.AddObject(className,Tobject(classId_db));
    classNameDataSet.Next;
  end;
  classNameDataSet.Free;
  Result := classNameList;
end;



end.
