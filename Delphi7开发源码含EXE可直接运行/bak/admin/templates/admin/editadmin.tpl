<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>修改密码</title>
<link href="<{$css_root}>images/admincp.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id="append_parent"/>
<div id="cpcontainer" class="container">
  <div class="itemtitle">
    <h3>修改管理员密码</h3>
  </div>


    <form id="form" action="privilege.php?act=update" method="post" name="form">
    <input type="hidden" value="1" name="id" />
        <table class="tb tb2">
      <tbody>
        <tr>
          <td class="td27" colspan="2">旧密码:</td>
        </tr>
        <tr class="noborder">
          <td class="vtop rowform"><input class="txt" type="password" value="" name="admin[old_password]"/>          </td>
          <td class="vtop tips2">请输入旧密码</td>
        </tr>
        
        <tr>
          <td class="td27" colspan="2">新密码:</td>
        </tr>
        <tr class="noborder">
          <td class="vtop rowform"><input class="txt" type="password" value="" name="admin[password]"/>          </td>
          <td class="vtop tips2">请填写新密码</td>
        </tr>
        
        <tr>
          <td class="td27" colspan="2">确认密码:</td>
        </tr>
        <tr class="noborder">
          <td class="vtop rowform"><input class="txt" type="password" value="" name="admin[password2]"/>          </td>
          <td class="vtop tips2">再次确认密码</td>
        </tr>
        
        <tr>
          <td colspan="2"><input class="btn" type="submit" value="提交" name="submit"/>          </td>
        </tr>
      </tbody>
    </table>
  </form>

</div>
</body>
</html>