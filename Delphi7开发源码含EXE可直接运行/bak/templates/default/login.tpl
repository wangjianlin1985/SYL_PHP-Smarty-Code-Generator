<!--=========主体内容部分===========-->
<!--主题内容开始-->

<div id="main">
<div class="ucenter">
  <div class="r_navigation">
    <div class="r_n_pic"></div>
    您现在的位置：<a href="<{$siteurl}>"><{$sitename}> </a>&gt;&gt;<a href="<{$pageurl}>" > <{$pagename}></a> </div>
 <!-- 用户中心 -->
      <form action="user.php?act=loginok" method="post" onsubmit="return checkform();">
        <fieldset>
        <legend>用户登录</legend>
        <div>
          <label for="username">用户名</label>
          <input type="text" name="username" size="18" maxlength="30" />
          <br />
        </div>
        <div>
          <label for="password">密码</label>
          <input type="password" name="password" size="18" maxlength="15" />
          <br />
        </div>
        <div>
          <label for="login_code">验证码</label>
          <input type="text" name="login_code" class="login_code" size="18" maxlength="4" /><img src="<{$web_url}>code.php" width="68" height="20" border="1" onclick="this.src+='?'+Math.floor(Math.random()*10);" title="点击换一个" style="cursor: pointer;" />
          <br />
        </div>
        <div >
          
          <label></label><input type="submit" class="buttom" value="登录" />
        </div>
        </fieldset>
      </form>
  </div>
</div>


