unit DALOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate,Member,ClassDAO;


type TDALOperate = class
  public
    {生成BLL层代码}
     procedure MakeDALFile(namespaceName:string;classNameList: TStringList);
    {添加对象代码生成}
     function MakeAddObjectCode():string;
     {根据主键获取某个对象的代码生成}
     function MakeGetSomeObjectCode():string;
     {更新某个记录的代码生成}
     function MakeEditObjectCode:string;
     {删除某个对象的代码生成}
     function MakeDeleteObjectCode:string;
     {查询记录的代码生成}
     function MakeQueryCode:string;
     {查询所有记录的代码生成}
     function MakeQueryAllCode:string;


  private
   friendName:string;
   className,smallClassName:string;
   primaryMember: TMember;
   memberDAO: TMemberDAO;
   classId: integer;

end;




implementation

uses MainForm;



{查询所有记录的代码生成}
function TDALOperate.MakeQueryAllCode:string;
var queryString: string;
begin
   queryString := '        public static DataSet getAll' + className + '()' + #13#10;
   queryString := queryString + '        {' + #13#10;
   queryString := queryString + '            try' + #13#10;
   queryString := queryString + '            {' + #13#10;
   queryString := queryString + '                string strSql = "select * from ' + className + '";' + #13#10;
   queryString := queryString + '                return DBHelp.ExecuteDataSet(strSql, null);' + #13#10;
   queryString := queryString + '            }' + #13#10;
   queryString := queryString + '            catch (Exception ex)' + #13#10;
   queryString := queryString + '            {' + #13#10;
   queryString := queryString + '                throw ex;' + #13#10;
   queryString := queryString + '            }' + #13#10;
   queryString := queryString + '        }' + #13#10#13#10; 

   Result := queryString;
end;


{查询记录的代码生成}
function TDALOperate.MakeQueryCode:string;
var queryString: string;
begin
  queryString := '        /*查询' + friendName + '*/' + #13#10;
  queryString := queryString + '        public static System.Data.DataTable Get' + className + '(int PageIndex, int PageSize, out int PageCount, out int RecordCount, string strWhere)' + #13#10;
  queryString := queryString + '        {' + #13#10;
  queryString := queryString + '            try' + #13#10;
  queryString := queryString + '            {' + #13#10;
  queryString := queryString + '                string strSql = " select * from ' + className + '";' + #13#10;
  queryString := queryString + '                string strShow = "*";' + #13#10;
  if primaryMember.getMemberIsInteger = 0 then
    queryString := queryString + '                return DAL.DBHelp.ExecutePagerWhenPrimaryIsString(PageIndex, PageSize, "' + primaryMember.getMemberName + '", strShow, strSql, strWhere, " ' + primaryMember.getMemberName + ' asc ", out PageCount, out RecordCount);' + #13#10
  else
    queryString := queryString + '                return DAL.DBHelp.ExecutePager(PageIndex, PageSize, "' + primaryMember.getMemberName + '", strShow, strSql, strWhere, " ' + primaryMember.getMemberName + ' asc ", out PageCount, out RecordCount);' + #13#10;
  queryString := queryString + '            }' + #13#10;
  queryString := queryString + '            catch (Exception ex)' + #13#10;
  queryString := queryString + '            {' + #13#10;
  queryString := queryString + '                throw ex;' + #13#10;
  queryString := queryString + '            }' + #13#10;
  queryString := queryString + '        }' + #13#10#13#10;
 


  Result := queryString;
end;



