unit PHPOperate;

interface

uses Classes,MemberDAO,DB,SysUtils,FileOperate,Member,ClassDAO;

type TPHPOperate = class
  public
    constructor Create();reintroduce;
    {生成PHP业务代码}
    procedure MakePHPFile(namespaceName:string;classNameList: TStringList);
    {生成显示对象列表的代码}
    function MakeShowCode():string;
     {生成添加对象的代码}
    function MakeAddCode():string;
    {生成执行添加对象的代码}
    function MakeAddOkCode():string;
    {生成删除对象的代码}
    function MakeDeleteCode():string;
    {生成批量删除对象的代码}
    function MakeDeleteAllCode():string;
    {生成编辑对象的代码}
    function MakeEditCode():string;
    {生成确认编辑对象的代码}
    function MakeEditOkCode():string;
    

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
constructor TPHPOperate.Create();
begin
  classDAO := TClassDAO.Create;
  memberDAO := TMemberDAO.Create;
  projectId := integer(FormMain.CB_Project.Items.Objects[FormMain.CB_Project.ItemIndex]);
  inherited Create;
end;

{生成确认编辑对象的代码}
function TPHPOperate.MakeEditOkCode():string;
var editOkCode:string;
var memberDataSet:TDataSet;
var memberName:string;
var db_pointer:integer;
begin
  primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
  editOkCode := '/*------------------------------------------------------ */' + #13#10;
  editOkCode := editOkCode + '//-- 确定编辑' + friendName + '信息' + #13#10;
  editOkCode := editOkCode + '/*------------------------------------------------------ */' + #13#10;
  editOkCode := editOkCode + 'if ($_REQUEST[''act''] == ''editok'')' + #13#10;
  editOkCode := editOkCode + '{ ' + #13#10;
  editOkCode := editOkCode + '	/*--  接收表单传来数据  --*/' + #13#10;
  editOkCode := editOkCode + '	$' + smallClassName + ' = $_REQUEST[''' + smallClassName + '''];' + #13#10;
  editOkCode := editOkCode + '	/*--  查询数据表原数据  --*/' + #13#10;
  editOkCode := editOkCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''".$' + smallClassName + '[''' + primaryMember.getMemberName + ''']."''";' + #13#10;
  editOkCode := editOkCode + '	$query = $DB->query($sql); ' + #13#10;
  editOkCode := editOkCode + '	while ($row = $DB->fetch_array($query)) {' + #13#10;
  editOkCode := editOkCode + '		$oldrow = $row;' + #13#10;
  editOkCode := editOkCode + '	}' + #13#10;

  //处理图片字段
  memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    editOkCode := editOkCode + '	if($oldrow[''' + memberName + '''] != "")' + #13#10;
    editOkCode := editOkCode + '	{' + #13#10;
    editOkCode := editOkCode + '		/*--  对图片进行反序列化  --*/' + #13#10;
    editOkCode := editOkCode + '		$oldrow[''' + memberName + '''] = unserialize(stripslashes($oldrow[''' + memberName + ''']));' + #13#10;
    editOkCode := editOkCode + '		/*--  判断图片是否改变  --*/' + #13#10;
    editOkCode := editOkCode + '		if ($' + smallClassName + '[''' + memberName + '''] != $oldrow[''' + memberName + '''][''cover_name'']) {' + #13#10;
    editOkCode := editOkCode + '			$ext = strrchr($' + smallClassName + '[''' + memberName + '''],''.''); //取后缀' + #13#10;
    editOkCode := editOkCode + '			$filepath = substr($' + smallClassName + '[''' + memberName + '''],strrpos($' + smallClassName + '[''' + memberName + '''],''/'')); //取路径' + #13#10;
    editOkCode := editOkCode + '			$filename = strrchr($' + smallClassName + '[''' + memberName + '''],''/''); //取文件名' + #13#10;
    editOkCode := editOkCode + '			/*--  复制图片  --*/' + #13#10;
    editOkCode := editOkCode + '			$fromdir = WEB_ROOT.substr($' + smallClassName + '[''' + memberName + '''],3);' + #13#10;
    editOkCode := editOkCode + '			$todir = WEB_ROOT.substr($oldrow[''' + memberName + '''][''cover_dir''],3).$oldrow[''' + memberName + '''][''cover_name''];' + #13#10;
    editOkCode := editOkCode + '			copy($fromdir,$todir); ' + #13#10;
    editOkCode := editOkCode + '		}' + #13#10;
    editOkCode := editOkCode + '	}' + #13#10;
    editOkCode := editOkCode + '	else' + #13#10;
    editOkCode := editOkCode + '	{' + #13#10;
    editOkCode := editOkCode + '		/*--  判断图片是否改变  --*/' + #13#10;
    editOkCode := editOkCode + '		if ($' + smallClassName + '[''' + memberName + '''] != "")' + #13#10;
    editOkCode := editOkCode + '		{' + #13#10;
    editOkCode := editOkCode + '			$coverpic = array();' + #13#10;
    editOkCode := editOkCode + '			/*--  复制图片  --*/' + #13#10;
    editOkCode := editOkCode + '			$fromdir = WEB_ROOT.substr($' + smallClassName + '[''' + memberName + '''],3); ' + #13#10;
    editOkCode := editOkCode + '			$dir1 = "../attachments/picture/".date(''Y'');' + #13#10;
    editOkCode := editOkCode + '			$dir2 = $dir1.''/''.date(''m'');' + #13#10;
    editOkCode := editOkCode + '			$cover_dir = $dir2."/cover/";' + #13#10;
    editOkCode := editOkCode + '			createdir($dir1);' + #13#10;
    editOkCode := editOkCode + '			createdir($dir2);' + #13#10;
    editOkCode := editOkCode + '			createdir($cover_dir);' + #13#10;
    editOkCode := editOkCode + '			list($usec, $sec) = explode(" ",microtime());' + #13#10;
    editOkCode := editOkCode + '			$ext = pathinfo($fromdir);' + #13#10;
    editOkCode := editOkCode + '			$type = $ext[''extension''];' + #13#10;
    editOkCode := editOkCode + '			$savename = substr($usec,2).''.''.$type;' + #13#10;
    editOkCode := editOkCode + '			$todir = WEB_ROOT.substr($cover_dir,3).$savename;' + #13#10;
    editOkCode := editOkCode + '			$coverpic[''cover_dir''] = $cover_dir;' + #13#10;
    editOkCode := editOkCode + '			$coverpic[''cover_name''] = $savename;' + #13#10;
    editOkCode := editOkCode + '			$sercoverpic = serialize($coverpic);' + #13#10;
    editOkCode := editOkCode + '			copy($fromdir,$todir);' + #13#10;
    editOkCode := editOkCode + '			$sql = "update {$dbprefix}' + smallClassName + ' SET ' + memberName + '=''".$sercoverpic."'' where ' + primaryMember.getMemberName + '=''".$' + smallClassName + '[''' + primaryMember.getMemberName + ''']."''";' + #13#10;
    editOkCode := editOkCode + '			$DB->query($sql);' + #13#10;
    editOkCode := editOkCode + '		}' + #13#10;
    editOkCode := editOkCode + '	}' + #13#10; 
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  editOkCode := editOkCode + '	/*--  更新' + friendName + '基本信息表  --*/' + #13#10;
  editOkCode := editOkCode + '	$sql = "UPDATE {$dbprefix}' + smallClassName + ' SET ";' + #13#10;
  memberDataSet := memberDAO.QueryMemberExceptPrimaryAndPhotoByClassId(classId);
  memberDataSet.First;
  db_pointer := 1;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    if db_pointer < memberDataSet.RecordCount then
      editOkCode := editOkCode + '	$sql = $sql."' + memberName + ' = ''".$' + smallClassName + '[''' + memberName + ''']."'',";' + #13#10
    else
      editOkCode := editOkCode + '	$sql = $sql."' + memberName + ' = ''".$' + smallClassName + '[''' + memberName + ''']."''";' + #13#10;

    memberDataSet.Next;
    db_pointer := db_pointer + 1;
  end;
  memberDataSet.Free;
  
  editOkCode := editOkCode + '	$sql = $sql." WHERE ' + primaryMember.getMemberName + ' = ''".$' + smallClassName + '[''' + primaryMember.getMemberName +  ''']."''";' + #13#10;
  editOkCode := editOkCode + '	$DB->query($sql);' + #13#10;
  editOkCode := editOkCode + '	if ($query) {' + #13#10;
  editOkCode := editOkCode + '		showmsg("' + friendName + '更新成功","' + smallClassName + '.php?act=show");' + #13#10;
  editOkCode := editOkCode + '	} else {' + #13#10;
  editOkCode := editOkCode + '		showmsg("' + friendName + '更新失败");' + #13#10;
  editOkCode := editOkCode + '	}' + #13#10;
  editOkCode := editOkCode + '}' + #13#10; 
  Result := editOkCode;
end;

{生成编辑对象的代码}
function TPHPOperate.MakeEditCode():string;
var editCode:string;
var memberDataSet: TDataSet;
var memberName,memberType,smallMemberType:string;
begin
  primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
  editCode := '/*------------------------------------------------------ */' + #13#10;
  editCode := editCode + '//-- 编辑' + friendName + #13#10;
  editCode := editCode + '/*------------------------------------------------------ */' + #13#10;
  editCode := editCode + 'if ($_REQUEST[''act''] == ''edit'')' + #13#10;
  editCode := editCode + '{' + #13#10;
  editCode := editCode + '	$' + primaryMember.getMemberName + ' = $_REQUEST[''' + primaryMember.getMemberName + '''];' + #13#10;
  editCode := editCode + '	$sql = $query = '''';' + #13#10;
  //遍历所有的复合字段
  memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    editCode := editCode + '	/*--  查询' + memberDataSet.FieldValues['memberComment'] + '信息  --*/' + #13#10;
    editCode := editCode + '	$' + smallMemberType + 'List = '''';' + #13#10;
    editCode := editCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallMemberType + '";' + #13#10;
    editCode := editCode + '	$query = $DB->query($sql);' + #13#10;
    editCode := editCode + '	while ($row = $DB->fetch_array($query)) {' + #13#10;
    editCode := editCode + '		$' + smallMemberType + 'List[] = $row;' + #13#10;
    editCode := editCode + '	}' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  editCode := editCode + '	/*--  查询' + friendName + '基本信息  --*/' + #13#10;
  editCode := editCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''$' + primaryMember.getMemberName + '''";' + #13#10;
  editCode := editCode + '	$query = $DB->query($sql);' + #13#10;
  editCode := editCode + '	$row= $DB->fetch_array($query);' + #13#10;

  //查询所有的图片字段进行反序列化
  memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    editCode := editCode + '	/*--  反序列化  --*/' + #13#10;
    editCode := editCode + '	if ($row[''' + memberName + ''']) {' + #13#10;
    editCode := editCode + '	  $row[''' + memberName + '''] = unserialize($row[''' + memberName + ''']);' + #13#10;
    editCode := editCode + '	  $row[''' + memberName + '''] = $row[''' + memberName + '''][''cover_name''];' + #13#10;
    editCode := editCode + '	}' + #13#10;
    editCode := editCode + '	else' + #13#10;
    editCode := editCode + '	{' + #13#10;
    editCode := editCode + '	  $row[''' + memberName + '''] = '''';' + #13#10;
    editCode := editCode + '	}' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  editCode := editCode + '	$' + smallClassName + ' = $row;' + #13#10;
  editCode := editCode + '	$smarty->assign("css_root", $css_root);' + #13#10;
  editCode := editCode + '	$smarty->assign("web_url", $web_url);' + #13#10;
  editCode := editCode + '	$smarty->assign("' + smallClassName + '",$row);' + #13#10;

  memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    editCode := editCode + '	$smarty->assign("' + smallMemberType + 'List",$' + smallMemberType + 'List);' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;
  editCode := editCode + '	$smarty->display("' + smallClassName + '_edit.html");' + #13#10;
  editCode := editCode + '}' + #13#10;
  Result := editCode; 
