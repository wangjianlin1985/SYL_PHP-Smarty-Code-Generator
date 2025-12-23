  <!--=========主体内容部分===========-->
  <div id="main">
    <div class="right">
      <!-- 网站位置导航信息开始 -->
      <div class="r_navigation">
        <div class="r_n_pic"></div>
        您现在的位置：<a href="<{if $parcateurl eq ''}><{$siteurl}><{else}><{$parcateurl}><{/if}>">
        <{if $parcatename eq ''}><{$sitename}><{else}><{$parcatename}><{/if}></a>&gt;&gt;<a href="<{$oneselfurl}>" target="_self"><{$oneselfname}></a></div>
      <!-- 网站位置导航信息结束 -->
      <!-- 右侧一列开始 -->
      <div class="piclist">
      
      <ul>
      <{section name=list loop=$piclist}>
        <li>
          <div class="pic_thumb"><a href="<{$piclist[list].url}>" target="_blank"><img src="<{$piclist[list].thumb_name}>" border="0" width="200" height="130"></a></div>
          <div class="pic_thumb_title"></div>
        </li>
        <{/section}>
        </ul>
      </div>
       <div class="p_more"></div>
      
      <{$pages}>
      <!-- 右侧一列结束 -->
    </div>
    <div class="left">
      <dl>
        <dt>最新图片</dt>
        <dd>
          <ul>
          <{section name=list loop=$newpic}>
            <li><a href="<{$newpic[list].sysurl}>"><{$newpic[list].title}></a></li>
          <{/section}>
          </ul>
        </dd>
      </dl>
    </div>
    <div class="clearbox"></div>
  </div>
  <!--=========页脚部分===========-->
 