unit EntityOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate;

type TEntityOperate = class
  public
    {生成Entity层代码}
    class procedure MakeEntityFile(namespaceName:string;classNameList: TStringList);
end;

implementation

uses MainForm;

 {生成Entity层代码}
class procedure TEntityOperate.MakeEntityFile(namespaceName:string;classNameList: TStringList);
var index: integer;
var className: string;
var memberDAO: TMemberDAO;
var classId: integer;
var memberDataSet: TDataSet;
var domainFileString: string;
var memberName: string;
var memberType: string;
var memberTypeCode: string;
var memberComment: string;
var targerdir:string;
var targetFilePath: string;
var entityString:string;
var  projectId: integer;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin

    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];

    entityString := 'using System;' + #13#10;
    entityString := entityString + 'using System.Data;' + #13#10;
    entityString := entityString + 'using System.Configuration;' + #13#10;
    entityString := entityString + 'using System.Linq;' + #13#10;
    entityString := entityString + 'using System.Web;' + #13#10;
    entityString := entityString + 'using System.Web.Security;' + #13#10;
    entityString := entityString + 'using System.Web.UI;' + #13#10;
    entityString := entityString + 'using System.Web.UI.HtmlControls;' + #13#10;
    entityString := entityString + 'using System.Web.UI.WebControls;' + #13#10;
    entityString := entityString + 'using System.Web.UI.WebControls.WebParts;' + #13#10;
    entityString := entityString + 'using System.Xml.Linq;' + #13#10#13#10;

    entityString := entityString + 'namespace ENTITY' + #13#10;
    entityString := entityString + '{' + #13#10;
    entityString := entityString + '    /// <summary>' + #13#10;
    entityString := entityString + '    ///' + className + ' 的摘要说明：图书信息实体' + #13#10;
    entityString := entityString + '    /// </summary>' + #13#10#13#10;
    entityString := entityString + '    public class ' + className + #13#10;
    entityString := entityString + '    {' + #13#10; 
    memberDAO := TMemberDAO.Create;
    //获取到该类下所有的成员信息
    memberDataSet := memberDAO.QueryMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      memberComment := memberDataSet.FieldValues['memberComment'];
      if (memberType = '字符串') or (memberType = '图片型') then
        memberTypeCode := 'string'
      else if memberType = '日期型' then
        memberTypeCode := 'DateTime'
      else if memberType = '整型' then
        memberTypeCode := 'int'
      else if memberType = '浮点型' then
        memberTypeCode := 'float'
      else
      begin
        //获取到复合类型标示属性的类型
        projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
        if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger() = 1 then
          memberTypeCode := 'int'
        else
          memberTypeCode := 'string';
      end;

      entityString := entityString + '        /*' + memberComment + '*/' + #13#10;
      entityString := entityString + '        private ' + memberTypeCode + ' _' + memberName + ';' + #13#10;
      entityString := entityString + '        public ' + memberTypeCode + ' ' + memberName + #13#10;
      entityString := entityString + '        {' + #13#10;
      entityString := entityString + '            get { return _' + memberName + '; }' + #13#10;
      entityString := entityString + '            set { _' + memberName + ' = value; }' + #13#10;
      entityString := entityString + '        }' + #13#10#13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    entityString := entityString + '    }' + #13#10;
    entityString := entityString + '}' + #13#10;

    //生成目标文件
    targerdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\App_Code\ENTITY';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/App_Code/ENTITY/' + className + '.cs';

    TFileOperate.WriteFileContentString(targerdir,targetFilePath,entityString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;


end;

end.
 