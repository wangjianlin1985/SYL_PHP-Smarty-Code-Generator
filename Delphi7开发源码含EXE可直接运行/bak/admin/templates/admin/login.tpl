<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link rel="stylesheet" href="<{$css_root}>images/admincp.css" type="text/css" media="all" >
<title>管理登录</title>
</head>
<body>
<table class="logintb">
  <tbody>
    <tr>
      <td class="login"><h1>管理员后台控制中心</h1>
        <p>该系统是一个采用 PHP 和 MySQL 数据库构建小型企业管理系统</p></td>
      <td><form method="post" name="login" id="loginform" action="privilege.php">
          <input type="hidden" name="act" value="signin" />
          <p class="logintitle">用户名: </p>
          <p class="loginform">
            <input name="username" tabindex="1" class="txt" type="text">
          </p>
          <p class="logintitle">密　码:</p>
          <p class="loginform">
            <input name="password" tabindex="1" class="txt" type="password">
          </p>
          <p class="logintitle">验证码:</p>
          <p class="loginform">
            <input name="login_code" tabindex="1" class="login_code" type="text">
            <img src="<{$web_url}>code.php" width="74" height="20" border="1" onclick= this.src="<{$web_url}>code.php?cd="+Math.random() style="cursor: pointer;" title="看不清？点击更换另一个验证码。" /> </p>
          <p class="loginnofloat">
            <input name="submit" value="提交" tabindex="3" class="btn" type="submit">
          </p>
        </form></td>
    </tr>
    <tr>
      <td colspan="2" class="footer"><div class="copyright">
          <p>shuangyulin Design </p>
          <p>Copyright &copy; 2012 - 2013 www.shuangyulin.com</p>
        </div></td>
    </tr>
  </tbody>
</table>
</body>
</html>