{删除某个对象的代码生成}
function TDALOperate.MakeDeleteObjectCode:string;
var deleteString: string;
begin
  deleteString := deleteString + '        /*删除' + friendName + '*/' + #13#10;
  deleteString := deleteString + '        public static bool Del' + className + '(string p)' + #13#10;
  deleteString := deleteString + '        {' + #13#10;

  if primaryMember.getMemberIsInteger = 0 then
  begin
    deleteString := deleteString + '            string sql = "";' + #13#10;
    deleteString := deleteString + '            string[] ids = p.Split('','');' + #13#10;
    deleteString := deleteString + '            for(int i=0;i<ids.Length;i++)' + #13#10;
    deleteString := deleteString + '            {' + #13#10;
    deleteString := deleteString + '                if(i != ids.Length-1)' + #13#10;
    deleteString := deleteString + '                  sql += "''" + ids[i] + "'',";' + #13#10;
    deleteString := deleteString + '                else' + #13#10;
    deleteString := deleteString + '                  sql += "''" + ids[i] + "''";' + #13#10;
    deleteString := deleteString + '            }' + #13#10;
    deleteString := deleteString + '            sql = "delete from ' + className + ' where ' + primaryMember.getMemberName + ' in (" + sql + ")";' + #13#10;
  end
  else
    deleteString := deleteString + '            string sql = "delete from ' + className + ' where ' + primaryMember.getMemberName + ' in (" + p + ") ";' + #13#10;

  deleteString := deleteString + '            return ((DBHelp.ExecuteNonQuery(sql, null)) > 0) ? true : false;' + #13#10;
  deleteString := deleteString + '        }' + #13#10#13#10;

  Result := deleteString;

end;



{更新某个记录的代码生成}
function TDALOperate.MakeEditObjectCode:string;
var editString: string;
var memberDataSet: TDataSet;
var primaryMember: TMember;
var memberName,memberType: string;
var db_pointer,projectId: integer;

begin
  editString := '        /*更新' + friendName + '实现*/' + #13#10; 
  editString := editString + '        public static bool Edit' + className + '(ENTITY.' + className + ' ' + smallClassName + ')' + #13#10;
  editString := editString + '        {' + #13#10;
  editString := editString + '            string sql = "update ' + className + ' set ';
  memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
  primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
  memberDataSet.First;
  db_pointer := 1;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    if (db_pointer < memberDataSet.RecordCount) then
      editString := editString + memberName + '=@' + memberName + ','
    else
      editString := editString + memberName + '=@' + memberName + '';

    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;

  editString := editString + ' where ' + primaryMember.getMemberName +  '=@' + primaryMember.getMemberName + '";' + #13#10;
  editString := editString + '            /*构建sql参数信息*/' + #13#10;
  editString := editString + '            SqlParameter[] parm = new SqlParameter[] {' + #13#10;

  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberType := memberDataSet.FieldValues['memberType'];
    memberName := memberDataSet.FieldValues['memberName'];
    if (memberType = '字符串') or (memberType = '图片型') then
      editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.VarChar),' + #13#10
    else if memberType = '整型' then
      editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.Int),' + #13#10
    else if memberType = '浮点型' then
      editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.Float),' + #13#10
    else if memberType = '日期型' then
      editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.DateTime),' + #13#10
    else
    begin
      //外键属性
       projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
       if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger() = 1 then
         editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.Int),' + #13#10
       else
         editString := editString + '             new SqlParameter("@' + memberName + '",SqlDbType.VarChar),' + #13#10;
    end;

    memberDataSet.Next;
  end;

  if primaryMember.getMemberIsInteger = 0 then
    editString := editString + '             new SqlParameter("@' + primaryMember.getMemberName + '",SqlDbType.VarChar)' + #13#10
  else
    editString := editString + '             new SqlParameter("@' + primaryMember.getMemberName + '",SqlDbType.Int)' + #13#10;

  editString := editString + '            };' + #13#10;
  editString := editString + '            /*为参数赋值*/' + #13#10;

  memberDataSet.First;
  db_pointer := 0;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    editString := editString + '            parm[' + inttostr(db_pointer) + '].Value = ' + smallClassName + '.' + memberName + ';' + #13#10;
    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;
  memberDataSet.Free;
  editString := editString + '            parm[' + inttostr(db_pointer) + '].Value = ' + smallClassName + '.' + primaryMember.getMemberName + ';' + #13#10;
  editString := editString + '            /*执行更新*/' + #13#10;
  editString := editString + '            return (DBHelp.ExecuteNonQuery(sql, parm) > 0) ? true : false;' + #13#10;
  editString := editString + '        }' + #13#10#13#10; 
  
  Result := editString;
