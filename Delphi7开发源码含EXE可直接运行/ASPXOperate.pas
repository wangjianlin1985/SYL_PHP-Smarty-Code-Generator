unit ASPXOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate,Member,ClassDAO;

type TASPXOperate = class
  public
    constructor Create();reintroduce;
    {生成界面层代码}
    procedure MakeASPXFile(namespaceName:string;classNameList: TStringList);
    {生成Admin_Left.aspx菜单页}
    procedure Make_AdminLeft_ASPX(classNameList:TStringList);
    {生成添加或编辑对象的界面}
    procedure Make_EditObject_ASPX(namespaceName:string;classNameList:TStringList);
    {生成添加或编辑对象界面的cs代码文件}
    procedure Make_EditObject_ASPX_CS(namespaceName:string;classNameList:TStringList);
    {生成查询对象的界面}
    procedure Make_ObjectList_ASPX(namespaceName:string;classNameList:TStringList);
    {生成添查询界面的cs代码文件}
    procedure Make_ObjectList_ASPX_CS(namespaceName:string;classNameList:TStringList);


  private
   friendName:string;
   className,smallClassName:string;
   primaryMember: TMember;
   displayMember: TMember;
   classDAO: TCLassDAO;
   memberDAO: TMemberDAO;
   classId: integer;

end;

implementation

uses MainForm;

{重写构造函数，初始化业务对象}
constructor TASPXOperate.Create();
begin
  classDAO := TClassDAO.Create;
  memberDAO := TMemberDAO.Create;
  inherited Create;

end;



