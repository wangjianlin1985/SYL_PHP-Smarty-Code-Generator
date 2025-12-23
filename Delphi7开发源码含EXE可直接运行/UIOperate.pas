unit UIOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate,Member,ClassDAO;

type TUIOperate = class
  public
    constructor Create();reintroduce;
    {生成界面层代码}
    procedure MakeUIFile(namespaceName:string;classNameList: TStringList);
    {生成菜单模板页}
    procedure MakeMenuTemplateFile(classNameList:TStringList);
    {生成添加对象界面模板文件}
    procedure MakeAddTemplateFile(namespaceName:string;classNameList:TStringList);
    {生成编辑对象界面模板文件}
    procedure MakeEditTemplateFile(namespaceName:string;classNameList:TStringList);
    {生成查询对象界面模板文件}
    procedure MakeListTemplateFile(namespaceName:string;classNameList:TStringList);


  private
   friendName:string;
   className,smallClassName:string;
   primaryMember: TMember;
   displayMember: TMember;
   classDAO: TCLassDAO;
   memberDAO: TMemberDAO;
   classId: integer;
   projectId: integer;

end;

implementation

uses MainForm;

{重写构造函数，初始化业务对象}
constructor TUIOperate.Create();
begin
  classDAO := TClassDAO.Create;
  memberDAO := TMemberDAO.Create;
  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  inherited Create;
end;

{生成界面层层代码}
procedure TUIOperate.MakeUIFile(namespaceName:string;classNameList: TStringList);
begin
  {生成菜单界面模板文件}
  self.MakeMenuTemplateFile(classNameList);
  {生成添加对象界面模板文件}
  self.MakeAddTemplateFile(namespaceName,classNameList);
  {生成编辑对象界面模板文件}
  self.MakeEditTemplateFile(namespaceName,classNameList);
  {生成查询界面模板文件}
  self.MakeListTemplateFile(namespaceName,classNameList);

end;


