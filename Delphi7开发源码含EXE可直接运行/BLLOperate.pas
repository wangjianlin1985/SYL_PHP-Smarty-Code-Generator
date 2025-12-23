unit BLLOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate,Member,ClassDAO;


type TBLLOperate = class
  public
    {生成BLL层代码}
    class procedure MakeBLLFile(namespaceName:string;classNameList: TStringList);
end;


implementation

uses MainForm;




 {生成Entity层代码}
class procedure TBLLOperate.MakeBLLFile(namespaceName:string;classNameList: TStringList);
var index: integer;
var className,smallClassName: string;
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
var bllString:string;
var  projectId:integer;
var primaryMember: TMember;
var classDAO: TClassDAO;
var friendName:string;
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

    bllString := 'using System;' + #13#10;
    bllString := bllString + 'using System.Collections.Generic;' + #13#10;
    bllString := bllString + 'using System.Linq;' + #13#10;
    bllString := bllString + 'using System.Text;' + #13#10#13#10;

    bllString := bllString + 'namespace BLL' + #13#10;
    bllString := bllString + '{' + #13#10;
    bllString := bllString + '    /*' + friendName + '业务逻辑层*/' + #13#10;
    bllString := bllString + '    public class bll' + className + '{' + #13#10;
    bllString := bllString + '        /*添加' + friendName + '*/' + #13#10;
    bllString := bllString + '        public static bool Add' + className + '(ENTITY.' + className + ' ' + smallClassName + ')' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.Add' + className + '(' + smallClassName + ');' + #13#10;
    bllString := bllString + '        }' + #13#10#13#10;

    bllString := bllString + '        /*根据' + primaryMember.getMemberName + '获取某条' + friendName + '记录*/' + #13#10;
    if primaryMember.getMemberIsInteger() = 0 then
      bllString := bllString + '        public static ENTITY.' + className + ' getSome' + className + '(string ' + primaryMember.getMemberName + ')' + #13#10
    else
      bllString := bllString + '        public static ENTITY.' + className + ' getSome' + className + '(int ' + primaryMember.getMemberName + ')' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.getSome' + className + '(' + primaryMember.getMemberName + ');' + #13#10;
    bllString := bllString + '        }' + #13#10#13#10;
    
    bllString := bllString + '        /*更新' + friendName + '*/' + #13#10;
    bllString := bllString + '        public static bool Edit' + className + '(ENTITY.' + className + ' ' + smallClassName + ')' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.Edit' + className + '(' + smallClassName + ');' + #13#10;
    bllString := bllString + '        }' + #13#10#13#10;

    bllString := bllString + '        /*删除' + friendName + '*/' + #13#10;
    bllString := bllString + '        public static bool Del' + className + '(string p)' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.Del' + className + '(p);' + #13#10;
    bllString := bllString + '        }' + #13#10#13#10;

    
    bllString := bllString + '        /*根据条件分页查询' + friendName + '*/' + #13#10;
    bllString := bllString + '        public static System.Data.DataTable Get' + className + '(int NowPage, int PageSize, out int AllPage, out int DataCount, string p)' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.Get' + className + '(NowPage, PageSize, out AllPage, out DataCount, p);' + #13#10;
    bllString := bllString + '        }' + #13#10;

    bllString := bllString + '        /*查询所有的' + friendName + '*/' + #13#10;
    bllString := bllString + '        public static System.Data.DataSet getAll' + className + '()' + #13#10;
    bllString := bllString + '        {' + #13#10;
    bllString := bllString + '            return DAL.dal' + className + '.getAll' + className + '();' + #13#10;
    bllString := bllString + '        }' + #13#10;


    bllString := bllString + '    }' + #13#10;
    bllString := bllString + '}' + #13#10;





    //生成目标文件
    targerdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\App_Code\BLL';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/App_Code/BLL/bll' + className + '.cs';

    TFileOperate.WriteFileContentString(targerdir,targetFilePath,bllString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;


end;


end.
 