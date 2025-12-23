<?php
/**
* FILE_NAME : download.php
*
* @copyright Copyright (c) 2012-2013 www.shuangyulin.com
* @author 双鱼林
* @package 下载分类管理
* @subpackage
* @version QQ287307421或254540457
*/

define('IN_WEB', TRUE);

require_once( str_replace('\\', '/', dirname(__FILE__)). '/include/global.php');

/* act操作项的初始化 */
if (empty($_REQUEST['act'])) {
    $_REQUEST['act'] = 'show';
} else {
    $_REQUEST['act'] = trim($_REQUEST['act']);
}

/*------------------------------------------------------ */
//-- 显示分类
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'show')
{
	$cates = tree("downcategories",0);
	
	$smarty->assign("cates",$cates);
	$smarty->assign("css_root",$css_root);
	 
	$smarty->display("download_cate.html");
}

/*------------------------------------------------------ */
//-- 删除分类
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'remove')
{
	$id = $_REQUEST['pid'];
	
	delcate("downcategories",$id);
	
	showmsg("分类删除成功","download_cate.php");
}

/*------------------------------------------------------ */
//-- 增加分类
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'add')
{
	$id = $_REQUEST['pid'];
	
	$smarty->assign("pid",$id);
	$smarty->assign("css_root",$css_root);
	 
	$smarty->display("download_cate_add.html");
}

/*------------------------------------------------------ */
//-- 增加分类成功
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'addok')
{
	$cate = $_REQUEST['cate'];
	
	$sql = $query = '';
	$sql = "INSERT INTO {$dbprefix}downcategories (catid,parentid,name,note,template,displayorder) VALUE ('','".$cate['pid']."','".$cate['name']."','".$cate['note']."','".$cate['template']."','".$cate['displayorder']."')";
	$query = $DB->query($sql);
	
	if ($query) {
		showmsg("分类删除成功","download_cate.php");
	} else {
		showmsg("分类删除失败！");
	}
}

/*------------------------------------------------------ */
//-- 编辑分类
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'edit')
{
	$catid = $_REQUEST['pid'];
	$cate = array();
	
	/*--  查询数据  --*/
	$sql = '';
	$sql = "SELECT * FROM {$dbprefix}downcategories WHERE catid = $catid";
	$cate = $DB->fetch_one_array($sql);	
	
	$smarty->assign("css_root",$css_root);
	
	$smarty->assign("catid",$catid);
	$smarty->assign("cate_name",$cate['name']);
	$smarty->assign("cate_parentid",$cate['parentid']);
	$smarty->assign("cate_template",$cate['template']);
	$smarty->assign("cate_note",$cate['note']);
	$smarty->assign("cate_displayorder",$cate['displayorder']);
	 
	$smarty->display("download_cate_edit.html");
}

/*------------------------------------------------------ */
//-- 编辑分类成功
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'editok')
{
	$cate = $_REQUEST['cate'];
	
	$sql = '';
	$sql = "UPDATE {$dbprefix}downcategories SET parentid = '".$cate['pid']."', name = '".$cate['name']."', template = '".$cate['template']."', note = '".$cate['note']."', displayorder = '".$cate['displayorder']."' WHERE catid = ".$cate['catid'];
	$query = $DB->query($sql);
	
	if ($query) {
		showmsg("分类删除成功","download_cate.php");
	} else {
		showmsg("分类删除失败！");
	}
}
?>