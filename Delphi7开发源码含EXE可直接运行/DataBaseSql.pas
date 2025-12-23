unit DataBaseSql;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,ClassDAO,MemberDAO,DB,Member,StrUtils,FileOperate;

type
  TDataBaseSqlForm = class(TForm)
    Memo_Sql: TMemo;
    procedure FormShow(Sender: TObject);
    procedure Memo_SqlKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    projectId: integer;
    dbprefix: string; //表名前缀
  public
    procedure setProjectId(projectId:integer);
    procedure setDbprefix(dbprefix:string);
  end;

var
  DataBaseSqlForm: TDataBaseSqlForm;

implementation

{$R *.dfm}


procedure TDataBaseSqlForm.setProjectId(projectId:integer);
begin
  self.projectId := projectId;
end;

procedure TDataBaseSqlForm.setDbprefix(dbprefix:string);
begin
  self.dbprefix := dbprefix;
end;



procedure TDataBaseSqlForm.FormShow(Sender: TObject);
var classDAO: TClassDAO;
var classNameList: TStringList;
var index,classId,memberLength,stringLength: integer;
var memberDAO: TMemberDAO;
var memberDataSet: TDataSet;
var primaryMember: TMember;
var ddlString,foreignKeyStr: string;
var memberName,memberType,smallMemberType,className,smallClassName,targetString:string;
begin
  foreignKeyStr := '' ;
  classDAO := TClassDAO.Create;
  classNameList := classDAO.GetAllClass(self.projectId);
  for index:=0 to classNameList.Count-1 do
  begin

    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    memberDAO := TMemberDAO.Create;
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);

    ddlString := ddlString + 'CREATE TABLE IF NOT EXISTS `' + dbprefix + smallClassName + '` (' + #13#10;
    if primaryMember.getMemberIsInteger = 1 then
      ddlString := ddlString + '  `' + primaryMember.getMemberName + '` int(11) NOT NULL AUTO_INCREMENT COMMENT ''' + primaryMember.getMemberComment + ''',' + #13#10
    else
      ddlString := ddlString + '  `' + primaryMember.getMemberName + '` varchar(' + inttostr(primaryMember.getMemberLength) + ') COLLATE utf8_bin NOT NULL COMMENT ''' + primaryMember.getMemberName + ''',' + #13#10;
    //查询除主键外的其他字段
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      memberLength := memberDataSet.FieldValues['memberLength'];
      if memberType = '字符串' then
      begin
        if memberDataSet.FieldValues['memberIsMust'] = 1 then
          ddlString := ddlString + '  `' + memberName + '` varchar(' + inttostr(memberLength) + ') COLLATE utf8_bin NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10
        else
          ddlString := ddlString + '  `' + memberName + '` varchar(' + inttostr(memberLength) + ') COLLATE utf8_bin NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10;
      end
      else if memberType = '整型' then
        ddlString := ddlString + '  `' + memberName + '` int(11) NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10
      else if memberType = '浮点型' then
        ddlString := ddlString + '  `' + memberName + '` float NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10
      else if memberType= '日期型' then
        ddlString := ddlString + '  `' + memberName + '` date NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10
      else if memberType = '图片型' then
        ddlString := ddlString + '  `' + memberName + '` text COLLATE utf8_bin NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10
      else
      begin
        //外键属性
        smallMemberType := memberType;
        if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        if primaryMember.getMemberIsInteger = 1 then
        begin
          ddlString := ddlString + '  `' + memberName + '` int(11) NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10; //FOREIGN KEY REFERENCES ' + memberType + '(' + primaryMember.getMemberName +  '),' + #13#10;
          foreignKeyStr := foreignKeyStr + 'ALTER TABLE ' + self.dbprefix + smallClassName + ' ADD CONSTRAINT FOREIGN KEY (' + memberName + ') REFERENCES ' + self.dbprefix + smallMemberType + '(' + primaryMember.getMemberName +  ');' + #13#10;
        end
        else
        begin
          ddlString := ddlString + '  `' + memberName + '` varchar(' + inttostr(primaryMember.getMemberLength) + ') COLLATE utf8_bin NOT NULL COMMENT ''' + memberDataSet.FieldValues['memberComment'] + ''',' + #13#10 ; // FOREIGN KEY REFERENCES ' + memberType + '(' + primaryMember.getMemberName + '),' + #13#10;
          foreignKeyStr := foreignKeyStr + 'ALTER TABLE ' + self.dbprefix + smallClassName + ' ADD CONSTRAINT FOREIGN KEY (' + memberName + ') REFERENCES ' + self.dbprefix + smallMemberType + '(' + primaryMember.getMemberName +  ');' + #13#10;
        end
     end;

      memberDataSet.Next;
    end;
    memberDataSet.Free;
    
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    ddlString := ddlString + '  PRIMARY KEY (`' + primaryMember.getMemberName + '`)' + #13#10;
    if primaryMember.getMemberIsInteger = 1 then
      ddlString := ddlString + ') ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=1 ;' + #13#10#13#10
    else
      ddlString := ddlString + ') ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;' + #13#10#13#10;

    memberDAO.Free;
  end;
  classDAO.Free;


   //读取配置文件模版文件
   targetString := TFileOperate.LoadUTF8File('template/admin/mysql.sql');

   //替换模版中的配置属性
   targetString := StringReplace (targetString,'$sqlString', ddlString + foreignKeyStr ,  [rfReplaceAll]);
   targetString := StringReplace (targetString,'$dbprefix', self.dbprefix ,  [rfReplaceAll]);


   self.Memo_Sql.Text := targetString;

 

end;

procedure TDataBaseSqlForm.Memo_SqlKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssCtrl in Shift) and (Char(Key) in ['A', 'a']) then
    self.Memo_Sql.SelectAll;
end;

end.
