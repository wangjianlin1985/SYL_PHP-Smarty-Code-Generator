<?php
/**
* FILE_NAME : index.php
*
* @copyright Copyright (c) www.shuangyulin.com
* @author shuangyulin Design
* @package 后台主页面
* @subpackage
* @version QQ:287307421 或 254540457
*/
define('IN_WEB', true);
 

require(dirname(__FILE__) . '/include/global.php');

/*------------------------------------------------------ */
//-- 框架
/*------------------------------------------------------ */
if ($_REQUEST['act'] == '')
{
	$smarty->assign("css_root",$css_root);
    $smarty->display('fream.tpl');
}

/*------------------------------------------------------ */
//-- 右边主体部分
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'main')
{
	$smarty->assign('css_root',$css_root);
    $smarty->display('main.html');
}

/*------------------------------------------------------ */
//-- 右边主体部分
/*------------------------------------------------------ */
if ($_REQUEST['act'] == 'faceset')
{
	$smarty->assign('css_root',$css_root);
    $smarty->display('faceset.html');
}
?>