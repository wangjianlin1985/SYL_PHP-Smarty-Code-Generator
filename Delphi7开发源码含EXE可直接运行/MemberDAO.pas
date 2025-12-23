unit MemberDAO;

interface

uses SysUtils,Member,DBHelper,DB,ClassDAO;

type TMemberDAO = class

  private
    dbHelper: TDbHelper;
  public
    constructor Create();reintroduce;
    {添加类成员属性功能}
    procedure AddMember(member:TMember);
    {更新类成员属性}
    procedure UpdateMember(member: TMember);
    {查询某个类下面所有的成员属性}
    function QueryMemberByClassId(classId:integer):TDataSet;
    {根据类编号查询除了主键和图片字段的其他字段}
    function QueryMemberExceptPrimaryAndPhotoByClassId(classId:integer):TDataSet;
    {查询某个类下面除了主键以外的成员}
    function QueryMemberExceptPrimaryByClassId(classId:integer):TDataSet;
    {查找某个类的复合属性成员}
    function QueryComplexMemberByClassId(classId:integer):TDataSet;
    {查找某个类的图片型成员}
    function QueryPhotoMemberByClassId(classId:integer):TDataSet;
    {查询必须填写的成员}
    function QueryMustMemberByClassId(classId:integer):TDataSet;
    {查询某个类的参与了查询的成员}
    function QueryMemberByQueryFlagTrue(classId:integer):TDataSet;
    {查询某个类的需要在界面中显示的成员}
    function QueryMemberByUIDisplayTrue(classId:integer):TDataSet;
    {根据memberId删除某个成员属性}
    procedure DeleteMember(memberId: integer);
    {根据主键成员编号获取成员属性}
    function GetMemberById(memberId:integer):TMember;
    {获取某个类的主键成员}
    function GetPrimaryMemberByClassId(classId: integer): TMember;
    {根据成员类型和类id查询}
    function GetMemberByMemberTypeAndClassId(memberType:string;classId:integer): TMember;
    {根据类名获取主键成员}
    function GetPrimaryMemberByClassName(projectId:integer;className: string): TMember;
    {根据类名获取显示字段成员}
    function GetDisplayMemberByClassName(projectId:integer;className:string): TMember;
    {根据类id获取显示字段成员}
    function GetDisplayMemberByClassId(classId: integer): TMember;
    {根据类编号和成员类型获取符合属性成员}
    function GetMember(classId:integer;memberType:string):TMember;


end;

implementation

constructor TMemberDAO.Create;
begin
   inherited Create();
   self.dbHelper := TDbhelper.Create('');
end;

