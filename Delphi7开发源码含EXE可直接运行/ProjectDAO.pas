unit ProjectDAO;

interface
uses DbHelper,DB,Classes,SysUtils;

type
  TProjectDAO=class

  private
    dbHelper:TDbHelper;
  public
    constructor Create();reintroduce;
    function GetRecordCountByProjectName(projectName: String): integer;
    procedure AddProjectName(projectName:String);
    procedure DeleteProject(projectId:integer);
    //根据工程项目编号和名称更新项目名称
    procedure UpdateProjectName(projectId:integer;projectName:string);
    function GetAllProjectName():TStringList;

end;

implementation

constructor TProjectDAO.Create();
begin
  inherited Create;
end;

function TProjectDAO.GetRecordCountByProjectName(projectName: String): integer;
var sql:string;
var dbHelper: TDbHelper;
var recordSize: integer;
begin
  sql := 'select count(*) from t_project where projectName=''' + projectName + '''';
  dbHelper := TDbHelper.create('');
  recordSize := dbHelper.GetFirstFieldAsInt(sql);
  Result := recordSize;
end;

procedure TprojectDAO.AddProjectName(projectName:String);
var sql:string;
begin
  sql := 'insert into t_project(projectName) values (''' + projectName + ''')';
  dbHelper := TDbHelper.Create('');
  dbHelper.ExecSql(sql);
end;

//根据工程项目编号和名称更新项目名称
procedure TProjectDAO.UpdateProjectName(projectId:integer;projectName:string);
var sql:string;
begin
  sql := 'update t_project set projectName=''' + projectName + ''' where projectId=' + inttostr(projectId);
  
  dbHelper := TDBHelper.Create('');
  dbHelper.ExecSql(sql);

end;


//删除工程
procedure TProjectDAO.DeleteProject(projectId:integer);
var sql:string;
var sql2:string;
var sqlList:TStringList;
begin
  sqlList := TStringList.Create;
  sql := 'delete from t_project where projectId=' + inttostr(projectId) ;
  {删除该项目下所有的类}
  sql2 := 'delete from t_class where projectId=' + inttostr(projectId);
  sqlList.Add(sql);
  sqlList.Add(sql2);
  dbHelper := TDbHelper.Create('');
  dbHelper.ExecSqlTran(sqlList);
end;


function TProjectDAO.GetAllProjectName():TStringList;
var projectNameDataSet: TDataSet;
var projectNameList:TStringList;
var sql:string;
var projectName:string;
var projectId:integer;
begin
  projectNameList := TStringList.Create;
  sql := 'select projectId,projectName from t_project';
  dbHelper := TDbHelper.Create('');
  projectNameDataSet := dbHelper.OpenSql(sql);
  projectNameDataSet.First;
  while not projectNameDataSet.Eof do
  begin
    projectName := projectNameDataSet.FieldByName('projectName').Value;
    projectId := strtoint(projectNameDataSet.FieldByName('projectId').Value);
    projectNameList.AddObject(projectName,Tobject(projectId));
    projectNameDataSet.Next;
  end;
  projectnameDataSet.Free;
  Result := projectNameList;

end;

end.
 