{生成菜单模板页}
procedure TUIOperate.MakeMenuTemplateFile(classNameList:TStringList);
var targetFileString:string;
var targetdir,targetPath:string;
var menuString:string;
var topMenuString,contentMenuString:string;
var index: integer;
begin

  menuString := '';
  topMenuString := '';
  contentMenuString := '';

  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];  //类英文名称
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);

    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    topMenuString := topMenuString + '              <li class=""><span><a href="#" onClick="fnOnTabClick(this,''' + smallClassName + ''',''' + friendName + '''); return false;">' + friendName + '</a></span></li>' + #13#10;
    contentMenuString := contentMenuString + '        <ul id="menu_' + smallClassName + '" style="display: none;">' + #13#10;
    contentMenuString := contentMenuString + '          <li><a href="' + smallClassName + '.php?act=show" hidefocus="true" target="main" onClick="fnOnMenuClick(this,''' + friendName + '管理'');">' + friendName + '管理</a></li>' + #13#10;
    contentMenuString := contentMenuString + '          <li><a href="' + smallClassName + '.php?act=add" hidefocus="true" target="main" onClick="fnOnMenuClick(this,''添加' + friendName + ''');">添加' + friendName + '</a></li>' + #13#10;
    contentMenuString := contentMenuString + '        </ul>' + #13#10#13#10;

  end;
   //读取配置文件模版文件
   targetFileString := TFileOperate.GetFileContentString('template/admin/templates/admin/fream.tpl');
   //替换模版中的配置属性
   targetFileString := StringReplace (targetFileString,'$topMenuString', topMenuString ,  [rfReplaceAll]);
   targetFileString := StringReplace (targetFileString,'$contentMenuString', contentMenuString ,  [rfReplaceAll]);
   //生成目标文件
   targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin\templates\admin';
   targetPath :=  targetdir + '\fream.tpl';
   //TFileOperate.WriteFileContentString(targetdir,targetPath,targetFileString);
   TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetPath,targetFileString);
   FormMain.Memo_State.Lines.Add('projects/' + FormMain.CB_Project.Text + '/admin/templates/fream.tpl菜单页生成完毕!');

end;


{生成查询界面模板文件}
procedure TUIOperate.MakeListTemplateFile(namespaceName:string;classNameList:TStringList);
var index:integer;
var targetdir,targetFilePath:string;
var listTemplate,memberName,memberType,smallMemberType:string;
var memberDataSet:TDataSet;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    listTemplate := '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">' + #13#10;
    listTemplate := listTemplate + '<html xmlns="http://www.w3.org/1999/xhtml">' + #13#10;
    listTemplate := listTemplate + '<head>' + #13#10;
    listTemplate := listTemplate + '<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />' + #13#10;
    listTemplate := listTemplate + '<title>' + friendName + '管理</title>' + #13#10;
    listTemplate := listTemplate + '<link href="<{$css_root}>images/admincp.css" rel="stylesheet" type="text/css" />' + #13#10;
    listTemplate := listTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/jquery.js"></script>' + #13#10;
    listTemplate := listTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/calendar.js"></script>' + #13#10;
    listTemplate := listTemplate + '<script type="text/JavaScript">' + #13#10;
    listTemplate := listTemplate + '<!--' + #13#10;
    listTemplate := listTemplate + '$(function(){' + #13#10;
    listTemplate := listTemplate + '     //全选' + #13#10;
    listTemplate := listTemplate + '     $("#CheckAll").click(function(){' + #13#10;
    listTemplate := listTemplate + '			//所有checkbox跟着全选的checkbox走。' + #13#10;
    listTemplate := listTemplate + '			$(''[name=delete]:checkbox'').attr("checked", this.checked );' + #13#10;
    listTemplate := listTemplate + '	 });' + #13#10;
    listTemplate := listTemplate + '	 $(''[name=delete]:checkbox'').click(function(){' + #13#10;
    listTemplate := listTemplate + '				//定义一个临时变量，避免重复使用同一个选择器选择页面中的元素，提升程序效率。' + #13#10;
    listTemplate := listTemplate + '				var $tmp=$(''[name=delete]:checkbox'');' + #13#10;
    listTemplate := listTemplate + '				//用filter方法筛选出选中的复选框。并直接给CheckedAll赋值。' + #13#10;
    listTemplate := listTemplate + '				$(''#CheckAll'').attr(''checked'',$tmp.length==$tmp.filter('':checked'').length);' + #13#10;
    listTemplate := listTemplate + '	 });' + #13#10;
    listTemplate := listTemplate + '	 $("#DelAllOk").click(function(){' + #13#10;
    listTemplate := listTemplate + '		var str="";' + #13#10;
    listTemplate := listTemplate + '		$(''[name=delete]:checkbox:checked'').each(function(){' + #13#10;
    listTemplate := listTemplate + '			str+=$(this).val()+"/";' + #13#10;
    listTemplate := listTemplate + '		})' + #13#10;
    listTemplate := listTemplate + '		$(''#DelId'').attr("value", str )' + #13#10;
    listTemplate := listTemplate + '	});' + #13#10;
    listTemplate := listTemplate + '});' + #13#10;
    listTemplate := listTemplate + '-->' + #13#10;
    listTemplate := listTemplate + '</script>' + #13#10;
    listTemplate := listTemplate + '</head>' + #13#10;
    listTemplate := listTemplate + '<body>' + #13#10;
    listTemplate := listTemplate + '<div id="append_parent"/>' + #13#10;
    listTemplate := listTemplate + '<div id="cpcontainer" class="container">' + #13#10;
    listTemplate := listTemplate + '  <div class="itemtitle">' + #13#10;
    listTemplate := listTemplate + '    <h3>' + friendName + '管理</h3>' + #13#10;
    listTemplate := listTemplate + '    <ul class="tab1">' + #13#10;
    listTemplate := listTemplate + '      <li class="current"> <a href="' + smallClassName + '.php?act=show"> <span>' + friendName + '列表</span> </a> </li>' + #13#10;
    listTemplate := listTemplate + '      <li> <a href="' + smallClassName + '.php?act=add"> <span>添加' + friendName + '</span> </a> </li>' + #13#10;
    listTemplate := listTemplate + '    </ul>' + #13#10;
    listTemplate := listTemplate + '  </div>' + #13#10;
    listTemplate := listTemplate + '  <table id="tips" class="tb tb2">' + #13#10;
    listTemplate := listTemplate + '    <tbody>' + #13#10;
    listTemplate := listTemplate + '      <tr>' + #13#10;
    listTemplate := listTemplate + '        <th class="partition">技巧提示</th>' + #13#10;
    listTemplate := listTemplate + '      </tr>' + #13#10;
    listTemplate := listTemplate + '      <tr>' + #13#10;
    listTemplate := listTemplate + '        <td class="tipsblock"><ul id="tipslis">' + #13#10;
    listTemplate := listTemplate + '            <li>此栏目的删除操作不可恢复，请谨慎操作</li>' + #13#10;
    listTemplate := listTemplate + '            <li>如果需要批量删除，请选择需要删除的' + friendName + '，然后单击提交</li>' + #13#10;
    listTemplate := listTemplate + '            <li>如果需要删除单个' + friendName + '，请直接单击该' + friendName + '后面的删除</li>' + #13#10;
    listTemplate := listTemplate + '          </ul></td>' + #13#10;
    listTemplate := listTemplate + '      </tr>' + #13#10;
    listTemplate := listTemplate + '    </tbody>' + #13#10;
    listTemplate := listTemplate + '  </table>' + #13#10;
    listTemplate := listTemplate + '  <form id="' + smallClassName + 'QueryForm" name="' + smallClassName + 'QueryForm" action="' + smallClassName + '.php?act=show" method="get">' + #13#10;
    listTemplate := listTemplate + '    <table class="tb tb2">' + #13#10;
    listTemplate := listTemplate + '      <tbody>' + #13#10;
    listTemplate := listTemplate + '        <tr class="noborder">' + #13#10;
    listTemplate := listTemplate + '          <td class="vtop rowform"  style=''vertical-align:middle;''>' + #13#10;

    //生成查询条件的界面
    memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      smallMemberType := memberType;
      if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
      if memberType = '字符串' then
        listTemplate := listTemplate + '                                ' + memberDataSet.FieldValues['memberComment'] + ': <input type="text" value="<{$' + memberName + '}>" style="width:' + inttostr(memberDataSet.FieldValues['memberLength'] * 10) + 'px" name="' + memberName + '"/>' + #13#10
      else if memberType = '日期型' then
        listTemplate := listTemplate + '                                ' + memberDataSet.FieldValues['memberComment'] + ': <input type="text" value="<{$' + memberName + '}>" style="width:80px" name="name" onclick="setDay(this);" />' + #13#10
      else
      begin
        //复合属性
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
        listTemplate := listTemplate + '                                ' + memberDataSet.FieldValues['memberComment'] + ': <select name="' + memberName + '" >' + #13#10;
        if primaryMember.getMemberIsInteger = 1 then
          listTemplate := listTemplate + '              <option value="0">请选择查询的' + memberDataSet.FieldValues['memberComment'] + '</option>' + #13#10
        else
          listTemplate := listTemplate + '              <option value="">请选择查询的' + memberDataSet.FieldValues['memberComment'] + '</option>' + #13#10;
        listTemplate := listTemplate + '              <{section name=key loop=$' + smallMemberType + 'List}>' + #13#10;
        listTemplate := listTemplate + '              <option value="<{$' + smallMemberType + 'List[key].' + primaryMember.getMemberName + '}>"' + #13#10;
        listTemplate := listTemplate + '              <{if $' + smallMemberType + 'List[key].' + primaryMember.getMemberName + ' == $' + memberName + '}>selected<{/if}>' + #13#10;
        listTemplate := listTemplate + '><{$' + smallMemberType + 'List[key].' + displayMember.getMemberName + '}>' + #13#10;
        listTemplate := listTemplate + '              </option>' + #13#10;
        listTemplate := listTemplate + '              <{/section}>' + #13#10;
        listTemplate := listTemplate + '            </select>' + #13#10;
      end;

      memberDataSet.Next;
    end;
    memberDataSet.Free;

    listTemplate := listTemplate + '            <input type="submit" value="查询" /> ' + #13#10;
    listTemplate := listTemplate + '          </td> ' + #13#10;
    listTemplate := listTemplate + '        </tr>' + #13#10;
    listTemplate := listTemplate + '      </tbody>' + #13#10;
    listTemplate := listTemplate + '    </table>' + #13#10;
    listTemplate := listTemplate + '  </form>' + #13#10#13#10;


    listTemplate := listTemplate + '  <form id="' + smallClassName + 'form" action="' + smallClassName + '.php?act=delall" method="post" name="' + smallClassName + 'form">' + #13#10;
    listTemplate := listTemplate + '  <input type="hidden" name="delid" id="DelId" />' + #13#10;
    listTemplate := listTemplate + '    <table class="tb tb2">' + #13#10;
    listTemplate := listTemplate + '      <tbody>' + #13#10;
    listTemplate := listTemplate + '        <tr class="header">' + #13#10;
    listTemplate := listTemplate + '          <th/>' + #13#10;
    //查询需要在查询界面显示的字段
    memberDataSet := memberDAO.QueryMemberByUIDisplayTrue(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      listTemplate := listTemplate + '          <th>' + memberDataSet.FieldValues['memberComment'] + '</th>' + #13#10;
      memberDataSet.Next;
    end;
    
    listTemplate := listTemplate + '          <th/>' + #13#10;
    listTemplate := listTemplate + '          <th/>' + #13#10;
    listTemplate := listTemplate + '        </tr>' + #13#10;
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    listTemplate := listTemplate + '        <{section name=' + smallClassName + ' loop=$' + smallClassName + 'List}>' + #13#10;
    listTemplate := listTemplate + '        <tr class="hover">' + #13#10;
    listTemplate := listTemplate + '          <td class="td25"><input class="checkbox" type="checkbox" value="<{$' + smallClassName + 'List[' + smallClassName + '].' + primaryMember.getMemberName + '}>" name="delete"/>' + #13#10;
    listTemplate := listTemplate + '          </td>' + #13#10;
    // 每个需要在查询 界面显示字段的值
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType'];
      if memberType = '图片型' then
        listTemplate := listTemplate + '          <td><img width="50px" height="50px" src=''<{$' + smallClassName + 'List[' + smallClassName + '].' + memberName + '}>'' /></td>' + #13#10
      else
        listTemplate := listTemplate + '          <td><{$' + smallClassName + 'List[' + smallClassName + '].' + memberName + '}></td>' + #13#10;
      memberDataSet.Next;
    end;
    memberDataSet.Free;
    listTemplate := listTemplate + '          <td><a class="act" href="' + smallClassName + '.php?act=edit&' + primaryMember.getMemberName + '=<{$' + smallClassName + 'List[' + smallClassName + '].' + primaryMember.getMemberName + '}>">编辑</a> </td>   ' + #13#10;
    listTemplate := listTemplate + '          <td><a class="act" href="' + smallClassName + '.php?act=remove&' + primaryMember.getMemberName + '=<{$' + smallClassName + 'List[' + smallClassName + '].' + primaryMember.getMemberName +  '}>">删除</a> </td>' + #13#10;
    listTemplate := listTemplate + '        </tr>' + #13#10;
    listTemplate := listTemplate + '        <{/section}>' + #13#10;
    listTemplate := listTemplate + '        <tr>' + #13#10;
    listTemplate := listTemplate + '          <td class="td25">全选<input id="CheckAll" class="checkbox" type="checkbox" name="chkall"/></td>' + #13#10;
    listTemplate := listTemplate + '          <td colspan="15"><div class="fixsel">' + #13#10;
    listTemplate := listTemplate + '              <input class="btn" type="submit" id="DelAllOk" value="提交" />' + #13#10;
    listTemplate := listTemplate + '            </div></td>' + #13#10;
    listTemplate := listTemplate + '        </tr>' + #13#10;
    listTemplate := listTemplate + '      </tbody>' + #13#10;
    listTemplate := listTemplate + '    </table>' + #13#10;
    listTemplate := listTemplate + '  </form>' + #13#10;
    listTemplate := listTemplate + '  <{$pages}>' + #13#10;
    listTemplate := listTemplate + '</div>' + #13#10;
    listTemplate := listTemplate + '</body>' + #13#10;
    listTemplate := listTemplate + '</html>' + #13#10;

     //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin\templates\admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/admin/templates/admin/' + smallClassName + '.html';

    TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetFilePath,listTemplate);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');

  end;

end;



{生成编辑对象界面模板文件}
procedure TUIOperate.MakeEditTemplateFile(namespaceName:string;classNameList:TStringList);
var index:integer;
var targetdir,targetFilePath:string;
var editTemplate,memberName,memberType,smallMemberType:string;
var memberDataSet:TDataSet;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    editTemplate := '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">' + #13#10;
    editTemplate := editTemplate + '<html xmlns="http://www.w3.org/1999/xhtml">' + #13#10;
    editTemplate := editTemplate + '<head>' + #13#10;
    editTemplate := editTemplate + '<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />' + #13#10;
    editTemplate := editTemplate + '<title>' + friendName + '管理</title>' + #13#10;
    editTemplate := editTemplate + '<link href="<{$css_root}>images/admincp.css" rel="stylesheet" type="text/css" />' + #13#10;
    editTemplate := editTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/jquery.js"></script>' + #13#10;
    editTemplate := editTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/calendar.js"></script>' + #13#10;
    editTemplate := editTemplate + '<script type="text/javascript" src="<{$web_url}>include/editor/xheditor.js"></script>' + #13#10;
    editTemplate := editTemplate + '<script type="text/javascript">' + #13#10;
    editTemplate := editTemplate + '<!--' + #13#10;
    editTemplate := editTemplate + '$(pageInit);' + #13#10;
    editTemplate := editTemplate + 'function pageInit()' + #13#10;
    editTemplate := editTemplate + '{' + #13#10;
    editTemplate := editTemplate + '	$(''#elm1'').xheditor(true,{tools:''full'',upImgUrl:"<{$web_url}>admin/include/upload.php",upImgExt:"jpg,jpeg,gif,png"});' + #13#10;
    editTemplate := editTemplate + '}' + #13#10;
    editTemplate := editTemplate + 'function OpenDialog(url,txtName)' + #13#10;
    editTemplate := editTemplate + '{' + #13#10;
    editTemplate := editTemplate + '       return window.showModalDialog(url,window, "DialogWidth:500px;DialogHeight:450px;help:no;status:no");' + #13#10;
    editTemplate := editTemplate + '}' + #13#10;
    editTemplate := editTemplate + '	-->' + #13#10;
    editTemplate := editTemplate + '</script>' + #13#10;
    editTemplate := editTemplate + '</head>' + #13#10;
    editTemplate := editTemplate + '<body>' + #13#10;
    editTemplate := editTemplate + '<div id="append_parent"/>' + #13#10;
    editTemplate := editTemplate + '<div id="cpcontainer" class="container">' + #13#10;
    editTemplate := editTemplate + '  <div class="itemtitle">' + #13#10;
    editTemplate := editTemplate + '    <h3>' + friendName + '管理</h3>' + #13#10;
    editTemplate := editTemplate + '    <ul class="tab1">' + #13#10;
    editTemplate := editTemplate + '      <li> <a href="' + smallClassName + '.php?act=show"> <span>' + friendName + '管理</span> </a> </li>' + #13#10;
    editTemplate := editTemplate + '      <li> <a href="' + smallClassName + '.php?act=add"> <span>添加' + friendName + '信息</span> </a> </li>' + #13#10;
    editTemplate := editTemplate + '    </ul>' + #13#10;
    editTemplate := editTemplate + '  </div>' + #13#10;
    editTemplate := editTemplate + '  <form id="form" action="' + smallClassName + '.php?act=editok" method="post" name="form" > ' + #13#10;
    editTemplate := editTemplate + '    <table class="tb tb2">' + #13#10;
    editTemplate := editTemplate + '      <tbody>' + #13#10;

    //处理主键信息
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
    editTemplate := editTemplate + '          <td class="td27">' + primaryMember.getMemberComment + ':</td>' + #13#10;
    editTemplate := editTemplate + '          <td class="vtop rowform"><input class="txt" readOnly type="text" style="width:200px" value="<{$' + smallClassName + '.' + primaryMember.getMemberName + '}>" name="' + smallClassName + '[' + primaryMember.getMemberName + ']"/>          </td>' + #13#10;
    editTemplate := editTemplate + '          <td class="vtop tips2"></td>' + #13#10;
    editTemplate := editTemplate + '        </tr>' + #13#10;

     //生成除主键外其他字段的编辑界面代码
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType']; 
      if memberType = '字符串' then
      begin
        editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
        editTemplate := editTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:' + inttostr(memberDataSet.FieldValues['memberLength'] * 10) + 'px" value="<{$' + smallClassName + '.' + memberName + '}>" name="' + smallClassName + '[' + memberName + ']"/>          </td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        editTemplate := editTemplate + '        </tr>' + #13#10;
      end
      else if (memberType = '整型') or (memberType = '浮点型') then
      begin
        editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
        editTemplate := editTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:60px" value="<{$' + smallClassName + '.' + memberName + '}>" name="' + smallClassName + '[' + memberName + ']"/>          </td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        editTemplate := editTemplate + '        </tr>' + #13#10;
      end
      else if memberType = '图片型' then
      begin
        editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
        editTemplate := editTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop rowform"><input class="txt" type="text" value="<{$' + smallClassName + '.' + memberName + '}>"  id="' + memberName + '" name="' + smallClassName + '[' + memberName + ']"/><input type="button" class="btn" value="选择" onclick="OpenDialog(''open_onepic.php?txtName=' + memberName + ''')"/>  </td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop tips2">在' + friendName + '列表页中显示的图片</td>' + #13#10;
        editTemplate := editTemplate + '        </tr>' + #13#10;
      end
      else if memberType = '日期型' then
      begin
        editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
        editTemplate := editTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:85px" value="<{$' + smallClassName + '.' + memberName + '}>" name="' + smallClassName + '[' + memberName + ']" onclick="setDay(this);" />          </td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        editTemplate := editTemplate + '        </tr>' + #13#10;
      end
      else
      begin
        //复合属性
        smallMemberType := memberType;
        if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
        editTemplate := editTemplate + '        <tr class="noborder">' + #13#10;
        editTemplate := editTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop rowform">' + #13#10;
        editTemplate := editTemplate + '            <select name="' + smallClassName + '[' + memberName + ']">' + #13#10;
        editTemplate := editTemplate + '              <{section name=key loop=$' + smallMemberType + 'List}>' + #13#10;
        editTemplate := editTemplate + '              <option' + #13#10;
        editTemplate := editTemplate + '              value="<{$' + smallMemberType + 'List[key].' + primaryMember.getMemberName + '}>"' + #13#10;
        editTemplate := editTemplate + '                <{if $' + smallMemberType + 'List[key].' + primaryMember.getMemberName + ' == $' + smallClassName + '.' + memberName + '}>selected<{/if}>' + #13#10;
        editTemplate := editTemplate + '><{$' + smallMemberType + 'List[key].' + displayMember.getMemberName + '}>' + #13#10;
        editTemplate := editTemplate + '              </option>' + #13#10;
        editTemplate := editTemplate + '              <{/section}>' + #13#10;
        editTemplate := editTemplate + '            </select>          </td>' + #13#10;
        editTemplate := editTemplate + '          <td class="vtop tips2">' + memberDataSet.FieldValues['memberComment'] + '，选择该' + friendName + '对应的' + memberDataSet.FieldValues['memberComment'] + '信息</td>' + #13#10;
        editTemplate := editTemplate + '        </tr>' + #13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    editTemplate := editTemplate + '        <tr>' + #13#10;
    editTemplate := editTemplate + '             <td class="td27"> </td>' + #13#10;
    editTemplate := editTemplate + '             <td colspan="2" align="left">' + #13#10;
    editTemplate := editTemplate + '             <input class="btn" type="submit" value="确定更新" name="submit"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;' + #13#10;
    editTemplate := editTemplate + '            </td>' + #13#10;
    editTemplate := editTemplate + '        </tr>' + #13#10;

    editTemplate := editTemplate + '      </tbody>' + #13#10;
    editTemplate := editTemplate + '    </table>' + #13#10;
    editTemplate := editTemplate + '  </form>' + #13#10;
    editTemplate := editTemplate + '</div>' + #13#10;
    editTemplate := editTemplate + '</body>' + #13#10;
    editTemplate := editTemplate + '</html>' + #13#10; 

    //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin\templates\admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/admin/templates/admin/' + smallClassName + '_edit.html';

    TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetFilePath,editTemplate);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');

  end;