end;

{生成批量删除对象的代码}
function TPHPOperate.MakeDeleteAllCode():string;
var deleteAllCode:string;
var memberName: string;
var memberDataSet: TDataSet;
begin
  primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
  deleteAllCode := '/*------------------------------------------------------ */' + #13#10;
  deleteAllCode := deleteAllCode + '//-- 批量删除' + friendName + #13#10;
  deleteAllCode := deleteAllCode + '/*------------------------------------------------------ */' + #13#10;
  deleteAllCode := deleteAllCode + 'if ($_REQUEST[''act''] == ''delall'')' + #13#10;
  deleteAllCode := deleteAllCode + '{' + #13#10;
  deleteAllCode := deleteAllCode + '	$delid = isset($_REQUEST[''delid'']) ? $_REQUEST[''delid''] : '''';' + #13#10;
  deleteAllCode := deleteAllCode + '	$list = array();' + #13#10;
  deleteAllCode := deleteAllCode + '	$list = explode(''/'',$delid);' + #13#10;
  deleteAllCode := deleteAllCode + '	for ($i=0;$i<count($list);$i++) {' + #13#10;
  deleteAllCode := deleteAllCode + '		$sql = $row = $query = '''';' + #13#10;
  deleteAllCode := deleteAllCode + '		$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''".$list[$i]."''";' + #13#10;
  deleteAllCode := deleteAllCode + '		$query = $DB->query($sql);' + #13#10;
  deleteAllCode := deleteAllCode + '		$row = $DB->fetch_array($query); ' + #13#10;
  //如果是图片字段需要删除硬盘上的图片文件
   memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
   memberDataSet.First;
   while not memberDataSet.Eof do
   begin
     memberName := memberDataSet.FieldValues['memberName'];
     deleteAllCode := deleteAllCode + '		/*--  判断' + memberDataSet.FieldValues['memberComment'] + '是否为空  --*/' + #13#10;
     deleteAllCode := deleteAllCode + '		if ($row[''' + memberName + ''']) {' + #13#10;
     deleteAllCode := deleteAllCode + '			$row[''' + memberName + '''] = unserialize($row[''' + memberName + ''']);' + #13#10;
     deleteAllCode := deleteAllCode + '			$filepath = $row[''' + memberName + '''][''cover_dir''];' + #13#10;
     deleteAllCode := deleteAllCode + '			$filename = $row[''' + memberName + '''][''cover_name''];' + #13#10;
     deleteAllCode := deleteAllCode + '			/*--  开始删除  --*/' + #13#10;
     deleteAllCode := deleteAllCode + '			$dir = WEB_ROOT.substr($filepath,3);' + #13#10;
     deleteAllCode := deleteAllCode + '			//打开 images 目录' + #13#10;
     deleteAllCode := deleteAllCode + '			$dirhandle = opendir($dir);' + #13#10;
     deleteAllCode := deleteAllCode + '			/*--  列出 images 目录中的文件  --*/' + #13#10;
     deleteAllCode := deleteAllCode + '			while (($file = readdir($dirhandle)) !== false)' + #13#10;
     deleteAllCode := deleteAllCode + '			{' + #13#10;
     deleteAllCode := deleteAllCode + '				if ($file == $filename) {' + #13#10;
     deleteAllCode := deleteAllCode + '					$file = $dir.$filename;' + #13#10;
     deleteAllCode := deleteAllCode + '					@unlink($file);' + #13#10;
     deleteAllCode := deleteAllCode + '				}' + #13#10;
     deleteAllCode := deleteAllCode + '			}' + #13#10;
     deleteAllCode := deleteAllCode + '			closedir($dirhandle);' + #13#10;
     deleteAllCode := deleteAllCode + '		}' + #13#10;
     memberDataSet.Next;
   end;
   memberDataSet.Free;
  deleteAllCode := deleteAllCode + '		$sql = "DELETE FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''".$list[$i]."''";' + #13#10;
  deleteAllCode := deleteAllCode + '		$query = $DB->query($sql);' + #13#10;
  deleteAllCode := deleteAllCode + '	}' + #13#10;
  deleteAllCode := deleteAllCode + '	showmsg("删除成功","' + smallClassName +  '.php?act=show");' + #13#10;
  deleteAllCode := deleteAllCode + '}' + #13#10; 

  Result := deleteAllCode;
end;


 {生成删除对象的代码}
 function TPHPOperate.MakeDeleteCode():string;
 var deleteCode:string;
 var memberDataSet:TDataSet;
 var memberName:string;
 begin
   deleteCode := '/*------------------------------------------------------ */' + #13#10;
   deleteCode := deleteCode + '//-- 删除' + friendName + #13#10;
   deleteCode := deleteCode + '/*------------------------------------------------------ */' + #13#10;
   deleteCode := deleteCode + 'if ($_REQUEST[''act''] == ''remove'')' + #13#10;
   deleteCode := deleteCode + '{' + #13#10;
   primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
   deleteCode := deleteCode + '	$' + primaryMember.getMemberName + ' = $_REQUEST[''' + primaryMember.getMemberName + '''];' + #13#10;
   deleteCode := deleteCode + '	$sql = $row = $query = '''';' + #13#10;
   deleteCode := deleteCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''".$' + primaryMember.getMemberName + '."''";' + #13#10;
   deleteCode := deleteCode + '	$query = $DB->query($sql);' + #13#10;
   deleteCode := deleteCode + '	$row = $DB->fetch_array($query);' + #13#10;
   //如果是图片字段需要删除硬盘上的图片文件
   memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
   memberDataSet.First;
   while not memberDataSet.Eof do
   begin
     memberName := memberDataSet.FieldValues['memberName'];
     deleteCode := deleteCode + '	/*--  判断' + memberDataSet.FieldValues['memberComment'] + '是否为空  --*/' + #13#10;
     deleteCode := deleteCode + '	if ($row[''' + memberName + ''']) { ' + #13#10;
     deleteCode := deleteCode + '		$row[''' + memberName + '''] = unserialize($row[''' + memberName + ''']);' + #13#10;
     deleteCode := deleteCode + '		$filepath = $row[''' + memberName + '''][''cover_dir'']; ' + #13#10;
     deleteCode := deleteCode + '		$filename = $row[''' + memberName + '''][''cover_name''];' + #13#10;
     deleteCode := deleteCode + '		/*--  开始删除  --*/' + #13#10;
     deleteCode := deleteCode + '		$dir = WEB_ROOT.substr($filepath,3);' + #13#10;
     deleteCode := deleteCode + '		//打开 images 目录' + #13#10;
     deleteCode := deleteCode + '		$dirhandle = opendir($dir);' + #13#10;
     deleteCode := deleteCode + '		/*--  列出 images 目录中的文件  --*/' + #13#10;
     deleteCode := deleteCode + '		while (($file = readdir($dirhandle)) !== false)' + #13#10;
     deleteCode := deleteCode + '		{' + #13#10;
     deleteCode := deleteCode + '		  	if ($file == $filename) {' + #13#10;
     deleteCode := deleteCode + '		  		$file = $dir.$filename;' + #13#10;
     deleteCode := deleteCode + '		  		@unlink($file);' + #13#10;
     deleteCode := deleteCode + '		  	}' + #13#10;
     deleteCode := deleteCode + '		}' + #13#10;
     deleteCode := deleteCode + '		closedir($dirhandle);' + #13#10;
     deleteCode := deleteCode + '	}' + #13#10; 
     memberDataSet.Next;
   end;
   memberDataSet.Free;

   deleteCode := deleteCode + '	$sql = "DELETE FROM {$dbprefix}' + smallClassName + ' WHERE ' + primaryMember.getMemberName + ' = ''".$' + primaryMember.getMemberName + '."''";' + #13#10;
   deleteCode := deleteCode + '	$query = $DB->query($sql); ' + #13#10;
   deleteCode := deleteCode + '	if ($query) {' + #13#10;
   deleteCode := deleteCode + '		showmsg("删除成功","' + smallClassName + '.php?act=show");' + #13#10;
   deleteCode := deleteCode + '	} else {' + #13#10;
   deleteCode := deleteCode + '		showmsg("删除失败","' + smallClassName + '.php?act=show");' + #13#10;
   deleteCode := deleteCode + '	}' + #13#10;
   deleteCode := deleteCode + '}' + #13#10;

   Result := deleteCode;

 end;
 

 {生成执行添加对象的代码}
 function TPHPOperate.MakeAddOkCode():string;
 var addOkCode:string;
 var memberDataSet:TDataSet;
 var memberName,memberType:string;
 var db_index:integer;
 begin
   addOkCode := '/*------------------------------------------------------ */' + #13#10;
   addOkCode := addOkCode + '//-- 提交添加' + friendName + '信息' + #13#10;
   addOkCode := addOkCode + '/*------------------------------------------------------ */' + #13#10;
   addOkCode := addOkCode + 'if ($_REQUEST[''act''] == ''addok'')' + #13#10;
   addOkCode := addOkCode + '{' + #13#10;
   addOkCode := addOkCode + '	require_once( WEB_ROOT."admin/include/admin_upload.class.php");' + #13#10;
   addOkCode := addOkCode + '	require_once( WEB_ROOT."admin/include/admin_miniature.class.php");' + #13#10;
   addOkCode := addOkCode + '	$coverpic = array();' + #13#10;
   addOkCode := addOkCode + '	$' + smallClassName + ' = $_REQUEST[''' + smallClassName + '''];' + #13#10;
   addOkCode := addOkCode + '	$sql = $query = $sercontent = '''';' + #13#10;
   //查询图片字段
   memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
   memberDataSet.First;
   while not memberDataSet.Eof do
   begin
     memberName := memberDataSet.FieldValues['memberName'];
     addOkCode := addOkCode + '	$sercoverpic_' + memberName + ' = '''';' + #13#10;
     addOkCode := addOkCode + '	if ($_FILES[''' + memberName + '''][''name''] != ''''){' + #13#10;
     addOkCode := addOkCode + '		/*--  实例化上传类  --*/' + #13#10;
     addOkCode := addOkCode + '		$file = $_FILES[''' + memberName + '''];' + #13#10;
     addOkCode := addOkCode + '		$upload_path = ''../attachments/picture'';' + #13#10;
     addOkCode := addOkCode + '		$allow_type = array(''jpg'',''bmp'',''png'',''gif'',''jpeg'');' + #13#10;
     addOkCode := addOkCode + '		$max_size=2048000;' + #13#10#13#10;
     addOkCode := addOkCode + '		$upload = new upFiles($file, $upload_path, $max_size, $allow_type);' + #13#10;
     addOkCode := addOkCode + '		$upload->upload();' + #13#10;
     addOkCode := addOkCode + '		$pic = $upload->getSaveFileInfo();' + #13#10#13#10;
     addOkCode := addOkCode + '		/*--  缩略图  --*/' + #13#10;
     addOkCode := addOkCode + '		$m=new Miniature();' + #13#10;
     addOkCode := addOkCode + '		$str_file = WEB_ROOT.substr($pic[''file''],2);' + #13#10;
     addOkCode := addOkCode + '		$m->ReadImage($str_file);' + #13#10;
     addOkCode := addOkCode + '		$m->ResizeImage(200,130);//智能缩小' + #13#10;
     addOkCode := addOkCode + '		$m->ImageType=4;//保存成jpg格式' + #13#10;
     addOkCode := addOkCode + '		$cover_name=$pic[''basename''];' + #13#10;
     addOkCode := addOkCode + '		$m->SaveImage($pic[''cover_dir''],$cover_name);' + #13#10#13#10;
     addOkCode := addOkCode + '		$coverpic[''cover_dir''] = $pic[''cover_dir''];' + #13#10;
     addOkCode := addOkCode + '		$coverpic[''cover_name''] = $cover_name.''.jpg'';' + #13#10;
     addOkCode := addOkCode + '		$m->DestroyImage();//销毁图片' + #13#10;
     addOkCode := addOkCode + '	}' + #13#10;
     addOkCode := addOkCode + '	if(count($coverpic) > 0)' + #13#10;
     addOkCode := addOkCode + '		$sercoverpic_' + memberName + ' = serialize($coverpic);' + #13#10;
     memberDataSet.Next;
   end;
   memberDataSet.Free;

   addOkCode := addOkCode + '	/*--  写入' + friendName + '信息表  --*/' + #13#10;
   addOkCode := addOkCode + '	$sql = "INSERT INTO {$dbprefix}' + smallClassName + ' (';
   memberDataSet := memberDAO.QueryMemberByClassId(classId);
   memberDataSet.First;
   db_index := 1;
   while not memberDataSet.Eof do
   begin
     memberName := memberDataSet.FieldValues['memberName'];
     if db_index < memberDataSet.RecordCount then
       addOkCode := addOkCode + memberName + ','
     else
       addOkCode := addOkCode + memberName;
     memberDataSet.Next;
     db_index := db_index + 1;
   end;
   addOkCode := addOkCode + ') VALUE (";' + #13#10;
   memberDataSet.First;
   db_index := 1;
   while not memberDataSet.Eof do
   begin
     memberName := memberDataSet.FieldValues['memberName'];
     memberType := memberDataSet.FieldValues['memberType'];
     if db_index < memberDataSet.RecordCount then
       if memberType = '图片型' then
         addOkCode := addOkCode + '	$sql = $sql."''".$sercoverpic_' + memberName + '."'',";' + #13#10
       else
         addOkCode := addOkCode + '	$sql = $sql."''".$' + smallClassName + '[''' + memberName + ''']."'',";' + #13#10
     else
       if memberType = '图片型' then
         addOkCode := addOkCode + '	$sql = $sql."''".$sercoverpic_' + memberName + '."'')";' + #13#10
       else
         addOkCode := addOkCode + '	$sql = $sql."''".$' + smallClassName + '[''' + memberName + ''']."'')";' + #13#10;
     memberDataSet.Next;
     db_index := db_index + 1;
   end;
   memberDataSet.Free;
   addOkCode := addOkCode + '	$query = $DB->query($sql);' + #13#10;
   addOkCode := addOkCode + '	if ($query) {' + #13#10;
   addOkCode := addOkCode + '		showmsg("' + friendName + '添加成功","' + smallClassName + '.php?act=show");' + #13#10;
   addOkCode := addOkCode + '	}' + #13#10;
   addOkCode := addOkCode + '}' + #13#10;
   Result := addOkCode;
 end;


{生成添加对象的代码}
function TPHPOperate.MakeAddCode():string;
var addCode:string;
var memberDataSet:TDataSet;
var memberName,memberType,smallMemberType:string;
begin
  addCode := '/*------------------------------------------------------ */' + #13#10;
  addCode := addCode + '//-- 添加' + friendName + #13#10;
  addCode := addCode + '/*------------------------------------------------------ */' + #13#10;
  addCode := addCode + 'if ($_REQUEST[''act''] == ''add'')' + #13#10;
  addCode := addCode + '{' + #13#10;
  //处理复合属性字段
  memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
    displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
    addCode := addCode + '	$sql = "SELECT ' + primaryMember.getMemberName + ',' + displayMember.getMemberName + ' FROM {$dbprefix}' + smallMemberType + '";' + #13#10;
    addCode := addCode + '	$query = $DB->query($sql);' + #13#10;
    addCode := addCode + '	while ($row = $DB->fetch_array($query)) {' + #13#10;
    addCode := addCode + '		$' + smallMemberType + 'List[] = $row;' + #13#10;
    addCode := addCode + '	}' + #13#10;
    addCode := addCode + '	$smarty->assign("' + smallMemberType + 'List",$' + smallMemberType + 'List);' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  addCode := addCode + '	$smarty->assign("css_root", $css_root);' + #13#10;
  addCode := addCode + '	$smarty->assign("web_url", $web_url);' + #13#10;
  addCode := addCode + '	$smarty->display("' + smallClassName + '_add.html");' + #13#10;
  addCode := addCode + '}' + #13#10;
  
  Result := addCode;
end;



{生成显示对象列表的代码}
function TPHPOperate.MakeShowCode():string;
var showCode:string;
var memberDataSet:TDataSet;
var memberName,memberType,smallMemberType:string;
begin
  showCode := '/*------------------------------------------------------ */' + #13#10;
  showCode := showCode + '//-- 显示' + friendName + '列表' + #13#10;
  showCode := showCode + '/*------------------------------------------------------ */' + #13#10;
  showCode := showCode + 'if ($_REQUEST[''act''] == ''show'')' + #13#10;
  showCode := showCode + '{' + #13#10;
  showCode := showCode + '	$sql = $query = $' + smallClassName + 'List = $pages = '''';' + #13#10;
  memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
  if memberDataSet.RecordCount > 0 then
    showCode := showCode + '	//获取查询的关键字' + #13#10;
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    showCode := showCode + '	$' + memberName + ' = "";' + #13#10;
    showCode := showCode + '	$' + memberName + ' = $_GET[''' + memberName + '''];' + #13#10;
    if (memberType = '字符串') or (memberType = '日期型') then
    else
    begin
      //复合属性
      primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
      displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
      if primaryMember.getMemberIsInteger = 1 then
        showCode := showCode + '	if($' + memberName + ' == "") $' + memberName + ' = 0;' + #13#10;
      showCode := showCode + '	/*--  查询复合查询字段信息  --*/' + #13#10;
      showCode := showCode + '	$sql = "SELECT ' + primaryMember.getMemberName + ',' + displayMember.getMemberName + ' FROM {$dbprefix}' + smallMemberType + '";' + #13#10;
      showCode := showCode + '	$query = $DB->query($sql);' + #13#10;
      showCode := showCode + '	while ($row = $DB->fetch_array($query)) {' + #13#10;
      showCode := showCode + '		$' + smallMemberType + 'List[] = $row;' + #13#10;
      showCode := showCode + '	}' + #13#10;
    end;
    memberDataSet.Next;
  end;

  showCode := showCode + #13#10 + '	/*--  处理分页数据  --*/' + #13#10;
  showCode := showCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' where 1=1";' + #13#10;

  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    if (memberType = '字符串') or (memberType = '日期型') then
    begin
      showCode := showCode + '	if($' + memberName + ' != "")' + #13#10;
      showCode := showCode + '		$sql .= " and ' + memberName + ' like ''%".$' + memberName + '."%''";' + #13#10;
    end
    else
    begin
      //复合属性
      primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
      displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
      if primaryMember.getMemberIsInteger = 1 then
        showCode := showCode + '	if($' + memberName + ' != 0)' + #13#10
      else
        showCode := showCode + '	if($' + memberName + ' != "")' + #13#10;
      showCode := showCode + '		$sql .= " and ' + memberName + '=''".$' + memberName + '."''";' + #13#10;
    end;
    memberDataSet.Next;
  end;

  showCode := showCode + #13#10 + '	$query = $DB->query($sql); ' + #13#10;
  showCode := showCode + '	$allnum = $DB->num_rows($query);' + #13#10;
  showCode := showCode + '	$perpage = 5;' + #13#10;
  showCode := showCode + '	$curpage = isset($_GET[''page'']) ? intval($_GET[''page'']) : 1;' + #13#10;
  showCode := showCode + '	$php_self = "' + smallClassName + '.php?ack=show';
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    showCode := showCode + '&' + memberName + '=".$' + memberName + '."';
    memberDataSet.Next;
  end;

  showCode := showCode + '&operation=query";' + #13#10#13#10;

  showCode := showCode + '	/*--  创建分页  --*/' + #13#10;
  showCode := showCode + '	$pages = multi($allnum, $perpage, $curpage, $php_self, 10);' + #13#10;
  showCode := showCode + '	if (($curpage-1) >= 0) {' + #13#10;
  showCode := showCode + '		$step = $curpage-1;' + #13#10;
  showCode := showCode + '	} else {' + #13#10;
  showCode := showCode + '		$step = 0;' + #13#10;
  showCode := showCode + '	}' + #13#10;
  showCode := showCode + '	$startpage = $perpage * $step;' + #13#10;
  showCode := showCode + '	$sql = "SELECT * FROM {$dbprefix}' + smallClassName + ' where 1=1";' + #13#10;

  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    if (memberType = '字符串') or (memberType = '日期型') then
    begin
      showCode := showCode + '	if($' + memberName + ' != "")' + #13#10;
      showCode := showCode + '		$sql .= " and ' + memberName + ' like ''%".$' + memberName + '."%''";' + #13#10;
    end
    else
    begin
      //复合属性
      primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
      displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
      if primaryMember.getMemberIsInteger = 1 then
        showCode := showCode + '	if($' + memberName + ' != 0)' + #13#10
      else
        showCode := showCode + '	if($' + memberName + ' != "")' + #13#10;
      showCode := showCode + '		$sql .= " and ' + memberName + '=''".$' + memberName + '."''";' + #13#10;
    end;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  primaryMember := memberDAO.GetPrimaryMemberByClassId(classId);
  showCode := showCode + '	$sql .= " order by ' +  primaryMember.getMemberName + ' DESC LIMIT $startpage,$perpage";' + #13#10#13#10;

  showCode := showCode + '	$query = $DB->query($sql);' + #13#10;
  showCode := showCode + '	while ($row = $DB->fetch_array($query))' + #13#10;
  showCode := showCode + '	{' + #13#10;

  //处理图片字段
  memberDataSet := memberDAO.QueryPhotoMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    showCode := showCode + '		if ($row[''' + memberName + ''']) {' + #13#10;
    showCode := showCode + '			$row[''' + memberName + '''] = unserialize($row[''' + memberName + ''']);' + #13#10;
    showCode := showCode + '			$row[''' + memberName + '''] = $web_url.substr($row[''' + memberName + '''][''cover_dir''],3).$row[''' + memberName + '''][''cover_name''];' + #13#10;
    showCode := showCode + '		}' + #13#10;
    showCode := showCode + '		else' + #13#10;
    showCode := showCode + '		{' + #13#10;
    showCode := showCode + '			$row[''' + memberName + '''] = $web_url."/attachments/picture/NoImage.jpg";' + #13#10;
    showCode := showCode + '		}' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  //处理复合字段
  memberDataSet := memberDAO.QueryComplexMemberByClassId(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    primaryMember := memberDAO.GetPrimaryMemberByClassName(projectId,memberType);
    displayMember := memberDAO.GetDisplayMemberByClassName(projectId,memberType);
    showCode := showCode + '		$sql = "select * from  {$dbprefix}' + smallMemberType + ' where ' + primaryMember.getMemberName + '=''".$row["' + memberName + '"]."''";' + #13#10;
    showCode := showCode + '		$query_' + smallMemberType + ' = $DB->query($sql);' + #13#10;
    showCode := showCode + '		$row_' + smallMemberType + ' = $DB->fetch_array($query_' + smallMemberType + ');' + #13#10;
    showCode := showCode + '		$row[''' + memberName + '''] = $row_' + smallMemberType + '[''' + displayMember.getMemberName + '''];' + #13#10;
    memberDataSet.Next;
  end;
  memberDataSet.Free;

  showCode := showCode + '		$' + smallClassName + 'List[] = $row;' + #13#10;

  showCode := showCode + '	}' + #13#10#13#10;
  showCode := showCode + '	$smarty->assign("css_root", $css_root);' + #13#10;
  showCode := showCode + '	$smarty->assign("web_url",$web_url);' + #13#10;
  showCode := showCode + '	$smarty->assign("' + smallClassName + 'List", $' + smallClassName + 'List);' + #13#10;
  showCode := showCode + '	$smarty->assign("pages", $pages); ' + #13#10;

  memberDataSet := memberDAO.QueryMemberByQueryFlagTrue(classId);
  memberDataSet.First;
  while not memberDataSet.Eof do
  begin
    memberName := memberDataSet.FieldValues['memberName'];
    memberType := memberDataSet.FieldValues['memberType'];
    smallMemberType := memberType;
    if (smallMemberType[1] >= 'A') and (smallMemberType[1] <= 'Z') then Inc(smallMemberType[1], 32);
    if (memberType = '字符串') or (memberType = '日期型') then
      showCode := showCode + '	$smarty->assign("' + memberName + '",$' + memberName + ');' + #13#10
    else
    begin
      //复合属性
      showCode := showCode + '	$smarty->assign("' + memberName + '",$' + memberName + ');' + #13#10;
      showCode := showCode + '	$smarty->assign("' + smallMemberType + 'List",$' + smallMemberType + 'List);' + #13#10;
    end;
    memberDataSet.Next;
  end;
  memberDataSet.Free;
  showCode := showCode + '	$smarty->display("' + smallClassName + '.html");' + #13#10;
  showCode := showCode + '}' + #13#10;
  Result := showCode;
end;

{生成php代码}
procedure TPHPOperate.MakePHPFile(namespaceName:string;classNameList: TStringList);
var phpString:string;
var index: integer;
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

    friendName := classDAO.GetFriendNameById(classId); //类中文友好名称

    phpString := '<?php' + #13#10;
    phpString := phpString + '/**' + #13#10;
    phpString := phpString + '* FILE_NAME : ' + smallClassName + '.php' + #13#10;
    phpString := phpString + '* @copyright Copyright (c) www.shuangyulin.com' + #13#10;
    phpString := phpString + '* @author 双鱼林设计' + #13#10;
    phpString := phpString + '* @package ' + friendName + '管理' + #13#10;
    phpString := phpString + '* @subpackage' + #13#10;
    phpString := phpString + '* @version 1.0' + #13#10;
    phpString := phpString + '* 作者QQ: 287307421或254540457' + #13#10;
    phpString := phpString + '*/' + #13#10#13#10;

    phpString := phpString + 'define(''IN_WEB'', TRUE);' + #13#10#13#10;

    phpString := phpString + 'require_once( str_replace(''\\'', ''/'', dirname(__FILE__)). ''/include/global.php'');' + #13#10#13#10;

    phpString := phpString + '/* act操作项的初始化 */' + #13#10;
    phpString := phpString + 'if (empty($_REQUEST[''act''])) {' + #13#10;
    phpString := phpString + '    $_REQUEST[''act''] = ''show'';' + #13#10;
    phpString := phpString + '} else {' + #13#10;
    phpString := phpString + '    $_REQUEST[''act''] = trim($_REQUEST[''act'']);' + #13#10;
    phpString := phpString + '}' + #13#10#13#10;

    //生成显示对象列表的代码
    phpString := phpString + self.MakeShowCode + #13#10;
    //生成添加对象的代码
    phpString := phpString + self.MakeAddCode + #13#10;
    //生成执行添加对象的代码
    phpString := phpString + self.MakeAddOkCode + #13#10;
    {生成删除对象的代码}
    phpString := phpString + self.MakeDeleteCode + #13#10;
    {生成批量删除对象的代码}
    phpString := phpString + self.MakeDeleteAllCode + #13#10;
    {生成编辑对象的代码}
    phpString := phpString + self.MakeEditCode() + #13#10;
    {生成确认编辑对象的代码}
    phpString := phpString + self.MakeEditOkCode() + #13#10;

    //生成目标文件
    targetdir :=  ExtractFileDir(ParamStr(0)) + '\projects\' + FormMain.CB_Project.Text + '\admin';
    targetFilePath := 'projects/' + FormMain.CB_Project.Text + '/admin/' + smallClassName + '.php';

    TFileOperate.WriteFileContentStringWithUtf8(targetdir,targetFilePath,phpString);

    FormMain.Memo_State.Lines.Add(targetFilePath + '生成完毕!');
  end;
end;

end.
 