end;



 {根据主键获取某个对象的代码生成}
 function TDALOperate.MakeGetSomeObjectCode():string;
 var getObjStr:string;
 var primaryType:string;
 var memberDataSet: TDataSet;
 var memberType,memberName: string;
 var projectId: integer;
 begin
   getObjStr := '        /*根据' + primaryMember.getMemberName + '获取某条' + self.friendName + '记录*/' + #13#10;
   if(primaryMember.getMemberIsInteger() = 1) then
     primaryType := 'int'
   else
     primaryType := 'string';
   getObjStr := getObjStr + '        public static ENTITY.' + self.className + ' getSome' + className + '(' + primaryType + ' ' + primaryMember.getMemberName + ')' + #13#10;
   getObjStr := getObjStr + '        {' + #13#10;
   getObjStr := getObjStr + '            /*构建查询sql*/' + #13#10;
   if(primaryType = 'string') then
     getObjStr := getObjStr + '            string sql = "select * from ' + className + ' where ' + primaryMember.getMemberName + '=''" + ' + primaryMember.getMemberName + ' + "''"; ' + #13#10
   else
     getObjStr := getObjStr + '            string sql = "select * from ' + className + ' where ' + primaryMember.getMemberName + '=" + ' + primaryMember.getMemberName + ';' + #13#10;

   getObjStr := getObjStr + '            SqlDataReader DataRead = DBHelp.ExecuteReader(sql, null);' + #13#10;
   getObjStr := getObjStr + '            ENTITY.' + className + ' ' + smallClassName + ' = new ENTITY.' + className + '();' + #13#10;
   getObjStr := getObjStr + '            /*如果查询存在记录，就包装到对象中返回*/' + #13#10;
   getObjStr := getObjStr + '            if (DataRead.Read())' + #13#10;
   getObjStr := getObjStr + '            {' + #13#10;
   memberDataSet := memberDAO.QueryMemberByClassId(classId);
   memberDataSet.First;
   while not memberDataSet.Eof do
   begin
     memberType := memberDataSet.FieldValues['memberType'];
     memberName := memberDataSet.FieldValues['memberName'];
     if (memberType = '字符串') or  (memberType = '图片型') then
        getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = DataRead["' + memberName + '"].ToString();' + #13#10
     else if memberType = '整型' then
        getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = Convert.ToInt32(DataRead["' + memberName + '"]);' + #13#10
     else if memberType = '浮点型' then
        getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = float.Parse(DataRead["' + memberName + '"].ToString());' + #13#10
     else if memberType = '日期型' then
        getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = Convert.ToDateTime(DataRead["' + memberName + '"].ToString());' + #13#10
     else
     begin
       //是外键属性
       projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
       if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger() = 1 then
         getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = Convert.ToInt32(DataRead["' + memberName + '"]);' + #13#10
       else
         getObjStr := getObjStr + '                ' + smallClassName + '.' + memberName + ' = DataRead["' + memberName + '"].ToString();' + #13#10;
     end;
     memberDataSet.Next;
   end;
   memberDataSet.Free;
   getObjStr := getObjStr + '            }' + #13#10;
   getObjStr := getObjStr + '            return ' + smallClassName + ';' + #13#10;
   getObjStr := getObjStr + '        }' + #13#10#13#10;
   Result := getObjStr;
 end;