end;

{生成添加对象界面模板文件}
procedure TUIOperate.MakeAddTemplateFile(namespaceName:string;classNameList:TStringList);
var index:integer;
var targetdir,targetFilePath:string;
var addTemplate,memberName,memberType,smallMemberType:string;
var memberDataSet:TDataSet;
begin
  //遍历所有的类
  for index:=0 to classNameList.Count-1 do
  begin
    //获取到每个类对象的编号
    classId := integer(classNameList.Objects[index]);
    className := classNameList.Strings[index];
    smallClassName := className;
    if (smallClassName[1] >= 'A') and (smallClassName[1] <= 'Z') then Inc(smallClassName[1], 32);
    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    addTemplate := '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">' + #13#10;
    addTemplate := addTemplate + '<html xmlns="http://www.w3.org/1999/xhtml">' + #13#10;
    addTemplate := addTemplate + '<head>' + #13#10;
    addTemplate := addTemplate + '<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />' + #13#10;
    addTemplate := addTemplate + '<title>' + friendName + '添加</title>' + #13#10;
    addTemplate := addTemplate + '<link href="<{$css_root}>images/admincp.css" rel="stylesheet" type="text/css" />' + #13#10;
    addTemplate := addTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/jquery.js"></script>' + #13#10;
    addTemplate := addTemplate + '<script type="text/javascript" src="<{$web_url}>include/js/calendar.js"></script>' + #13#10;
    addTemplate := addTemplate + '<script type="text/javascript" src="<{$web_url}>include/editor/xheditor.js"></script>' + #13#10;
    addTemplate := addTemplate + '<script type="text/javascript">' + #13#10;
    addTemplate := addTemplate + '<!--' + #13#10;
    addTemplate := addTemplate + '$(pageInit);' + #13#10;
    addTemplate := addTemplate + 'function pageInit()' + #13#10;
    addTemplate := addTemplate + '{' + #13#10;
    addTemplate := addTemplate + '	$(''#elm1'').xheditor(true,{tools:''full'',upImgUrl:"<{$web_url}>admin/include/upload.php",upImgExt:"jpg,jpeg,gif,png"});' + #13#10;
    addTemplate := addTemplate + '}' + #13#10;
    addTemplate := addTemplate + '	-->' + #13#10;
    addTemplate := addTemplate + '</script>' + #13#10;
    addTemplate := addTemplate + '</head>' + #13#10;
    addTemplate := addTemplate + '<body>' + #13#10;
    addTemplate := addTemplate + '<div id="append_parent"/>' + #13#10;
    addTemplate := addTemplate + '<div id="cpcontainer" class="container">' + #13#10;
    addTemplate := addTemplate + '  <div class="itemtitle">' + #13#10;
    addTemplate := addTemplate + '    <h3>' + friendName + '</h3>' + #13#10;
    addTemplate := addTemplate + '    <ul class="tab1">' + #13#10;
    addTemplate := addTemplate + '      <li> <a href="' + smallClassName + '.php?act=show"> <span>' + friendName + '列表</span> </a> </li>' + #13#10;
    addTemplate := addTemplate + '      <li class="current"> <a href="' + smallClassName + '.php?act=add"> <span>添加' + friendName + '</span> </a> </li>' + #13#10;
    addTemplate := addTemplate + '    </ul>' + #13#10;
    addTemplate := addTemplate + '  </div>' + #13#10;
    addTemplate := addTemplate + '  <form id="form" action="' + smallClassName + '.php?act=addok" method="post" name="form" enctype="multipart/form-data">' + #13#10;
    addTemplate := addTemplate + '    <table class="tb tb2">' + #13#10;
    addTemplate := addTemplate + '      <tbody> ' + #13#10;

    //当主键是字符串类型的时候需要生成到添加界面
    primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
    if primaryMember.getMemberIsInteger = 0 then
    begin
      addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
      addTemplate := addTemplate + '          <td class="td27">' + primaryMember.getMemberComment + ':</td>' + #13#10;
      addTemplate := addTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:' + inttostr(primaryMember.getMemberLength * 10) + 'px" value="" name="' + smallClassName + '[' + primaryMember.getMemberName + ']"/>          </td>' + #13#10;
      addTemplate := addTemplate + '          <td class="vtop tips2"></td>' + #13#10;
      addTemplate := addTemplate + '        </tr>' + #13#10;
    end;
    //生成除主键外其他字段的添加界面代码
    memberDataSet := memberDAO.QueryMemberExceptPrimaryByClassId(classId);
    memberDataSet.First;
    while not memberDataSet.Eof do
    begin
      memberName := memberDataSet.FieldValues['memberName'];
      memberType := memberDataSet.FieldValues['memberType']; 
      if memberType = '字符串' then
      begin
        addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
        addTemplate := addTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:' + inttostr(memberDataSet.FieldValues['memberLength'] * 10) + 'px" value="" name="' + smallClassName + '[' + memberName + ']"/>          </td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        addTemplate := addTemplate + '        </tr>' + #13#10;
      end
      else if (memberType = '整型') or (memberType = '浮点型') then
      begin
        addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
        addTemplate := addTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:60px" value="" name="' + smallClassName + '[' + memberName + ']"/>          </td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        addTemplate := addTemplate + '        </tr>' + #13#10;
      end
      else if memberType = '图片型' then
      begin
        addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
        addTemplate := addTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop rowform"><input class="txt" type="file" style="width:200px" value="" name="' + memberName + '"/>          </td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop tips2">在' + friendName + '列表页中显示的图片</td>' + #13#10;
        addTemplate := addTemplate + '        </tr>' + #13#10;
      end
      else if memberType = '日期型' then
      begin
        addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
        addTemplate := addTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop rowform"><input class="txt" type="text" style="width:85px" value="" name="' + smallClassName + '[' + memberName + ']" onclick="setDay(this);" />          </td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop tips2"></td>' + #13#10;
        addTemplate := addTemplate + '        </tr>' + #13#10;
      end
      else
      begin
        //复合属性
        smallMemberType := memberType;
        if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
        primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
        displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
        addTemplate := addTemplate + '        <tr class="noborder">' + #13#10;
        addTemplate := addTemplate + '          <td class="td27">' + memberDataSet.FieldValues['memberComment'] + ':</td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop rowform">' + #13#10;
        addTemplate := addTemplate + '            <select name="' + smallClassName + '[' + memberName + ']">' + #13#10;
        addTemplate := addTemplate + '              <{section name=key loop=$' + smallMemberType + 'List}>' + #13#10;
        addTemplate := addTemplate + '              <option' + #13#10;
        addTemplate := addTemplate + '              value="<{$' + smallMemberType + 'List[key].' + primaryMember.getMemberName + '}>"><{$' + smallMemberType + 'List[key].' + displayMember.getMemberName + '}>' + #13#10;
        addTemplate := addTemplate + '              </option>' + #13#10;
        addTemplate := addTemplate + '              <{/section}>' + #13#10;
        addTemplate := addTemplate + '            </select>          </td>' + #13#10;
        addTemplate := addTemplate + '          <td class="vtop tips2">' + memberDataSet.FieldValues['memberComment'] + '，选择该' + friendName + '对应的' + memberDataSet.FieldValues['memberComment'] + '信息</td>' + #13#10;
        addTemplate := addTemplate + '        </tr>' + #13#10;
      end;
      memberDataSet.Next;
    end;
    memberDataSet.Free;

    addTemplate := addTemplate + '        <tr>' + #13#10;
    addTemplate := addTemplate + '             <td class="td27"> </td>' + #13#10;
    addTemplate := addTemplate + '             <td colspan="2" align="left">' + #13#10;
    addTemplate := addTemplate + '             <input class="btn" type="submit" value="确定添加" name="submit"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;' + #13#10;
    addTemplate := addTemplate + '             <input class="btn" type="reset" value="重新填写" name="reset"/>' + #13#10;
    addTemplate := addTemplate + '          </td>' + #13#10;
    addTemplate := addTemplate + '        </tr>' + #13#10;
    addTemplate := addTemplate + '      </tbody>' + #13#10;
    addTemplate := addTemplate + '    </table>' + #13#10;
    addTemplate := addTemplate + '  </form>' + #13#10;
    addTemplate := addTemplate + '</div>' + #13#10;
    addTemplate := addTemplate + '</body>' + #13#10;
    addTemplate := addTemplate + '</html>' + #13#10; 

    //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin\templates\admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/admin/templates/admin/' + smallClassName + '_add.html';

    TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetFilePath,addTemplate);


    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;

end; 



end.
 