{生成添查询界面的cs代码文件}
procedure TASPXOperate.Make_ObjectList_ASPX_CS(namespaceName:string;classNameList:TStringList);
var queryString: string;
var index,projectId,db_pointer:integer;
var smallClassName:string;
var targetdir,targetFilePath:string;
var memberName,memberType: string;
var memberDataSet: TDataSet;
begin
   projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    queryString := 'using System;' + #13#10;
    queryString := queryString + 'using System.Collections;' + #13#10;
    queryString := queryString + 'using System.Configuration;' + #13#10;
    queryString := queryString + 'using System.Data;' + #13#10;
    queryString := queryString + 'using System.Linq;' + #13#10;
    queryString := queryString + 'using System.Web;' + #13#10;
    queryString := queryString + 'using System.Web.Security;' + #13#10;
    queryString := queryString + 'using System.Web.UI;' + #13#10;
    queryString := queryString + 'using System.Web.UI.HtmlControls;' + #13#10;
    queryString := queryString + 'using System.Web.UI.WebControls;' + #13#10;
    queryString := queryString + 'using System.Web.UI.WebControls.WebParts;' + #13#10;
    queryString := queryString + 'using System.Xml.Linq;' + #13#10#13#10;

    queryString := queryString + 'namespace ' + namespaceName + '.Admin' + #13#10;
    queryString := queryString + '{' + #13#10;
    queryString := queryString + '    public partial class M_' + className + 'List : System.Web.UI.Page' + #13#10;
    queryString := queryString + '    {' + #13#10;
    queryString := queryString + '        protected void Page_Load(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            DAL.Function.CheckState();' + #13#10;
    queryString := queryString + '            if (!IsPostBack)' + #13#10;
    queryString := queryString + '            {' + #13#10;
    memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      if memberDataSet.FieldValues['queryFlag'] = 1 then
        queryString := queryString + '                Bind' + memberDataSet.FieldValues['memberType'] + '();' + #13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    queryString := queryString + '                string sqlstr = " where 1=1 ";' + #13#10;
    //查询所有参与了查询的字段
    memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if (memberType = '字符串') then
      begin
        queryString := queryString + '                if (Request["' + memberName + '"] != null && Request["' + memberName + '"].ToString() != "")' + #13#10;
        queryString := queryString + '                {' + #13#10;
        queryString := queryString + '                    sqlstr += "  and ' + memberName + ' like ''%" + Request["' + memberName + '"].ToString() + "%''";' + #13#10;
        queryString := queryString + '                    ' + memberName + '.Text = Request["' + memberName + '"].ToString();' + #13#10;
        queryString := queryString + '                }' + #13#10;
      end
      else if memberType = '日期型' then
      begin
        queryString := queryString + '                if (Request["' + memberName + '"] != null && Request["' + memberName + '"].ToString() != "")' + #13#10;
        queryString := queryString + '                {' + #13#10;
        queryString := queryString + '                    sqlstr += "  and ' + memberName + '= ''" + Request["' + memberName + '"].ToString() + "''";' + #13#10;
        queryString := queryString + '                    ' + memberName + '.Text = Request["' + memberName + '"].ToString();' + #13#10;
        queryString := queryString + '                }' + #13#10;
      end
      else
      begin
        //外键属性
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        if primaryMember.getMemberIsInteger = 1 then
        begin
          queryString := queryString + '                if (Request["' + memberName + '"] != null && Request["' + memberName + '"].ToString() != "0")' + #13#10;
          queryString := queryString + '                {' + #13#10;
          queryString := queryString + '                    sqlstr += "  and ' + memberName + '=" + Request["' + memberName + '"].ToString();' + #13#10;
          queryString := queryString + '                    ' + memberName + '.SelectedValue = Request["' + memberName + '"].ToString();' + #13#10;
          queryString := queryString + '                }' + #13#10;
        end
        else
        begin
          queryString := queryString + '                if (Request["' + memberName + '"] != null && Request["' + memberName + '"].ToString() != "")' + #13#10;
          queryString := queryString + '                {' + #13#10;
          queryString := queryString + '                    sqlstr += "  and ' + memberName + '=''" + Request["' + memberName + '"].ToString() + "''";' + #13#10;
          queryString := queryString + '                    ' + memberName + '.SelectedValue = Request["' + memberName + '"].ToString();' + #13#10;
          queryString := queryString + '                }' + #13#10;
        end;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    queryString := queryString + '                HWhere.Value = sqlstr;' + #13#10;
    queryString := queryString + '                BindData("");' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '        }' + #13#10;

    //绑定参与查询的复合属性
    memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if memberDataSet.FieldValues['queryFlag'] = 1 then
      begin

        queryString := queryString + '        private void Bind' + memberType + '()' + #13#10;
        queryString := queryString + '        {' + #13#10;
        queryString := queryString + '            ' + memberName + '.DataSource = BLL.bll' + memberType + '.getAll' + memberType + '();' + #13#10;
        queryString := queryString + '            ' + memberName + '.DataTextField = "' + memberDAO.GetDisplayMemberByClassName(projectId,memberType).getMemberName +  '";' + #13#10;
        queryString := queryString + '            ' + memberName + '.DataValueField = "' + memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberName + '";' + #13#10;
        queryString := queryString + '            ' + memberName + '.DataBind();' + #13#10;
        if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger = 1 then
        begin
          queryString := queryString + '            ListItem li = new ListItem("=请选择=", "0");' + #13#10;
          queryString := queryString + '            ' + memberName + '.Items.Add(li);' + #13#10;
          queryString := queryString + '            ' + memberName + '.SelectedValue = "0";' + #13#10;
        end
        else
        begin
          queryString := queryString + '            ListItem li = new ListItem("=请选择=", "");' + #13#10;
          queryString := queryString + '            ' + memberName + '.Items.Add(li);' + #13#10;
          queryString := queryString + '            ' + memberName + '.SelectedValue = "";' + #13#10;
        end;

        queryString := queryString + '        }' + #13#10#13#10; 
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    
    queryString := queryString + '        protected void Btn' + className + 'Add_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            Response.Redirect("M_Edit' + className + '.aspx");' + #13#10;
    queryString := queryString + '        }' + #13#10#13#10;

    queryString := queryString + '        protected void BtnAllDel_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            if (!string.IsNullOrEmpty(HSelectID.Value.Trim()))' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                try' + #13#10;
    queryString := queryString + '                {' + #13#10;
    queryString := queryString + '                    if (BLL.bll' + className + '.Del' + className + '(HSelectID.Value.Trim()))' + #13#10;
    queryString := queryString + '                    {' + #13#10;
    queryString := queryString + '                        Common.ShowMessage.Show(Page, "suess", "信息成功删除..", "M_' + className + 'List.aspx");' + #13#10;
    queryString := queryString + '                    }' + #13#10;
    queryString := queryString + '                    else' + #13#10;
    queryString := queryString + '                    {' + #13#10;
    queryString := queryString + '                        Common.ShowMessage.Show(Page, "error", "信息删除失败，请重试或联系管理人员..");' + #13#10;
    queryString := queryString + '                    }' + #13#10;
    queryString := queryString + '                }' + #13#10;
    queryString := queryString + '                catch' + #13#10;
    queryString := queryString + '                {' + #13#10;
    queryString := queryString + '                    Common.ShowMessage.Show(Page, "error", "删除失败..");' + #13#10;
    queryString := queryString + '                }' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '        }' + #13#10#13#10;

    queryString := queryString + '        private void BindData(string strClass)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            int DataCount = 0;' + #13#10;
    queryString := queryString + '            int NowPage = 1;' + #13#10;
    queryString := queryString + '            int AllPage = 0;' + #13#10;
    queryString := queryString + '            int PageSize = Convert.ToInt32(HPageSize.Value);' + #13#10;
    queryString := queryString + '            switch (strClass)' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                case "next":' + #13#10;
    queryString := queryString + '                    NowPage = Convert.ToInt32(HNowPage.Value) + 1;' + #13#10;
    queryString := queryString + '                    break;' + #13#10;
    queryString := queryString + '                case "up":' + #13#10;
    queryString := queryString + '                    NowPage = Convert.ToInt32(HNowPage.Value) - 1;' + #13#10;
    queryString := queryString + '                    break;' + #13#10;
    queryString := queryString + '                case "end":' + #13#10;
    queryString := queryString + '                    NowPage = Convert.ToInt32(HAllPage.Value);' + #13#10;
    queryString := queryString + '                    break;' + #13#10;
    queryString := queryString + '                default:' + #13#10;
    queryString := queryString + '                    break;' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '            DataTable dsLog = BLL.bll' + className + '.Get' + className + '(NowPage, PageSize, out AllPage, out DataCount, HWhere.Value);' + #13#10;
    queryString := queryString + '            if (dsLog.Rows.Count == 0 || AllPage == 1)' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                LBEnd.Enabled = false;' + #13#10;
    queryString := queryString + '                LBHome.Enabled = false;' + #13#10;
    queryString := queryString + '                LBNext.Enabled = false;' + #13#10;
    queryString := queryString + '                LBUp.Enabled = false;' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '            else if (NowPage == 1)' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                LBHome.Enabled = false;' + #13#10;
    queryString := queryString + '                LBUp.Enabled = false;' + #13#10;
    queryString := queryString + '                LBNext.Enabled = true;' + #13#10;
    queryString := queryString + '                LBEnd.Enabled = true;' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '            else if (NowPage == AllPage)' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                LBHome.Enabled = true;' + #13#10;
    queryString := queryString + '                LBUp.Enabled = true;' + #13#10;
    queryString := queryString + '                LBNext.Enabled = false;' + #13#10;
    queryString := queryString + '                LBEnd.Enabled = false;' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '            else' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                LBEnd.Enabled = true;' + #13#10;
    queryString := queryString + '                LBHome.Enabled = true;' + #13#10;
    queryString := queryString + '                LBNext.Enabled = true;' + #13#10;
    queryString := queryString + '                LBUp.Enabled = true;' + #13#10;
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '            Rp' + className + '.DataSource = dsLog;' + #13#10;
    queryString := queryString + '            Rp' + className + '.DataBind();' + #13#10;
    queryString := queryString + '            PageMes.Text = string.Format("[每页<font color=green>{0}</font>条 第<font color=red>{1}</font>页／共<font color=green>{2}</font>页   共<font color=green>{3}</font>条]", PageSize, NowPage, AllPage, DataCount);' + #13#10;
    queryString := queryString + '            HNowPage.Value = Convert.ToString(NowPage++);' + #13#10;
    queryString := queryString + '            HAllPage.Value = AllPage.ToString();' + #13#10;
    queryString := queryString + '        }' + #13#10#13#10;

    queryString := queryString + '        protected void LBHome_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            BindData("");' + #13#10;
    queryString := queryString + '        }' + #13#10;
    queryString := queryString + '        protected void LBUp_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            BindData("up");' + #13#10;
    queryString := queryString + '        }' + #13#10;
    queryString := queryString + '        protected void LBNext_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            BindData("next");' + #13#10;
    queryString := queryString + '        }' + #13#10;
    queryString := queryString + '        protected void LBEnd_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            BindData("end");' + #13#10;
    queryString := queryString + '        }' + #13#10;
    queryString := queryString + '        protected void Rp' + className + '_ItemCommand(object source, RepeaterCommandEventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            if (e.CommandName == "Del")' + #13#10;
    queryString := queryString + '            {' + #13#10;
    queryString := queryString + '                try' + #13#10;
    queryString := queryString + '                {' + #13#10;

    queryString := queryString + '                    if (BLL.bll' + className + '.Del' + className + '((e.CommandArgument.ToString())))' + #13#10;
    queryString := queryString + '                    {' + #13#10;
    queryString := queryString + '                        Common.ShowMessage.Show(Page, "seuss", "信息删除成功...", "M_' + className + 'List.aspx");' + #13#10;
    queryString := queryString + '                    }' + #13#10;
    queryString := queryString + '                    else' + #13#10;
    queryString := queryString + '                    {' + #13#10;
    queryString := queryString + '                        Common.ShowMessage.Show(Page, "seuss", "信息删除失败，请重试或联系管理人员...", "M_' + className + 'List.aspx");' + #13#10;
    queryString := queryString + '                    }' + #13#10;
    queryString := queryString + '                }' + #13#10;
    queryString := queryString + '                catch' + #13#10;
    queryString := queryString + '                {' + #13#10;
    queryString := queryString + '                    Common.ShowMessage.Show(Page, "seuss", "删除失败...", "M_' + className + 'List.aspx");' + #13#10;
    queryString := queryString + '                }' + #13#10; 
    queryString := queryString + '            }' + #13#10;
    queryString := queryString + '        }' + #13#10;

    //查询的复合字段显示需要根据主键查询显示字段的值
    memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberType := memberDataSet.FieldValues['memberType'];
      memberName := memberDataSet.FieldValues['memberName'];
      if memberDataSet.FieldValues['memberQueryDisplay'] = 1 then
      begin
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
        if displayMember.getMemberIsInteger = 0 then
          queryString := queryString + '        public string Get' + memberType + '(string ' + memberName + ')' + #13#10
        else
          queryString := queryString + '        public int Get' + memberType + '(string ' + memberName+ ')' + #13#10;
        queryString := queryString + '        {' + #13#10;
        if primaryMember.getMemberIsInteger = 1 then
          queryString := queryString + '            return BLL.bll' + memberType + '.getSome' + memberType + '(int.Parse(' + memberName + ')).' + displayMember.getMemberName + ';' + #13#10
        else
          queryString := queryString + '            return BLL.bll' + memberType + '.getSome' + memberType + '(' + memberName + ').' + displayMember.getMemberName + ';' + #13#10;
        queryString := queryString + '        }' + #13#10#13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    queryString := queryString + '        protected void btnSearch_Click(object sender, EventArgs e)' + #13#10;
    queryString := queryString + '        {' + #13#10;
    queryString := queryString + '            Response.Redirect("M_' + className + 'List.aspx';
    memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
    memberDataSet.First;
    db_pointer := 1;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if (memberType = '字符串') or (memberType = '日期型') then
      begin
        if db_pointer = 1 then
          queryString := queryString + '?' + memberName + '=" + ' + memberName + '.Text.Trim() '
        else
          queryString := queryString + '+ "&&' + memberName + '=" + ' + memberName + '.Text.Trim()';
      end
      else
      begin
         if db_pointer = 1 then
          queryString := queryString + '?' + memberName + '=" + ' + memberName + '.SelectedValue.Trim()'
        else
          queryString := queryString + ' + "&&' + memberName + '=" + ' + memberName + '.SelectedValue.Trim()';
      end;
      db_pointer := db_pointer + 1;
      memberDataSet.Next;
    end;

    if memberDataSet.RecordCount = 0 then
       queryString := queryString + '"';
    memberDataSet.Free;
    
    queryString := queryString + ');' + #13#10;
    queryString := queryString + '        }' + #13#10;
    queryString := queryString + '    }' + #13#10;
    queryString := queryString + '}' + #13#10; 

     //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\Admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/Admin/M_' + className + 'List.aspx.cs';

    TFileOperate.WriteFileContentString(targetdir,targetFilePath,queryString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;

end;




{生成查询对象的界面}
procedure TASPXOperate.Make_ObjectList_ASPX(namespaceName:string;classNameList:TStringList);
var listString:string;
var index,projectId:integer;
var smallClassName:string;
var targetdir,targetFilePath:string;
var memberDataSet: TDataSet;
var memberName,memberType:string;
begin
  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    listString := '<%@ Page Language="C#" AutoEventWireup="true" CodeFile="M_' + className + 'List.aspx.cs" Inherits="' + namespaceName + '.Admin.M_' + className + 'List" %>' + #13#10;
    listString := listString + '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">' + #13#10;
    listString := listString + '<html xmlns="http://www.w3.org/1999/xhtml" >' + #13#10;
    listString := listString + '<head id="Head1" runat="server">' + #13#10;
    listString := listString + '    <title>' + friendName + '列表</title>' + #13#10;
    listString := listString + '    <link href="Style/Manage.css" rel="stylesheet" type="text/css" />' + #13#10;
    listString := listString + '    <script type="text/javascript" src="JavaScript/Jquery.js"></script>' + #13#10;
    listString := listString + '   <script src="JavaScript/Admin.js" type="text/javascript"></script>' + #13#10;
    listString := listString + '   <script type="text/javascript" src="JavaScript/calendar.js"></script>' + #13#10;
    listString := listString + '</head>' + #13#10;
    listString := listString + '<body>' + #13#10;
    listString := listString + '   <form id="form1" runat="server">' + #13#10;
    listString := listString + '    <div class="div_All">' + #13#10;
    listString := listString + '    <div class="Body_Title">' + friendName + '管理 》》' + friendName +'列表</div>' + #13#10;
    //生成查询条件提交表单
    memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
    if memberDataSet.RecordCount > 0 then
    begin
      listString := listString + '     <div class="Body_Search">' + #13#10;
      while not memberDataSet.Eof do
      begin
        memberName := memberDataSet.FieldValues['memberName'];
        memberType := memberDataSet.FieldValues['memberType'];
        if memberType = '字符串' then
          listString := listString + '        ' + memberDataSet.FieldValues['memberComment'] + '&nbsp;&nbsp;<asp:TextBox ID="' + memberName + '" runat="server" Width="123px"></asp:TextBox> &nbsp;&nbsp;' + #13#10
        else if memberType = '日期型' then
          listString := listString + '        ' + memberDataSet.FieldValues['memberComment'] + '&nbsp;&nbsp; <asp:TextBox ID="' + memberName + '"  runat="server" Width="112px" onclick="setDay(this);"></asp:TextBox>&nbsp;&nbsp;' + #13#10
        else
        begin
          //查询的成员是外键属性
          listString := listString + '        ' + memberDataSet.FieldValues['memberComment'] + '&nbsp;&nbsp;<asp:DropDownList ID="' + memberName + '" runat="server"></asp:DropDownList>  &nbsp;&nbsp;' + #13#10
        end;
        memberDataSet.Next;
      end;
      memberDataSet.Free;
      listString := listString + '        <asp:Button ID="btnSearch" runat="server" Text="查询" onclick="btnSearch_Click" /> ' + #13#10;
    end;
    listString := listString + '    <asp:Repeater ID="Rp' + className + '" runat="server" onitemcommand="Rp' + className + '_ItemCommand">' + #13#10;
    listString := listString + '        <HeaderTemplate>' + #13#10;
    listString := listString + '            <table cellpadding="2" cellspacing="1" class="Admin_Table">' + #13#10;
    listString := listString + '                <thead>' + #13#10;
    listString := listString + '                    <tr class="Admin_Table_Title">' + #13#10;
    listString := listString + '                        <th>选择</th> ' + #13#10;
    //遍历所有需要显示的成员
    memberDataSet := memberDAO.QueryMemberByUIDisplayTrue(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      listString := listString + '                        <th>' + memberDataSet.FieldValues['memberComment'] + '</th>' + #13#10;
      memberDataSet.Next;
    end;

    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    listString := listString + '                        <th>操作</th> ' + #13#10;
    listString := listString + '                    </tr>' + #13#10;
    listString := listString + '                </thead>' + #13#10;
    listString := listString + '        </HeaderTemplate>' + #13#10;
    listString := listString + '        <ItemTemplate>' + #13#10;
    listString := listString + '            <tr>' + #13#10;
    listString := listString + '                <td align="center"><input type="checkbox" value=''<%#Eval("' + primaryMember.getMemberName + '") %>'' name="CheckMes" id="DelChecked"/></td>' + #13#10;
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if (memberType = '字符串') or (memberType = '图片型') or (memberType = '整型') or (memberType = '浮点型') then
        listString := listString + '                <td align="center"><%#Eval("' + memberName + '")%> </td>' + #13#10
      else if memberType = '日期型' then
        listString := listString + '                  <td align="center"><%# Convert.ToDateTime(Eval("' + memberName + '")).ToShortDateString() %></td>' + #13#10
      else
      begin
        //外键属性 
        listString := listString + '                  <td align="center"><%#Get' + memberType + '(Eval("' + memberName + '").ToString())%></td>' + #13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    listString := listString + '                <td align="center"><a href="M_Edit' + className + '.aspx?' + primaryMember.getMemberName + '=<%#Eval("' + primaryMember.getMemberName + '") %>"><img src="Images/MillMes_ICO.gif" alt="修改信息..." /></a><asp:ImageButton class="DelClass" ID="IBDelClass" runat="server" CommandArgument=''<%#Eval("' + primaryMember.getMemberName + '")%>'' CommandName="Del" ImageUrl="Images/Delete.gif"  ToolTip="删除该信息..."/></td>' + #13#10;
    listString := listString + '             </tr>' + #13#10;
    listString := listString + '        </ItemTemplate>' + #13#10;
    listString := listString + '        <FooterTemplate></table></FooterTemplate>' + #13#10;
    listString := listString + '    </asp:Repeater>' + #13#10#13#10;
    listString := listString + '    <div class="Body_Search">' + #13#10;
    listString := listString + '        <div class="page_Left">' + #13#10;
    listString := listString + '            <input id="BtnAllSelect" type="button" value="全选" />&nbsp;' + #13#10;
    listString := listString + '            <asp:Button ID="BtnAllDel" runat="server" Text=" 删除选中 " onclick="BtnAllDel_Click" />' + #13#10;
    listString := listString + '        </div>' + #13#10;
    listString := listString + '        <div class="page_Right">' + #13#10;
    listString := listString + '        <span class="pageBtn">   <asp:Label runat="server" ID="PageMes"></asp:Label></span>' + #13#10;
    listString := listString + '            <asp:LinkButton ID="LBHome" runat="server" CssClass="pageBtn" ' + #13#10;
    listString := listString + '                onclick="LBHome_Click">[首页]</asp:LinkButton>' + #13#10;
    listString := listString + '            <asp:LinkButton ID="LBUp" runat="server" CssClass="pageBtn" ' + #13#10;
    listString := listString + '                onclick="LBUp_Click">[上一页]</asp:LinkButton>' + #13#10;
    listString := listString + '            <asp:LinkButton ID="LBNext" runat="server" CssClass="pageBtn" ' + #13#10;
    listString := listString + '                onclick="LBNext_Click">[下一页]</asp:LinkButton>' + #13#10;
    listString := listString + '            <asp:LinkButton ID="LBEnd" runat="server" CssClass="pageBtn" ' + #13#10;
    listString := listString + '                onclick="LBEnd_Click">[尾页]</asp:LinkButton>' + #13#10;
    listString := listString + '        </div>' + #13#10;
    listString := listString + '    </div>' + #13#10;
    listString := listString + '    </div>' + #13#10;
    listString := listString + '    <asp:HiddenField ID="HSelectID" runat="server" Value=""/>' + #13#10;
    listString := listString + '    <asp:HiddenField ID="HWhere" runat="server" Value=""/>' + #13#10;
    listString := listString + '    <asp:HiddenField ID="HNowPage" runat="server" Value="1"/>' + #13#10;
    listString := listString + '    <asp:HiddenField ID="HPageSize" runat="server" Value="3"/>' + #13#10;
    listString := listString + '    <asp:HiddenField ID="HAllPage" runat="server" Value="0"/>' + #13#10;
    listString := listString + '    </form>' + #13#10;
    listString := listString + '</body>' + #13#10;
    listString := listString + '</html>' + #13#10; 

    //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\Admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/Admin/M_' + className + 'List.aspx';

    TFileOperate.WriteFileContentString(targetdir,targetFilePath,listString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');

  end;
end;


{生成添加或编辑对象界面的cs代码文件}
procedure TASPXOperate.Make_EditObject_ASPX_CS(namespaceName:string;classNameList:TStringList);
var csString: string;
var index: integer;
var targetdir, targetFilePath: string;
var memberDataSet: TDataSet;
var memberName,bigMemberName:string;
var memberType,smallClassName:string;
var projectId: integer;
begin
  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    csString := 'using System;' + #13#10;
    csString := csString + 'using System.Collections;' + #13#10;
    csString := csString + 'using System.Configuration;' + #13#10;
    csString := csString + 'using System.Data;' + #13#10;
    csString := csString + 'using System.Linq;' + #13#10;
    csString := csString + 'using System.Web;' + #13#10;
    csString := csString + 'using System.Web.Security;' + #13#10;
    csString := csString + 'using System.Web.UI;' + #13#10;
    csString := csString + 'using System.Web.UI.HtmlControls;' + #13#10;
    csString := csString + 'using System.Web.UI.WebControls;' + #13#10;
    csString := csString + 'using System.Web.UI.WebControls.WebParts;' + #13#10;
    csString := csString + 'using System.Xml.Linq;' + #13#10#13#10;

    csString := csString + 'namespace ' + namespaceName + '.Admin' + #13#10;
    csString := csString + '{' + #13#10;
    csString := csString + '    public partial class M_Edit' + className + ' : System.Web.UI.Page' + #13#10;
    csString := csString + '    {' + #13#10;
    csString := csString + '        protected void Page_Load(object sender, EventArgs e)' + #13#10;
    csString := csString + '        {' + #13#10;
    csString := csString + '            DAL.Function.CheckState();' + #13#10;
    csString := csString + '            if (!IsPostBack)' + #13#10;
    csString := csString + '            {' + #13#10;
    //这里绑定复合属性下拉框
    memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      csString := csString + '                Bind' + memberDataSet.FieldValues['memberType'] + '();' + #13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      bigMemberName := memberName;
      if (bigMemberName[1] >= 'a') and (bigMemberName[1] <= 'z') then Dec(bigMemberName[1], 32);
      csString := csString + '                /*进入本信息添加页显示无图的图片*/' + #13#10;
      csString := csString + '                this.' + bigMemberName + 'Image.ImageUrl = "FileUpload\\NoImage.jpg";' + #13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    csString := csString + '                if (Request["' + primaryMember.getMemberName + '"] != null)' + #13#10;
    csString := csString + '                {' + #13#10;
    csString := csString + '                    LoadData();' + #13#10;
    csString := csString + '                }' + #13#10;
    csString := csString + '            }' + #13#10;
    csString := csString + '        }' + #13#10;
 
    //生成绑定复合属性下拉框的代码
    memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberType := memberDataSet.FieldValues['memberType'];
      memberName := memberDataSet.FieldValues['memberName'];
      csString := csString + '        private void Bind' + memberType + '()' + #13#10;
      csString := csString + '        {' + #13#10;
      csString := csString + '            ' + memberName + '.DataSource = BLL.bll' + memberType + '.getAll' + memberType + '();' + #13#10;
      csString := csString + '            ' + memberName + '.DataTextField = "' +  memberDAO.GetDisplayMemberByClassName(projectId,memberType).getMemberName + '";' + #13#10;
      csString := csString + '            ' + memberName + '.DataValueField = "' + memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberName + '";' + #13#10;
      csString := csString + '            ' + memberName + '.DataBind();' + #13#10;
      csString := csString + '        }' + #13#10#13#10; 
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    csString := csString + '        /*如果是需要对记录进行编辑需要在界面初始化显示数据*/' + #13#10;
    csString := csString + '        private void LoadData()' + #13#10;
    csString := csString + '        {' + #13#10;
    csString := csString + '            if (!string.IsNullOrEmpty(Common.GetMes.GetRequestQuery(Request, "' + primaryMember.getMemberName + '")))' + #13#10;
    csString := csString + '            {' + #13#10;
    if primaryMember.getMemberIsInteger = 0 then
      csString := csString + '                ENTITY.' + className + ' ' + smallClassName + ' = BLL.bll' + className + '.getSome' + className + '(Common.GetMes.GetRequestQuery(Request, "' + primaryMember.getMemberName + '"));' + #13#10
    else
      csString := csString + '                ENTITY.' + className + ' ' + smallClassName + ' = BLL.bll' + className + '.getSome' + className + '(Convert.ToInt32(Common.GetMes.GetRequestQuery(Request, "' + primaryMember.getMemberName + '")));' + #13#10;

    {先处理主键的显示与否，整型主键不需显示}
    if primaryMember.getMemberIsInteger = 0 then
      csString := csString + '                ' + primaryMember.getMemberName + '.Value = ' + smallClassName + '.' + primaryMember.getMemberName + ';' + #13#10;

    //处理其他成员的显示
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberType := memberDataSet.FieldValues['memberType'];
      memberName := memberDataSet.FieldValues['memberName'];
      bigMemberName := memberName;
      if (bigMemberName[1] >= 'a') and (bigMemberName[1] <= 'z') then Dec(bigMemberName[1], 32);
      if memberType = '字符串' then
        csString := csString + '                ' + memberName + '.Value = ' + smallClassName + '.' + memberName + ';' + #13#10
      else if memberType = '整型' then
        csString := csString + '                ' + memberName + '.Value = ' + smallClassName + '.' + memberName + '.ToString();' + #13#10
      else if memberType = '浮点型' then
        csString := csString + '                ' + memberName + '.Value = ' + smallClassName + '.' + memberName + '.ToString("0.00");' + #13#10
      else if memberType = '日期型' then
        csString := csString + '                ' + memberName + '.Text = ' + smallClassName + '.' + memberName + '.ToShortDateString();' + #13#10
      else if memberType = '图片型' then
      begin
        csString := csString + '                ' + memberName + '.Text = ' + smallClassName + '.' + memberName + ';' + #13#10;
        csString := csString + '                if (' + smallClassName + '.' + memberName + ' != "") this.' + bigMemberName + 'Image.ImageUrl = ' + smallClassName + '.' + memberName + ';' + #13#10;
      end
      else
      begin
        //外键属性成员
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        if primaryMember.getMemberIsInteger = 1 then
          csString := csString + '                ' + memberName + '.SelectedValue = ' + smallClassName + '.' + memberName + '.ToString();' + #13#10
        else
          csString := csString + '                ' + memberName + '.SelectedValue = ' + smallClassName + '.' + memberName + ';' + #13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    csString := csString + '            }' + #13#10;
    csString := csString + '        }' + #13#10#13#10;

    //生成添加或更新的方法
    csString := csString + '        protected void Btn' + className + 'Save_Click(object sender, EventArgs e)' + #13#10;
    csString := csString + '        {' + #13#10;
    csString := csString + '            ENTITY.' + className + ' ' + smallClassName + ' = new ENTITY.' + className + '();' + #13#10;
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    if primaryMember.getMemberIsInteger = 0 then
      csString := csString + '            ' + smallClassName + '.' + primaryMember.getMemberName + ' = this.' + primaryMember.getMemberName + '.Value;' + #13#10;
    //处理其他的成员
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if memberType = '字符串' then
        csString := csString + '            ' + smallClassName + '.' + memberName + ' = ' + memberName + '.Value;' + #13#10
      else if memberType = '整型' then
        csString := csString + '            ' + smallClassName + '.' + memberName + ' = int.Parse(' + memberName + '.Value);' + #13#10
      else if memberType = '浮点型' then
        csString := csString + '            ' + smallClassName + '.' + memberName + ' = float.Parse(float.Parse(' + memberName + '.Value).ToString("0.00"));' + #13#10
      else if memberType = '日期型' then
        csString := csString + '            ' + smallClassName + '.' + memberName + ' = Convert.ToDateTime(' + memberName + '.Text);' + #13#10
      else if memberType = '图片型' then
        csString := csString + '            ' + smallClassName + '.' + memberName + ' = ' + memberName + '.Text;' + #13#10
      else
      begin
        //外键属性
        if memberDAO.GetPrimaryMemberByClassName(projectId,memberType).getMemberIsInteger = 1 then
          csString := csString + '            ' + smallClassName + '.' + memberName + ' = int.Parse(' + memberName +'.SelectedValue);' + #13#10
        else
          csString := csString + '            ' + smallClassName + '.' + memberName + ' = ' + memberName + '.SelectedValue;' + #13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    csString := csString + '            if (!string.IsNullOrEmpty(Common.GetMes.GetRequestQuery(Request, "' + primaryMember.getMemberName + '")))' + #13#10;
    csString := csString + '            {' + #13#10;
    if primaryMember.getMemberIsInteger = 0 then
      csString := csString + '                ' + smallClassName + '.' + primaryMember.getMemberName + ' = Request["' + primaryMember.getMemberName + '"];' + #13#10
    else
      csString := csString + '                ' + smallClassName + '.' + primaryMember.getMemberName + ' = int.Parse(Request["' + primaryMember.getMemberName + '"]);' + #13#10;
    csString := csString + '                if (BLL.bll' + className + '.Edit' + className + '(' + smallClassName + '))' + #13#10;
    csString := csString + '                {' + #13#10;
    csString := csString + '                    Common.ShowMessage.myScriptMes(Page, "Suess", "if(confirm(\"信息修改成功，是否继续修改？否则返回信息列表。\")) {location.href=\"M_Edit' + className + '.aspx?' + primaryMember.getMemberName + '=" + Request["' + primaryMember.getMemberName + '"] + "\"} else  {location.href=\"M_' + className + 'List.aspx\"} ");' + #13#10;
    csString := csString + '                }' + #13#10;
    csString := csString + '                else' + #13#10;
    csString := csString + '                {' + #13#10;
    csString := csString + '                    Common.ShowMessage.Show(Page, "error", "信息修改失败，请重试或联系管理人员..");' + #13#10;
    csString := csString + '                }' + #13#10;
    csString := csString + '            }' + #13#10;
    csString := csString + '            else' + #13#10;
    csString := csString + '            {' + #13#10;
    csString := csString + '                if (BLL.bll' + className + '.Add' + className + '(' + smallClassName + '))' + #13#10;
    csString := csString + '                {' + #13#10;
    csString := csString + '                   Common.ShowMessage.myScriptMes(Page, "Suess", "if(confirm(\"信息添加成功，是否继续添加？否则返回信息列表。\")) {location.href=\"M_Edit' + className + '.aspx\"} else  {location.href=\"M_' + className + 'List.aspx\"} ");' + #13#10;
    csString := csString + '                }' + #13#10;
    csString := csString + '                else' + #13#10;
    csString := csString + '                {' + #13#10;
    csString := csString + '                    Common.ShowMessage.Show(Page, "error", "信息添加失败，请重试或联系管理人员..");' + #13#10;
    csString := csString + '                }' + #13#10;
    csString := csString + '            }' + #13#10;
    csString := csString + '        }' + #13#10#13#10;

    csString := csString + '        protected void Button1_Click(object sender, EventArgs e)' + #13#10;
    csString := csString + '        {' + #13#10;
    csString := csString + '            Response.Redirect("M_' + className + 'List.aspx");' + #13#10;
    csString := csString + '        }' + #13#10;


    //生成相应上传图片按钮的事件代码
    memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      bigMemberName := memberName;
      if (bigMemberName[1] >= 'a') and (bigMemberName[1] <= 'z') then Dec(bigMemberName[1], 32);
      csString := csString + '        protected void Btn_' + bigMemberName + 'Upload_Click(object sender, EventArgs e)' + #13#10;
      csString := csString + '        {' + #13#10;
      csString := csString + '            /*如果用户上传了文件*/' + #13#10;
      csString := csString + '            if (this.' + bigMemberName + 'Upload.PostedFile.ContentLength > 0)' + #13#10;
      csString := csString + '            {' + #13#10;
      csString := csString + '                /*验证上传的文件格式，只能为gif和jpeg格式*/' + #13#10;
      csString := csString + '                string mimeType = this.' + bigMemberName + 'Upload.PostedFile.ContentType;' + #13#10;
      csString := csString + '                if (String.Compare(mimeType, "image/gif", true) == 0 || String.Compare(mimeType, "image/pjpeg", true) == 0 || String.Compare(mimeType, "image/jpeg", true) == 0)' + #13#10;
      csString := csString + '                {' + #13#10;
      csString := csString + '                    this.' + memberName + '.Text = "上传文件中....";' + #13#10;
      csString := csString + '                    string extFileString = System.IO.Path.GetExtension(this.' + bigMemberName + 'Upload.PostedFile.FileName); /*获取文件扩展名*/' + #13#10;
      csString := csString + '                    string saveFileName = DAL.Function.MakeFileName(extFileString); /*根据扩展名生成文件名*/' + #13#10;
      csString := csString + '                    string imagePath = "FileUpload\\" + saveFileName;/*图片路径*/' + #13#10;
      csString := csString + '                    this.' + bigMemberName + 'Upload.PostedFile.SaveAs(Server.MapPath(imagePath));' + #13#10;
      csString := csString + '                    this.' + bigMemberName + 'Image.ImageUrl = imagePath;' + #13#10;
      csString := csString + '                    this.' + memberName + '.Text = imagePath;' + #13#10;
      csString := csString + '                }' + #13#10;
      csString := csString + '                else' + #13#10;
      csString := csString + '                {' + #13#10;
      csString := csString + '                    Response.Write("<script>alert(''上传文件格式不正确!'');</script>");' + #13#10;
      csString := csString + '                }' + #13#10;
      csString := csString + '            }' + #13#10;
      csString := csString + '        }' + #13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    csString := csString + '    }' + #13#10;
    csString := csString + '}' + #13#10#13#10;

       //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\Admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/Admin/M_Edit' + className + '.aspx.cs';

    TFileOperate.WriteFileContentString(targetdir,targetFilePath,csString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;

end;



{生成添加或编辑对象的界面}
procedure TASPXOperate.Make_EditObject_ASPX(namespaceName:string;classNameList:TStringList);
var index: integer;
var editString:string;
var targetdir,targetFilePath:string;
var member: TMember;
var memberDataSet: TDataSet;
var memberType,memberName,bigMemberName:string;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称

    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    editString := '<%@ Page Language="C#" AutoEventWireup="true" CodeFile="M_Edit' + className + '.aspx.cs" Inherits="' + namespaceName + '.Admin.M_Edit' + className + '" %>' + #13#10;
    editString := editString + '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">' + #13#10;
    editString := editString + '<html xmlns="http://www.w3.org/1999/xhtml" >' + #13#10;
    editString := editString + '<head id="Head1" runat="server">' + #13#10;
    editString := editString + '   <link href="Style/Manage.css" rel="stylesheet" type="text/css" />' + #13#10;
    editString := editString + '    <script type="text/javascript" src="JavaScript/Jquery.js"></script>' + #13#10;
    editString := editString + '    <script type="text/javascript" src="JavaScript/Admin.js"></script>' + #13#10;
    editString := editString + '    <script type="text/javascript" src="JavaScript/date.js"></script>' + #13#10;
    editString := editString + '    <script type="text/javascript">' + #13#10;
    editString := editString + '        function CheckIn() {' + #13#10;
    editString := editString + '            var re = /^[0-9]+.?[0-9]*$/;' + #13#10;
    editString := editString + '            var resc=/^[1-9]+[0-9]*]*$/ ;' + #13#10;

    //生成javascript验证代码
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    if(primaryMember.getMemberIsInteger() = 0) then //如果主键是字符串需要进行验证
    begin
      editString := editString + '            var ' + primaryMember.getMemberName + ' = document.getElementById("' + primaryMember.getMemberName + '").value;' + #13#10;
      editString := editString + '            if (' + primaryMember.getMemberName + ' == "") {' + #13#10;
      editString := editString + '                alert("请输入' + primaryMember.getMemberComment + '...");' + #13#10;
      editString := editString + '                document.getElementById("' + primaryMember.getMemberName + '").focus();' + #13#10;
      editString := editString + '                return false;' + #13#10;
      editString := editString + '            }' + #13#10#13#10;
    end;
    {验证除主键以外的其他字段是否需要生成验证代码}
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);

    while not memberDataSet.Eof do
    begin
      memberType := memberDataSet.FieldValues['memberType'];
      memberName := memberDataSet.FieldValues['memberName'];
      {如果是必填的字符串或者日期型需要生成验证代码}
      if ((memberType = '字符串') and (memberDataSet.FieldValues['memberIsMust'] = 1 )) or (memberType = '日期型') then
      begin
        editString := editString + '            var ' + memberName + ' = document.getElementById("' + memberName + '").value;' + #13#10;
        editString := editString + '            if (' + memberName + ' == "") {' + #13#10;
        editString := editString + '                alert("请输入' + memberDataSet.FieldValues['memberComment'] + '...");' + #13#10;
        editString := editString + '                document.getElementById("' + memberName + '").focus();' + #13#10;
        editString := editString + '                return false;' + #13#10;
        editString := editString + '            }' + #13#10#13#10;
      end;
      {整型需要生成验证代码}
      if memberType = '整型' then
      begin
        editString := editString + '            var ' + memberName + ' = document.getElementById("' + memberName + '").value;' + #13#10;
        editString := editString + '            if(' + memberName + ' == ""){' + #13#10;
        editString := editString + '                alert("请输入' + memberDataSet.FieldValues['memberComment'] + '...");' + #13#10;
        editString := editString + '                document.getElementById("' + memberName + '").focus();' + #13#10;
        editString := editString + '                return false;' + #13#10;
        editString := editString + '            }' + #13#10;
        editString := editString + '            else if (!resc.test(' + memberName + '))' + #13#10;
        editString := editString + '            {' + #13#10;
        editString := editString + '                alert("' + memberDataSet.FieldValues['memberComment'] + '请输入数字");' + #13#10;
        editString := editString + '                document.getElementById("' + memberName + '").focus();' + #13#10;
        editString := editString + '                //input.rate.focus();' + #13#10;
        editString := editString + '                return false;' + #13#10;
        editString := editString + '            }' + #13#10#13#10;
      end;
      {浮点型需要生成验证代码}
      if memberType = '浮点型' then
      begin
        editString := editString + '            var ' + memberName + ' = document.getElementById("' + memberName + '").value;' + #13#10;
        editString := editString + '            if(' + memberName + ' == ""){' + #13#10;
        editString := editString + '                alert("请输入' + memberDataSet.FieldValues['memberComment'] + '...");' + #13#10;
        editString := editString + '                document.getElementById("' + memberName + '").focus();' + #13#10;
        editString := editString + '                return false;' + #13#10;
        editString := editString + '            }' + #13#10;
        editString := editString + '            else if (!re.test(' + memberName + '))' + #13#10;
        editString := editString + '            {' + #13#10;
        editString := editString + '                alert("' + memberDataSet.FieldValues['memberComment'] + '请输入数字");' + #13#10;
        editString := editString + '                document.getElementById("' + memberName + '").focus();' + #13#10;
        editString := editString + '                //input.rate.focus();' + #13#10;
        editString := editString + '                return false;' + #13#10;
        editString := editString + '            }' + #13#10#13#10;
      end;
      memberDataSet.Next;
    end;

    editString := editString + '            return true;' + #13#10;
    editString := editString + '       } ' + #13#10;
    editString := editString + '    </script>' + #13#10;
    editString := editString + '</head>' + #13#10;
    editString := editString + '<body>' + #13#10;
    editString := editString + '    <form id="form1" runat="server">' + #13#10;
    editString := editString + '        <div class="div_All">' + #13#10;
    editString := editString + '    <div class="Body_Title">' + friendName + '管理 》》编辑' + friendName + '</div>' + #13#10;
    editString := editString + '        <hr />' + #13#10;
    editString := editString + '        <table cellspacing="1" cellpadding="2">' + #13#10;

    if(primaryMember.getMemberIsInteger() = 0) then //如果主键是字符串需要进行在界面上显示
    begin
      editString := editString + '                <tr>' + #13#10;
      editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
      editString := editString + '                   ' + primaryMember.getMemberComment + '：</td>' + #13#10;
      editString := editString + '                    <td width="650px;">' + #13#10;
      editString := editString + '                         <input id="' + primaryMember.getMemberName + '" type="text"   style="width:' + inttostr(primaryMember.getMemberLength *10) +'px;" runat="server" maxlength="25"/><span class="WarnMes">*</span>请输入' + primaryMember.getMemberComment + '！</td>' + #13#10;
      editString := editString + '                </tr>' + #13#10#13#10; 
    end;
    {非主键字段的界面生成}
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberType := memberDataSet.FieldValues['memberType'];
      memberName := memberDataSet.FieldValues['memberName'];
      bigMemberName := memberName;
      if (bigMemberName[1] >= 'a') and (bigMemberName[1] <= 'z') then Dec(bigMemberName[1], 32);
      if memberType = '字符串' then
      begin
        editString := editString + '                 <tr>' + #13#10;
        editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
        editString := editString + '                   ' + memberDataSet.FieldValues['memberComment'] + '：</td>' + #13#10;
        editString := editString + '                    <td width="650px;">' + #13#10;
        editString := editString + '                         <input id="' + memberName + '" type="text"   style="width:' + inttostr(memberDataSet.FieldValues['memberLength'] * 10) + 'px;" runat="server" maxlength="25"/>';
        if(memberDataSet.FieldValues['memberIsMust'] = 1) then
          editString := editString + '<span class="WarnMes">*</span>请输入' + memberDataSet.FieldValues['memberComment'] + '！'; 
        editString := editString + '</td>' + #13#10;
        editString := editString + '                </tr>' + #13#10#13#10;
      end
      else if (memberType = '整型') or (memberType = '浮点型') then
      begin
        editString := editString + '                <tr>' + #13#10;
        editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
        editString := editString + '                   ' + memberDataSet.FieldValues['memberComment'] + '：</td>' + #13#10;
        editString := editString + '                    <td width="650px;">' + #13#10;
        editString := editString + '                         <input id="' + memberName + '" type="text"   style="width:74px;" runat="server"' + #13#10;
        editString := editString + '                             maxlength="25"/><span class="WarnMes">*</span>请输入' + memberDataSet.FieldValues['memberComment'] + '！</td>' + #13#10;
        editString := editString + '                </tr>' + #13#10#13#10; 
      end
      else if memberType = '日期型' then
      begin
        editString := editString + '                  <tr>' + #13#10;
        editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
        editString := editString + '                  ' + memberDataSet.FieldValues['memberComment'] + '：</td>' + #13#10;
        editString := editString + '                    <td width="650px;">' + #13#10;
        editString := editString + '                          <asp:TextBox ID="' + memberName + '"  runat="server" Width="112px"' + #13#10;
        editString := editString + '                              onclick="javascript:HS_setDate(this);"></asp:TextBox></td>' + #13#10;
        editString := editString + '                </tr>' + #13#10#13#10;
      end
      else if memberType = '图片型' then
      begin
        editString := editString + '                 <tr>' + #13#10;
        editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
        editString := editString + '                   ' + memberDataSet.FieldValues['memberComment'] + '：</td>' + #13#10;
        editString := editString + '                    <td width="650px;">' + #13#10;
        editString := editString + '                       <table cellpadding="0px" cellspacing="0px" width="90%">' + #13#10;
        editString := editString + '                        <tr><td width="400px">' + #13#10;
        editString := editString + '                         图片路径：<asp:TextBox ID="' + memberName + '" runat="server" ReadOnly="True" Width="228px" Enabled="False"></asp:TextBox> &nbsp; &nbsp; &nbsp' + #13#10;
        editString := editString + '                         <br />' + #13#10;
        editString := editString + '                         <br />' + #13#10;
        editString := editString + '                         上传图片：<asp:FileUpload ID="' + bigMemberName + 'Upload" runat="server" Width="237px" />&nbsp;' + #13#10;
        editString := editString + '                         <asp:Button ID="Btn_' + bigMemberName + 'Upload" runat="server" Text="上传" OnClick="Btn_' + bigMemberName + 'Upload_Click" /></td><td>' + #13#10;
        editString := editString + '                         <asp:Image ID="' + bigMemberName + 'Image" runat="server" Height="90px" Width="99px" />' + #13#10;
        editString := editString + '                         </td></tr>' + #13#10;
        editString := editString + '                       </table>' + #13#10;
        editString := editString + '                    </td>' + #13#10;
        editString := editString + '                </tr>' + #13#10#13#10;
      end

      else
      begin
        //外键类型
        editString := editString + '                <tr>' + #13#10;
        editString := editString + '                    <td style="width:80px; text-align:right; font-weight:bolder;">' + #13#10;
        editString := editString + '                    ' + memberDataSet.FieldValues['memberComment'] + '：</td>' + #13#10;
        editString := editString + '                    <td width="650px;">' + #13#10;
        editString := editString + '                         <asp:DropDownList ID="' + memberName + '" runat="server" AutoPostBack="true">' + #13#10;
        editString := editString + '                </asp:DropDownList></td>' + #13#10;
        editString := editString + '                </tr>' + #13#10#13#10;
      end; 
      memberDataSet.Next;
    end;

    memberDataSet.Free;

    editString := editString + '                <tr>' + #13#10;
    editString := editString + '                    <td></td>' + #13#10;
    editString := editString + '                    <td>' + #13#10;
    editString := editString + '                        <asp:Button ID="Btn' + className + 'Save" runat="server" Text=" 保存信息 "' + #13#10;
    editString := editString + '                            OnClientClick="return CheckIn()" onclick="Btn' + className + 'Save_Click"  />' + #13#10;
    editString := editString + '                        <asp:Button ID="Button1" runat="server" Text="取消" onclick="Button1_Click" /></td>' + #13#10;
    editString := editString + '                </tr>' + #13#10;
    editString := editString + '            </table' + #13#10;
    editString := editString + '    </div>' + #13#10;
    editString := editString + '    </form>' + #13#10;
    editString := editString + '</body>' + #13#10;
    editString := editString + '</html>' + #13#10#13#10;


      //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\Admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/Admin/M_Edit' + className + '.aspx';

    TFileOperate.WriteFileContentString(targetdir,targetFilePath,editString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');


  end;

  
end;



{生成Admin_Left.aspx菜单界面}
procedure TASPXOperate.Make_AdminLeft_ASPX(classNameList:TStringList);
var targetFileString:string;
var targetdir,targetPath:string;
var menuString:string;
var index: integer;
begin

  menuString := '';

  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称

    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    menuString := menuString + '          <div class="Menu"><img src="Images/News.gif" alt=""/>&nbsp;' + friendName + '管理</div>' + #13#10;
    menuString := menuString + '        <div class="MenuNote" style="display:none;" id="' + className + 'Div" runat="server">' + #13#10;
    menuString := menuString + '            <img src="images/menu_topline.gif" alt="" />' + #13#10;
    menuString := menuString + '            <ul class="MenuUL">' + #13#10;
    menuString := menuString + '             <li><a href="M_Edit' + className + '.aspx" target="main">添加' + friendName + '</a></li>' + #13#10;
    menuString := menuString + '                <li><a href="M_' + className + 'List.aspx" target="main">' + friendName + '查询</a></li> ' + #13#10;
    menuString := menuString + '            </ul>' + #13#10;
    menuString := menuString + '        </div>' + #13#10; 
  end;




   //读取配置文件模版文件
   targetFileString := TFileOperate.GetFileContentString('template/Admin/Admin_Left.aspx');
   //替换模版中的配置属性
   targetFileString := StringReplace (targetFileString,'$menuString', menuString ,  [rfReplaceAll]);
   //生成目标文件
   targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\Admin';
   targetPath :=  targetdir + '\Admin_Left.aspx';
   //TFileOperate.WriteFileContentString(targetdir,targetPath,targetFileString);
   TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetPath,targetFileString);
   FormMain.Memo_State.Lines.Add('projects/' + FormMain.CB_Project.Text + '/Admin/Admin_Left.aspx菜单页生成完毕!');
end;




 {生成界面层层代码}
procedure TASPXOperate.MakeASPXFile(namespaceName:string;classNameList: TStringList);
begin
  {生成Admin_Left.aspx菜单界面}
  self.Make_AdminLeft_ASPX(classNameList);
  {生成添加或编辑对象的界面}
  self.Make_EditObject_ASPX(namespaceName,classNameList);
  {生成添加或编辑对象界面的cs代码文件}
  self.Make_EditObject_ASPX_CS(namespaceName,classNameList);
  {生成查询界面的aspx文件}
  self.Make_ObjectList_ASPX(namespaceName,classNameList);
  {生成查询界面的cs文件}
  self.Make_ObjectList_ASPX_CS(namespaceName,classNameList);

end;

end.