procedure TMemberDAO.AddMember(member:TMember);
var sql:string;
begin

  //构造sql语句
  sql := 'insert into t_member(projectId,classId,memberName,memberType,memberLength,memberIsPri,memberComment,memberIsMust,memberIsInteger,memberIsFloat,queryFlag,memberIsDisplay,memberQueryDisplay) values (';
  sql := sql + inttostr(member.getProjectId()) + ',';
  sql := sql + inttostr(member.getClassId()) + ',''';
  sql := sql + member.getMemberName() + ''',''';
  sql := sql + member.getMemberType() + ''',';
  sql := sql + inttostr(member.getMemberLength()) + ',';
  sql := sql + inttostr(member.getMemberIsPri()) + ',''';
  sql := sql + member.getMemberComment() + ''',';
  sql := sql + inttostr(member.getMemberIsMust()) + ',';
  sql := sql + inttostr(member.getMemberIsInteger()) + ',';
  sql := sql + inttostr(member.getMemberIsFloat()) + ',';
  sql := sql + inttostr(member.getQueryFlag()) + ',';
  sql := sql + inttostr(member.getMemberIsDisplay()) + ',';
  sql := sql + inttostr(member.getMemberQueryDisplay()) + ')';

  //调用数据层执行sql更新
 dbHelper.ExecSql(sql);
end;

procedure TMemberDAO.UpdateMember(member: TMember);
var sql:string;
begin
  sql := 'update t_member set memberName=''' + member.getMemberName();
  sql := sql + ''',memberType=''' + member.getMemberType();
  sql := sql + ''',memberLength=' + inttostr(member.getMemberLength());
  sql := sql + ',memberIsPri=' + inttostr(member.getMemberIsPri());
  sql := sql + ',memberComment=''' + member.getMemberComment();
  sql := sql + ''',memberIsMust=' + inttostr(member.getMemberIsMust());
  sql := sql + ',memberIsInteger=' + inttostr(member.getMemberIsInteger());
  sql := sql + ',memberIsFloat=' + inttostr(member.getMemberIsFloat());
  sql := sql + ',queryFlag=' + inttostr(member.getQueryFlag());
  sql := sql + ',memberIsDisplay=' + inttostr(member.getMemberIsDisplay());
  sql := sql + ',memberQueryDisplay=' + inttostr(member.getMemberQueryDisplay());
  sql := sql + ' where memberId=' + inttostr(member.getMemberId());

  dbHelper.ExecSql(sql);
end;

procedure TMemberDAO.DeleteMember(memberId: integer);
var sql:string;
begin
  sql := 'delete from t_member where memberId=' + inttostr(memberId);
  dbHelper.ExecSql(sql);
end;

function TMemberDAO.QueryMemberByClassId(classId:integer):TDataSet;
var sql: string;
var memberDataSet:TDataSet;
begin
  sql := 'select * from t_member where classId=' + inttostr(classId);
  memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
end;

 {查询必须填写的成员}
 function TMemberDAO.QueryMustMemberByClassId(classId:integer):TDataSet;
 var sql:string;
 var memberDataSet: TDataSet;
 begin
  sql := 'select * from t_member where memberIsMust=1 and classId=' + inttostr(classId);
  memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
 end;


  {查找某个类的图片型成员}
 function TMemberDAO.QueryPhotoMemberByClassId(classId:integer):TDataSet;
 var sql:string;
 var memberDataSet:TDataSet;
 begin
  sql := 'select * from t_member where memberType=''图片型'' and classId=' + inttostr(classId);
  memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
 end;


 {查找某个类的复合属性成员}
 function TMemberDAO.QueryComplexMemberByClassId(classId:integer):TDataSet;
 var sql:string;
 var memberDataSet:TDataSet;
 begin
  sql := 'select * from t_member where memberType<>''字符串'' and memberType<>''整型'' and memberType<>''浮点型'' and memberType<>''日期型'' and memberType<>''图片型'' and classId=' + inttostr(classId);
  memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
 end;

 {查询某个类的参与了查询的成员}
 function TMemberDAO.QueryMemberByQueryFlagTrue(classId:integer):TDataSet;
 var sql:string;
 var memberDataSet:TDataSet;
 begin
   sql := 'select * from t_member where queryFlag = 1 and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   Result := memberDataSet;
 end;


 {查询某个类的需要在界面中显示的成员}
 function TMemberDAO.QueryMemberByUIDisplayTrue(classId:integer):TDataSet;
 var sql:string;
 var memberDataSet:TDataSet;
 begin
    sql := 'select * from t_member where memberQueryDisplay = 1 and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   Result := memberDataSet;
 end;


 {根据类编号查询除了主键和图片字段的其他字段}
function TMemberDAO.QueryMemberExceptPrimaryAndPhotoByClassId(classId:integer):TDataSet;
var sql: string;
 var memberDataSet: TDataSet;
 begin
   sql := 'select * from t_member where memberIsPri=0 and memberType<>''图片型'' and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
 end;

 {查询某个类下面除了主键以外的成员}
 function TMemberDAO.QueryMemberExceptPrimaryByClassId(classId:integer):TDataSet;
 var sql: string;
 var memberDataSet: TDataSet;
 begin
   sql := 'select * from t_member where memberIsPri=0 and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
  Result := memberDataSet;
 end;


 {根据主键成员编号获取成员属性}
 function TMemberDAO.GetMemberById(memberId:integer):TMember;
 var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 begin
   member := nil;
   sql := 'select * from t_member where memberId=' + inttostr(memberId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(memberId);
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;

 {根据成员类型和类id查询}
 function TMemberDAO.GetMemberByMemberTypeAndClassId(memberType:string;classId:integer): TMember;
 var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 begin
   member := nil;
   sql := 'select * from t_member where memberType=''' + memberType + ''' and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;


 {获取某个类的主键成员}
 function TMemberDAO.GetPrimaryMemberByClassId(classId: integer): TMember;
 var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 begin
   member := nil;
   sql := 'select * from t_member where memberIsPri=1 and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;

 {根据类名获取显示字段成员}
 function TMemberDAO.GetDisplayMemberByClassName(projectId:integer;className:string): TMember;
var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 var classDAO: TClassDAO;
 var classId: integer;
 begin
   classDAO := TClassDAO.Create;
   classId := classDAO.GetClassIdByClassName(projectId,className);
   member := nil;
   sql := 'select * from t_member where memberIsDisplay=1 and projectId=' + inttostr(projectId) + ' and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;


 {根据类id获取显示字段成员}
function TMemberDAO.GetDisplayMemberByClassId(classId: integer): TMember;
var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 begin
   member := nil;
   sql := 'select * from t_member where memberIsDisplay=1  and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;


 {根据类名获取主键成员}
 function TMemberDAO.GetPrimaryMemberByClassName(projectId:integer;className: string): TMember;
 var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 var classDAO: TClassDAO;
 var classId: integer;
 begin
   classDAO := TClassDAO.Create;
   classId := classDAO.GetClassIdByClassName(projectId,className);
   member := nil;
   sql := 'select * from t_member where memberIsPri=1 and projectId=' + inttostr(projectId) +' and classId=' + inttostr(classId);
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;
 end;


 {根据类编号和成员类型获取符合属性成员}
 function TMemberDAO.GetMember(classId:integer;memberType:string):TMember;
 var sql:string;
 var memberDataSet: TDataSet;
 var member: TMember;
 begin

   member := nil;
   sql := 'select * from t_member where classId=' + inttostr(classId) + ' and memberType=''' + memberType + '''';
   memberDataSet := dbHelper.OpenSql(sql);
   memberDataSet.First;
   if not memberDataSet.Eof then
   begin
     member := TMember.Create;
     member.setMemberId(integer(memberDataSet.FieldByName('memberId').Value));
     member.setProjectId(integer(memberDataSet.FieldByName('projectId').Value));
     member.setClassId(integer(memberDataSet.FieldByName('classId').Value));
     member.setMemberName(memberDataSet.FieldByName('memberName').Value);
     member.setMemberType(memberDataSet.FieldByName('memberType').Value);
     member.setMemberLength(memberDataSet.FieldByName('memberLength').Value);
     member.setMemberIsPri(integer(memberDataSet.FieldByName('memberIsPri').Value));
     member.setMemberComment(memberDataSet.FieldByName('memberComment').Value);
     member.setMemberIsMust(integer(memberDataSet.FieldByName('memberIsMust').Value));
     member.setMemberIsInteger(integer(memberDataSet.FieldByName('memberIsInteger').Value));
     member.setMemberIsFloat(integer(memberDataSet.FieldByName('memberIsFloat').Value));
     member.setQueryFlag(integer(memberDataSet.FieldByName('queryFlag').Value));
     member.setMemberIsDisplay(integer(memberDataSet.FieldByName('memberIsDisplay').Value));
     member.setMemberQueryDisplay(integer(memberDataSet.FieldByName('memberQueryDisplay').Value));
   end;
   memberDataSet.Free;
   Result := member;

end;

end.