{添加对象代码生成}
function TDALOperate.MakeAddObjectCode():string;
var addString:string;
var memberDataSet: TDataSet;
var db_pointer: integer;
var memberType: string;
var projectId: integer;
begin
  addString := '        /*添加' + self.friendName + '实现*/' + #13#10;
  addString := addString + '        public static bool Add' + className + '(ENTITY.' + className + ' ' + smallClassName + ')' + #13#10;
  addString := addString + '        {' + #13#10;
  addString := addString + '            string sql = "insert into ' + className + '(';
  if(primaryMember.getMemberIsInteger() = 1) then   //如果主键是整型添加的字段就不用包括主键字段
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId)
  else  //如果是字符串类型就需要添加所有的字段
    memberDataSet := memberDAO.QueryMemberByClassId(classId);

  memberDataSet.First;
  db_pointer := 1;
  while not memberDataSet.Eof do
  begin
    if(db_pointer < memberDataSet.RecordCount) then
      addString := addString + memberDataSet.FieldValues['memberName'] + ','
    else
      addString := addString + memberDataSet.Fieldvalues['memberName'];
    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;
  addString := addString + ') values(';

  memberDataSet.First;
  db_pointer := 1;
  while not memberDataSet.Eof do
  begin
    if(db_pointer < memberDataSet.RecordCount) then
      addString := addString + '@' + memberDataSet.FieldValues['memberName'] + ','
    else
      addString := addString + '@' + memberDataSet.Fieldvalues['memberName'];
    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;

  addString := addString + ')";' + #13#10; 
  addString := addString + '            /*构建sql参数*/' + #13#10;
  addString := addString + '            SqlParameter[] parm = new SqlParameter[] {' + #13#10;


  memberDataSet.First;
  db_pointer := 1;
  while not memberDataSet.Eof do
  begin
    memberType := memberDataSet.FieldValues['memberType'];
    if (memberType = '字符串') or (memberType = '图片型') then
      addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.VarChar)'
    else if memberType = '日期型' then
      addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.DateTime)'
    else if memberType = '整型' then
      addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.Int)'
    else if memberType = '浮点型' then
      addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.Float)'
    else
    begin
      //获取到复合类型标示属性的类型
      projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
      if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger() = 1 then
        addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.Int)'
      else
        addString := addString + '             new SqlParameter("@' +  memberDataSet.Fieldvalues['memberName'] + '",SqlDbType.VarChar)';
    end;
    if(db_pointer < memberDataSet.RecordCount) then
      addString := addString + ',' + #13#10
    else
      addString := addString + #13#10;

    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;

  addString := addString + '            };' + #13#10;
  addString := addString + '            /*给参数赋值*/' + #13#10;
  memberDataSet.First;
  db_pointer := 0;
  while not memberDataSet.Eof do
  begin
    addString := addString + '            parm[' + inttostr(db_pointer) + '].Value = ' + smallClassName + '.' + memberDataSet.FieldValues['memberName'] + '; //' + memberDataSet.FieldValues['memberComment'] + #13#10;

    db_pointer := db_pointer + 1;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  addString := addString + #13#10 + '            /*执行sql进行添加*/' + #13#10;
  addString := addString + '            return (DBHelp.ExecuteNonQuery(sql, parm) > 0) ? true : false;' + #13#10;
  addString := addString + '        }' + #13#10#13#10; 
  Result := addString;
end;

 {生成BLL层代码}
procedure TDALOperate.MakeDALFile(namespaceName:string;classNameList: TStringList);
var dalString:string;
var index: integer;
var classDAO: TClassDAO;
var targetdir,targetFilePath:string;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    classDAO := TClassDAO.Create;
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    memberDAO := TMemberDAO.Create;
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId); //该类的主键成员

    dalString := 'using System;' + #13#10;
    dalString := dalString + 'using System.Collections.Generic;' + #13#10;
    dalString := dalString + 'using System.Linq;' + #13#10;
    dalString := dalString + 'using System.Text;' + #13#10;
    dalString := dalString + 'using System.Data.SqlClient;' + #13#10;
    dalString := dalString + 'using System.Data;' + #13#10#13#10;
    dalString := dalString + 'using ENTITY;' + #13#10#13#10;

    dalString := dalString + 'namespace DAL' + #13#10;
    dalString := dalString + '{' + #13#10;
    dalString := dalString + '    /*' + friendName + '业务逻辑层实现*/' + #13#10;
    dalString := dalString + '    public class dal' + className + #13#10;
    dalString := dalString + '    {' + #13#10;
    dalString := dalString + '        /*待执行的sql语句*/' + #13#10;
    dalString := dalString + '        public static string sql = "";' + #13#10#13#10;

    {添加对象代码生成}
    dalString := dalString + self.MakeAddObjectCode;
    {根据主键获取某个对象的代码生成}
    dalString := dalString + self.MakeGetSomeObjectCode;
    dalString := dalString + self.MakeEditObjectCode + #13#10;
    dalString := dalString + self.MakeDeleteObjectCode + #13#10;
    dalString := dalString + self.MakeQueryCode + #13#10;
    dalString := dalString + self.MakeQueryAllCode + #13#10;

    dalString := dalString + '    }' + #13#10;
    dalString := dalString + '}' + #13#10;

     //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\App_Code\DAL';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/App_Code/DAL/dal' + className + '.cs';

    TFileOperate.WriteFileContentString(targetdir,targetFilePath,dalString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;
end;



end.
