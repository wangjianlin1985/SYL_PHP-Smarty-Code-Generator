-- phpMyAdmin SQL Dump
-- version 3.0.1.1
-- http://www.phpmyadmin.net
--
-- 服务器版本: 5.1.29
-- PHP 版本: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixadmin`
--

$sqlString

CREATE TABLE IF NOT EXISTS `$dbprefixadmin` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '管理员id',
  `adminname` char(15) NOT NULL COMMENT '管理员名称',
  `password` char(32) NOT NULL COMMENT '管理员密码',
  `ip` char(15) NOT NULL COMMENT '管理员登录ip',
  `lastlogin` int(10) NOT NULL DEFAULT '0' COMMENT '管理员最后登录时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='消息表' AUTO_INCREMENT=2 ;

--
-- 导出表中的数据 `$dbprefixadmin`
--

INSERT INTO `$dbprefixadmin` (`id`, `adminname`, `password`, `ip`, `lastlogin`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', 'Array', 1360756379);

-- --------------------------------------------------------

--
-- 表的结构 `$$dbprefixannouncements`
--

CREATE TABLE IF NOT EXISTS `$dbprefixannouncements` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT '告公id',
  `title` varchar(30) NOT NULL COMMENT '公告标题',
  `message` text NOT NULL COMMENT '公告内容',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '类分显示顺序',
  `postdate` int(10) NOT NULL DEFAULT '0' COMMENT '聘招发布时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='公告表' AUTO_INCREMENT=4 ;

--
-- 导出表中的数据 `$dbprefixannouncements`
--

INSERT INTO `$dbprefixannouncements` (`id`, `title`, `message`, `displayorder`, `postdate`) VALUES
(1, '网站顺利开通', '聚合家具网站正式开通，有意见的请留言，谢谢大家的关心。sa', 0, 1353048544),
(2, '企业效益', '10月份当月，我国外贸进出口总值1975.4亿美元，同比下降10.7%，出口值连续4个月超千亿美元。其中出口值1107.6亿美元，同比下降13.8%；进口867.8亿美元，同比下降6.4%。在出口商品中，我国主要劳动密集型产品出口同比降幅均小于同期总体出口降幅20.5%的水平。', 0, 1353048609),
(3, '红木家具博览会', '第五届中国（乐从）红木家具艺术博览会于2012年10月22-26日在广东省佛山市顺德区顺联家具城北区举办，博览会对参展产品进行了评选。', 0, 1353048645);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixarticlecategories`
--

CREATE TABLE IF NOT EXISTS `$dbprefixarticlecategories` (
  `catid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parentid` smallint(6) NOT NULL DEFAULT '0' COMMENT '上一级分类id',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `note` text NOT NULL COMMENT '分类说明',
  `covertemplate` varchar(80) NOT NULL COMMENT '封面模板',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `url` varchar(200) NOT NULL COMMENT '跳转链接',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`catid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='文章分类表' AUTO_INCREMENT=3 ;

--
-- 导出表中的数据 `$dbprefixarticlecategories`
--

INSERT INTO `$dbprefixarticlecategories` (`catid`, `parentid`, `name`, `note`, `covertemplate`, `template`, `url`, `displayorder`) VALUES
(1, 0, '新闻中心', '', '', '', '', 1),
(2, 0, '娱乐新闻', '', '', '', '', 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixarticlecontent`
--

CREATE TABLE IF NOT EXISTS `$dbprefixarticlecontent` (
  `id` mediumint(8) NOT NULL AUTO_INCREMENT COMMENT '信息id',
  `aid` smallint(6) NOT NULL COMMENT '信息id',
  `title` char(80) NOT NULL COMMENT '信息标题',
  `content` text NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='文章内容表' AUTO_INCREMENT=10 ;

--
-- 导出表中的数据 `$dbprefixarticlecontent`
--

INSERT INTO `$dbprefixarticlecontent` (`id`, `aid`, `title`, `content`) VALUES
(1, 1, '自由舒展的康耐登香格里拉•蕴系列沙发a', '由康耐登家居用品有限公司设计生产的香格里拉•蕴系列沙发展示的是一种自由的绝美的自然风情：仿佛蕴含了山川河流的蜿蜒动态，人文风情的奕奕神采，是一种具有深厚内涵，包容万物任其恣意生长、灿烂丰收的大气。\r\n<p></p>\r\n<p align="center"><img border="0" src="http://www.365f.com/tp/0911/news16-304.jpg" width="420" height="280" /></p>　　这套型号为TS00118的香格里拉•蕴系列沙发以深色系全建构的造型设计，稳重有致，其中流线式美学的整体形态处理，不经意的托露出其内藏的典雅气质。深色的底座与白色的座面相映成辉，一侧突出的木质底座设计既可以当低扶手坐卧，又可以随手放置茶杯书籍等物品而不用担心污损浅色沙发面，在造型和功能上都颇为别致实用。'),
(2, 2, '大气稳重的花为媒MB-7039系列软床', '花为媒家私集团设计生产的MB-7039系列软床做工考究，设计独特，大气而不失雅致，彰显现代都市的生活方式。该系列软床采用矮式床架，让人感觉敦实而\r\n又厚重，床靠背直线型条纹设计又突出了时尚气息。MB-7039系列软床出自资深设计师之手，采用稳重的棕红色，增添卧室的安全感，同时这款软床大气稳\r\n重，易与卧室里的其他空间相搭配，为卧室中心，却不觉突兀。同时，在卧室卧室放一盆鲜花，与该软床相得益彰，更给卧室增添了许多雅致并体现了主人的生活情\r\n趣。\r\n<p align="center">\r\n<img src="http://www.365f.com/tp/0911/news16-202.jpg" width="400" border="0" height="283" /></p>'),
(3, 3, '中国家具CBD“I&D”、耀邦、美林旗舰店开业', '继9月中国家俱CBD武汉家具馆、成都家具馆、曲美旗舰店开业后，2009年11月14日，中国家俱CBD香港富运I&amp;D、耀邦、亿美华中旗舰店正式开业，这标志着湖北汉口北专业市场群诞生了一个大规模的国际家具品牌旗舰店。\r\n　　此次开业的香港家具品牌富运I&amp;D家具、耀邦家具、亿美华中家具旗舰店是中国家俱CBD全力打造的国际家具品牌旗舰店集群的代表作。各个旗舰\r\n店风格迥异，相互辉映，展示了国际流行的各种建筑风格元素，既能感受到欧式家具的雍容典雅，又能欣赏到中式家具的高雅脱俗，给人全新的艺术享受。不仅是旗\r\n舰店，店内销售的家具也囊括了国际国内所有的流行风格，独特的魅力在开业当天就吸引了近3万消费者前来参观。'),
(4, 4, '哈尔滨市四家家具企业首获“十环”认证', '据哈尔滨市家具行业协会统计，截止到2009年11月，哈尔滨市家具行业共有4家企业获得了国家环境标志产品“十环”认证，分别是（排名不分先后）：哈尔\r\n滨市柏朗实业家具有限公司、哈尔滨市星美木业制造有限公司、哈尔滨飞云实业有限公司、黑龙江华信家具有限公司。哈尔滨市家具行业协会已经与国家环保总局环\r\n境认证中心(中环联合（北京）认证中心有限公司)联合，成为哈尔滨市家具、家居定点受理单位。这4家首批通过认证的企业得到了哈尔滨市家具行业协会全面的\r\n帮助，大幅度提高了企业技术管理层次，并达到了认证效果。据了解，该协会将利用协会优势，继续为会员企业开展环境标志产品认证工作提供便利与优惠。\r\n　　国家环保总局环境认证中心（以下简称认证中心）是经国家环保总局授权、经国家认证认可监督管理委员会认可的，代表国家对绿色产品进行权威认证，并授予\r\n产品环境标志的机构。由其认证的企业产品带有“十环”标志，在生产、使用和处理过程中符合特定的环境保护要求，与同类产品相比，具有低毒少害、节约资源等\r\n环境优势。所以在目前的家具和地板市场上，获得“十环”认证的企业在市场竞争中具有显著优势。'),
(5, 5, '大方典雅的富得宝卧室系列家具', '富得宝家具（集团）公司设计生产的富得宝维德卧室系列家具具有宁静自然的现代实用主义风格，品位优雅。72232-A床靠背采用弧度设计，使用舒适。\r\n72323-A床头柜的简约设计稳重大方，且收纳空间较大。72414-A妆台整体尺寸小巧、实用，可满足空间摆放。横形的妆镜设计增大了使用面积。\r\n72501-A妆凳附带有软包，让使用者感觉更加舒适。720333-A衣柜门板的铝板则富有装饰性，增添了家具的美感。\r\n<p align="center">\r\n<img src="http://www.365f.com/tp/0911/news12-201.jpg" width="400" border="0" height="206" /></p>\r\n　　型号：72232-A床高头　　　　规格：1900×1020×50（mm）<p>\r\n　　型号：72323-A床头柜　　　　规格：530×395×480（mm）</p><p>\r\n　　型号：72414-A妆台　　　　　规格：800×395×1335（mm）</p><p>\r\n　　型号：72501-A妆凳　　　　　规格：520×295×400（mm）</p><p>\r\n　　型号：720333-A衣柜门板　　规格：2160×450×18（mm）</p><p>\r\n　　型号：720334-A衣柜门板 　　规格：2160×450×18（mm）</p>'),
(6, 6, '第五届乐从红木家具艺博会获奖作品展示（四）', '第五届中国（乐从）红木家具艺术博览会于2009年10月22-26日在广东省佛山市顺德区顺联家具城北区举办，博览会对参展产品进行了评选，评选结果如下：<p>\r\n　　展销区企业荣誉奖项及作品展示：</p><p></p><p align="center">\r\n<img src="http://www.365f.com/tp/0911/news11-302.jpg" width="420" border="0" height="315" /></p>\r\n　　艺术价值奖金奖：中山市大涌镇华成轩仿古家具厂　卢氏黑黄檀二件套龙画台<p></p><p align="center">\r\n<img src="http://www.365f.com/tp/0911/news11-303.jpg" width="420" border="0" height="315" /></p>\r\n　　艺术价值奖银奖：顺德区顺利红木制品有限公司　卢氏黑黄檀九件套八灵兽圆台<p></p><p align="center">\r\n<img src="http://www.365f.com/tp/0911/news11-304.jpg" width="280" border="0" height="374" /></p>\r\n　　艺术价值奖铜奖：深圳市观澜镇金雅典家私　交趾黄檀九龙顶箱柜'),
(7, 7, 'ceshi20121029', '大家好啊！'),
(8, 8, '测试', '<p><span style="color:#e95d00;">测试新闻哦<br /><img src="http://www.phpwebsystem.com/attachments/editor/day_130204/201302040142236082.jpg" width="500" height="400" vspace="0" hspace="0" /><br /></span></p>'),
(9, 9, 'fsaf', 'fafaffaaf');

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixarticles`
--

CREATE TABLE IF NOT EXISTS `$dbprefixarticles` (
  `aid` mediumint(8) NOT NULL AUTO_INCREMENT COMMENT '信息id',
  `catid` smallint(6) NOT NULL COMMENT '分类id',
  `title` char(80) NOT NULL COMMENT '信息标题',
  `username` char(15) NOT NULL COMMENT '用户名',
  `dateline` int(10) NOT NULL DEFAULT '0' COMMENT '信息发布时间',
  `viewnum` mediumint(8) NOT NULL DEFAULT '0' COMMENT '信息查看数',
  PRIMARY KEY (`aid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='章文基本表' AUTO_INCREMENT=10 ;

--
-- 导出表中的数据 `$dbprefixarticles`
--

INSERT INTO `$dbprefixarticles` (`aid`, `catid`, `title`, `username`, `dateline`, `viewnum`) VALUES
(1, 1, '自由舒展的康耐登香格里拉•蕴系列沙发a', 'admin', 1353048306, 14),
(2, 1, '大气稳重的花为媒MB-7039系列软床', 'admin', 1353048339, 3),
(3, 1, '中国家具CBD“I&D”、耀邦、美林旗舰店开业', 'admin', 1353048387, 0),
(4, 1, '哈尔滨市四家家具企业首获“十环”认证', 'admin', 1353048415, 2),
(5, 1, '大方典雅的富得宝卧室系列家具', 'admin', 1353048443, 4),
(6, 1, '第五届乐从红木家具艺博会获奖作品展示（四）', 'admin', 1353048476, 5),
(7, 1, 'ceshi20121029', 'admin', 1353048476, 5),
(8, 1, '测试', 'admin', 1359913369, 27),
(9, 2, 'fsaf', 'admin', 1360226907, 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixattachments`
--

CREATE TABLE IF NOT EXISTS `$dbprefixattachments` (
  `id` mediumint(8) NOT NULL AUTO_INCREMENT COMMENT '附件id',
  `filename` char(150) NOT NULL COMMENT '附件文件名',
  `temname` char(150) NOT NULL COMMENT '附件唯一文件名',
  `attachtype` char(10) NOT NULL COMMENT '附件类型',
  `size` int(10) NOT NULL DEFAULT '0' COMMENT '件附大小',
  `filepath` char(200) NOT NULL COMMENT '附件文件相对地址',
  `downloads` mediumint(8) NOT NULL DEFAULT '0' COMMENT '附件下载次数',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 COMMENT='附件信息表' AUTO_INCREMENT=6 ;

--
-- 导出表中的数据 `$dbprefixattachments`
--

INSERT INTO `$dbprefixattachments` (`id`, `filename`, `temname`, `attachtype`, `size`, `filepath`, `downloads`) VALUES
(1, 'VeryCMS_UTF8_3.3.zip', '33886900.zip', 'zip', 1950904, '../attachments/upload/2012/10', 4),
(5, '0F426106F064FAA3855777CC02BFC1D3.jpg', '77564800.jpg', 'jpg', 166589, '../attachments/upload/2013/02', 0),
(4, '2910754_980x1200_0.zip', '93369700.zip', 'zip', 147072, '../attachments/upload/2012/10', 0);


--
-- 表的结构 `$dbprefixdowncategories`
--

CREATE TABLE IF NOT EXISTS `$dbprefixdowncategories` (
  `catid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parentid` smallint(6) NOT NULL DEFAULT '0' COMMENT '上一级分类id',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `note` text NOT NULL COMMENT '分类说明',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`catid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='页单分类表' AUTO_INCREMENT=3 ;

--
-- 导出表中的数据 `$dbprefixdowncategories`
--

INSERT INTO `$dbprefixdowncategories` (`catid`, `parentid`, `name`, `note`, `template`, `displayorder`) VALUES
(1, 0, '软件下载', '', '', 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixdownloads`
--

CREATE TABLE IF NOT EXISTS `$dbprefixdownloads` (
  `id` mediumint(6) NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `catid` mediumint(8) NOT NULL DEFAULT '0' COMMENT '分类id',
  `title` char(40) NOT NULL COMMENT '文件名',
  `downfile` text NOT NULL COMMENT '下载文件',
  `note` char(200) NOT NULL COMMENT '简介',
  `postdate` char(12) NOT NULL DEFAULT '0' COMMENT '发布时间',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 AUTO_INCREMENT=4 ;

--
-- 导出表中的数据 `$dbprefixdownloads`
--

INSERT INTO `$dbprefixdownloads` (`id`, `catid`, `title`, `downfile`, `note`, `postdate`, `displayorder`) VALUES
(1, 1, 'verycms-utf8', '33886900.zip', 'PHPWind 内容管理系统(VeryCMS V3.0) 是一款既可独立运行又可完美整合PHPWind论坛系统的内容管理系统。集资讯、日志、相册、商品、书签、音乐、下载、论坛、朋友圈等众多web2.0流行元素于一体，让您更轻松地架设资源丰富的门户网站。您也可以设置独立的分类，架设新闻发布、文章管理、软件下载等形式的网站。其强大的功能系统可以极大地满足各类用户的需求。', '1353056160', 0),
(3, 1, 'fsfa', '77564800.jpg', 'afa', '1359915511', 0);

-- --------------------------------------------------------


--
-- 表的结构 `$dbprefixfriendlinks`
--

CREATE TABLE IF NOT EXISTS `$dbprefixfriendlinks` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) NOT NULL COMMENT '公告标题',
  `url` varchar(200) NOT NULL COMMENT '跳转链接',
  `logo` char(150) NOT NULL COMMENT '附件文件名',
  `filepath` char(200) NOT NULL COMMENT '图片地址',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '类分显示顺序',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='友情链接表' AUTO_INCREMENT=5 ;

--
-- 导出表中的数据 `$dbprefixfriendlinks`
--

INSERT INTO `$dbprefixfriendlinks` (`id`, `name`, `url`, `logo`, `filepath`, `displayorder`) VALUES
(1, '全友家私', 'http://www.quanyou.com.cn', '58593800.jpg', '../attachments/frindlink/2012/11/thumb/', 0),
(2, '富得宝家私', 'http://www.fudebao.cn', '76660400.jpg', '../attachments/frindlink/2012/11/thumb/', 1),
(3, '皇朝家私', 'http://www.hkroyal.com/', '34765800.jpg', '../attachments/frindlink/2012/11/thumb/', 2),
(4, '康福兰', 'http://www.comfortland.com.cn ', '62109500.jpg', '../attachments/frindlink/2012/11/thumb/', 3);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixjob`
--

CREATE TABLE IF NOT EXISTS `$dbprefixjob` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT '留言id',
  `jobtitle` varchar(30) NOT NULL COMMENT '职位名称',
  `count` smallint(6) NOT NULL COMMENT '招聘人数',
  `academic` varchar(20) NOT NULL COMMENT '学历要求',
  `experience` varchar(20) NOT NULL COMMENT '工作经验',
  `address` varchar(20) NOT NULL COMMENT '工作地点',
  `jobstate` varchar(10) NOT NULL COMMENT '招聘状态',
  `postdate` int(10) NOT NULL DEFAULT '0' COMMENT '聘招发布时间',
  `content` text NOT NULL COMMENT '职位描述',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='招聘信息表' AUTO_INCREMENT=2 ;

--
-- 导出表中的数据 `$dbprefixjob`
--

INSERT INTO `$dbprefixjob` (`id`, `jobtitle`, `count`, `academic`, `experience`, `address`, `jobstate`, `postdate`, `content`) VALUES
(1, '网页设计师', 2, '本科', '至少一年工作经验', '北京', '1', 1353055815, '<div class="information">职位描述：<br />\r\n<p>想加入一个年轻、有活力、激情四射、有前途的团队吗？动易是您最佳的选择：<br />如果您自认为承接策略，提炼创意概念是您的拿手好戏；<br />如果您有独辟蹊径的设计风格，能不断带给他人不一样的惊喜；<br />如果您希望能与众多设计高手互相学习，在设计的领域每天进步不止一点点；<br />如果您希望在快速进步的同时，还能通过自己的努力获得丰厚的回报；<br />那么，不用犹豫，请尽快加入我们的设计团队吧！<br /><br />详细职位要求：<br />　　1、美术设计等相关专业，具有一流的创造和构思能力，美院毕业或从事过广告设计者并从事过IT行业者优先；<br />　　2、具有一年以上企业网站设计能力，大型网站设计工作经验；具有优秀的平面设计功底、审美观和创新能力，有丰富的网页和动画设计与制作经验；<br />　　3、熟练应用Photoshop或Fireworks等图像处理工具和Flash动画制作软件；<br />　　4、熟练应用Dreamweaver网页制作软件和HTML、javasrcipt脚本语言，熟练使用DIV + CSS 模式设计，熟悉AJAX语言或掌握Coreldraw、Pagemaker等排版软件者优先；<br />　　5、具有优秀的团队协作能力和丰富的团队工作经验；<br />　　6、工作积极主动，能承受工作压力，能按时、高质量地完成工作任务。</p></div>');

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixmembers`
--

CREATE TABLE IF NOT EXISTS `$dbprefixmembers` (
  `uid` mediumint(8) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` char(15) NOT NULL COMMENT '用户名',
  `password` char(32) NOT NULL COMMENT '用户密码',
  `regtime` int(10) NOT NULL DEFAULT '0' COMMENT '用户注册时间',
  `lastlogin` int(10) NOT NULL DEFAULT '0' COMMENT '最后登录时间',
  `email` char(100) NOT NULL COMMENT '用户Email',
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 COMMENT='用户表' AUTO_INCREMENT=4 ;

--
-- 导出表中的数据 `$dbprefixmembers`
--

INSERT INTO `$dbprefixmembers` (`uid`, `username`, `password`, `regtime`, `lastlogin`, `email`) VALUES
(1, 'chenglong', 'e10adc3949ba59abbe56e057f20f883e', 1351507373, 1351516450, 'chenglong@126.com'),
(2, '20130207', 'e10adc3949ba59abbe56e057f20f883e', 1360221466, 1360226329, '20130207@126.com'),
(3, '20130207', 'e10adc3949ba59abbe56e057f20f883e', 1360221500, 1360226329, '20130207@126.com');

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixmessages`
--

CREATE TABLE IF NOT EXISTS `$dbprefixmessages` (
  `mid` int(10) NOT NULL AUTO_INCREMENT COMMENT '留言id',
  `author` varchar(15) NOT NULL COMMENT '留言者用户名',
  `title` varchar(100) NOT NULL COMMENT '标题',
  `email` varchar(100) NOT NULL COMMENT '留言者Email',
  `message` text NOT NULL COMMENT '评论内容',
  `ip` varchar(15) NOT NULL DEFAULT '' COMMENT '发布留言的ip',
  `postdate` int(10) NOT NULL DEFAULT '0' COMMENT '留言发布时间',
  `repeat` text NOT NULL COMMENT '回复内容',
  `repeattime` int(10) NOT NULL DEFAULT '0' COMMENT '回复留言时间',
  PRIMARY KEY (`mid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 AUTO_INCREMENT=7 ;

--
-- 导出表中的数据 `$dbprefixmessages`
--

INSERT INTO `$dbprefixmessages` (`mid`, `author`, `title`, `email`, `message`, `ip`, `postdate`, `repeat`, `repeattime`) VALUES
(1, '某个人', '我来看看', 'centiyo@163.com', '测试一下留言模块是否工作正常，没有其他意图', 'unknown', 1351461419, '', 0),
(2, '双鱼', 'ceshi', 'wang@126.com', '你好啊', 'Array', 1351461419, '', 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixnavgation`
--

CREATE TABLE IF NOT EXISTS `$dbprefixnavgation` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT '导航id',
  `name` varchar(20) NOT NULL COMMENT '导航名称',
  `url` varchar(200) NOT NULL COMMENT '跳转链接',
  `outurl` varchar(200) NOT NULL COMMENT '跳转链接',
  `target` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否在新窗口中打开',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='友情链接表' AUTO_INCREMENT=11 ;

--
-- 导出表中的数据 `$dbprefixnavgation`
--

INSERT INTO `$dbprefixnavgation` (`id`, `name`, `url`, `outurl`, `target`, `displayorder`) VALUES
(1, '首页', 'index.php', 'index.php', 0, 1),
(2, '企业简介', 'about.php?id=1', '', 0, 2),
(3, '商品展示', 'produce.php?id=1', '', 0, 5),
(4, '最新图片', 'picture.php?id=1', '', 0, 4),
(5, '新闻中心', 'news.php?id=1', '', 0, 3),
(7, '客户留言', 'guestbook.php', 'guestbook.php', 0, 7),
(8, '文件下载', 'download.php?id=1', '', 0, 6),
(9, '联系我们', 'about.php?id=3', '', 0, 8);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixpicturecategories`
--

CREATE TABLE IF NOT EXISTS `$dbprefixpicturecategories` (
  `catid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parentid` smallint(6) NOT NULL DEFAULT '0' COMMENT '上一级分类id',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `note` text NOT NULL COMMENT '分类说明',
  `covertemplate` varchar(80) NOT NULL COMMENT '封面模板',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`catid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='图片分类表' AUTO_INCREMENT=3 ;

--
-- 导出表中的数据 `$dbprefixpicturecategories`
--

INSERT INTO `$dbprefixpicturecategories` (`catid`, `parentid`, `name`, `note`, `covertemplate`, `template`, `displayorder`) VALUES
(1, 0, '最新商品图片', '', '', '', 1),
(2, 0, '热门商品图片', '', '', '', 2);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixpicturecontent`
--

CREATE TABLE IF NOT EXISTS `$dbprefixpicturecontent` (
  `prid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '产品id',
  `catid` smallint(6) NOT NULL DEFAULT '0' COMMENT '分类id',
  `title` varchar(50) NOT NULL COMMENT '图片组名',
  `username` text NOT NULL COMMENT '产品说明',
  `coverpic` text NOT NULL COMMENT '产品封面图片',
  `content` text NOT NULL COMMENT '图片详细列表',
  `dateline` int(10) NOT NULL COMMENT '发布时间',
  `viewnum` mediumint(8) NOT NULL DEFAULT '0' COMMENT '点击数',
  PRIMARY KEY (`prid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=FIXED COMMENT='产品表' AUTO_INCREMENT=6 ;

--
-- 导出表中的数据 `$dbprefixpicturecontent`
--

INSERT INTO `$dbprefixpicturecontent` (`prid`, `catid`, `title`, `username`, `coverpic`, `content`, `dateline`, `viewnum`) VALUES
(1, 1, '田园式布艺沙发', 'admin', 'a:2:{s:9:"cover_dir";s:37:"../attachments/picture/2012/11/cover/";s:10:"cover_name";s:16:"02075400_pic.jpg";}', 'a:4:{i:0;s:12:"22363400.jpg";i:1;s:12:"24927600.jpg";s:7:"pic_dir";s:30:"../attachments/picture/2012/11";s:9:"thumb_dir";s:37:"../attachments/picture/2012/11/thumb/";}', 1351506942, 1),
(2, 1, '简洁大方组合沙发', 'admin', 'a:2:{s:9:"cover_dir";s:37:"../attachments/picture/2012/11/cover/";s:10:"cover_name";s:16:"08203200_pic.jpg";}', 'a:3:{i:0;s:12:"08203200.jpg";s:7:"pic_dir";s:30:"../attachments/picture/2012/11";s:9:"thumb_dir";s:37:"../attachments/picture/2012/11/thumb/";}', 1351506942, 1),
(3, 1, '韩版时尚白色系列', 'admin', 'a:2:{s:9:"cover_dir";s:37:"../attachments/picture/2012/11/cover/";s:10:"cover_name";s:16:"47094000_pic.jpg";}', 'a:4:{i:0;s:12:"68164200.jpg";i:1;s:12:"68724900.jpg";s:7:"pic_dir";s:30:"../attachments/picture/2012/11";s:9:"thumb_dir";s:37:"../attachments/picture/2012/11/thumb/";}', 1351506942, 1),
(4, 1, '紫色幽雅系列', 'admin', 'a:2:{s:9:"cover_dir";s:37:"../attachments/picture/2012/11/cover/";s:10:"cover_name";s:16:"86132900_pic.jpg";}', 'a:4:{i:0;s:12:"86132900.jpg";i:1;s:12:"88471700.jpg";s:7:"pic_dir";s:30:"../attachments/picture/2012/11";s:9:"thumb_dir";s:37:"../attachments/picture/2012/11/thumb/";}', 1351506942, 1),
(5, 1, 'ceshi', 'admin', 'a:2:{s:9:"cover_dir";s:37:"../attachments/picture/2012/10/cover/";s:10:"cover_name";s:16:"16775500_pic.jpg";}', 'a:4:{i:0;s:12:"11313400.jpg";s:7:"pic_dir";s:30:"../attachments/picture/2012/10";s:9:"thumb_dir";s:37:"../attachments/picture/2012/10/thumb/";i:1;s:12:"06857800.jpg";}', 1351506942, 1);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixpictures`
--

CREATE TABLE IF NOT EXISTS `$dbprefixpictures` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '图片id',
  `temname` char(100) NOT NULL DEFAULT '' COMMENT '网站生成的唯一名称',
  `filename` char(150) NOT NULL COMMENT '文件名',
  `filepath` char(200) NOT NULL COMMENT '附件文件相对地址',
  `thumbpath` char(200) NOT NULL COMMENT '附件缩略图地址',
  `uploadtime` int(10) NOT NULL DEFAULT '0' COMMENT '图片上传时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=FIXED COMMENT='图片表' AUTO_INCREMENT=27 ;

--
-- 导出表中的数据 `$dbprefixpictures`
--

INSERT INTO `$dbprefixpictures` (`id`, `temname`, `filename`, `filepath`, `thumbpath`, `uploadtime`) VALUES
(25, '80090100.jpg', '1304391969_5.jpg', '../attachments/picture/2013/02', '../attachments/picture/2013/02', 1360401010),
(26, '80439600.jpg', '2319536309-0.jpg', '../attachments/picture/2013/02', '../attachments/picture/2013/02', 1360401010);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixproducecategories`
--

CREATE TABLE IF NOT EXISTS `$dbprefixproducecategories` (
  `catid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parentid` smallint(6) NOT NULL DEFAULT '0' COMMENT '上一级分类id',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `note` text NOT NULL COMMENT '分类说明',
  `coverpic` varchar(80) NOT NULL COMMENT '封面图片',
  `covertemplate` varchar(80) NOT NULL COMMENT '封面模板',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`catid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='产品分类表' AUTO_INCREMENT=4 ;

--
-- 导出表中的数据 `$dbprefixproducecategories`
--

INSERT INTO `$dbprefixproducecategories` (`catid`, `parentid`, `name`, `note`, `coverpic`, `covertemplate`, `template`, `displayorder`) VALUES
(1, 3, '最新商品', '', '', '', '', 1),
(2, 3, '最新商品', '', '', '', '', 2),
(3, 0, '商品展示', '', '', '', '', 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixproducecontent`
--

CREATE TABLE IF NOT EXISTS `$dbprefixproducecontent` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT,
  `prid` smallint(6) NOT NULL COMMENT '产品id',
  `content` text NOT NULL COMMENT '产品说明',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='产品详细表' AUTO_INCREMENT=9 ;

--
-- 导出表中的数据 `$dbprefixproducecontent`
--

INSERT INTO `$dbprefixproducecontent` (`id`, `prid`, `content`) VALUES
(1, 1, '<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-size: 10.5pt; line-height: 200%; font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span></span><strong><span style="font-size: 10.5pt; line-height: 200%; font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></strong></p>'),
(2, 2, '<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></span></p>\r\n<p style="line-height: 200%;"><span style="font-family:黑体;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【使用描述】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">平时用沙发，要经常换个位置坐；不要一直坐在一个地方，防止某部分过早损坏。</span></span><strong><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">\r\n<span></span></span></strong></p>'),
(3, 3, '<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【使用描述】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">平时用沙发，要经常换个位置坐；不要一直坐在一个地方，防止某部分过早损坏。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"> <span></span></span></p>'),
(4, 4, '<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【使用描述】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">平时用沙发，要经常换个位置坐；不要一直坐在一个地方，防止某部分过早损坏。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"> <span></span></span></p>'),
(5, 5, '<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【使用描述】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">平时用沙发，要经常换个位置坐；不要一直坐在一个地方，防止某部分过早损坏。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"> <span></span></span></p>'),
(6, 6, '<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【等级】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">中高档家具</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【用料】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">面料：麂皮绒布</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">内部结构：木方、</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">40</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">度中软环保海棉，胶合板、公仔棉</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【包装与组装】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">纤维袋包装；只需要组装沙发脚</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【库存情况】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">无库存，</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);">5-7</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">天发货</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【保养说明】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n1</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．沙发外套可拆换，不能水洗而且应该单独清洗；</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n2</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">．为了保障您的沙发美观，请勿漂白。建议中温熨烫，正常干洗，勿滚筒甩干。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"></span></p>\r\n<p style="line-height: 200%;"><span style="font-family: 宋体; color: rgb(51, 51, 51);">【使用描述】</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"><br />\r\n</span><span style="font-family: 宋体; color: rgb(51, 51, 51);">平时用沙发，要经常换个位置坐；不要一直坐在一个地方，防止某部分过早损坏。</span><span style="font-family: ,Helvetica; color: rgb(51, 51, 51);"> <span></span></span></p>'),
(8, 8, '测试新商品哦');

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixproduces`
--

CREATE TABLE IF NOT EXISTS `$dbprefixproduces` (
  `prid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '产品id',
  `catid` smallint(6) NOT NULL DEFAULT '0' COMMENT '分类id',
  `title` varchar(50) NOT NULL COMMENT '产品名',
  `username` varchar(20) NOT NULL COMMENT '发布人',
  `note` text NOT NULL COMMENT '产品说明',
  `coverpic` text NOT NULL COMMENT '产品封面图片',
  `dateline` int(10) NOT NULL COMMENT '发布时间',
  `viewnum` mediumint(8) NOT NULL DEFAULT '0' COMMENT '点击数',
  PRIMARY KEY (`prid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=FIXED COMMENT='产品表' AUTO_INCREMENT=9 ;

--
-- 导出表中的数据 `$dbprefixproduces`
--

INSERT INTO `$dbprefixproduces` (`prid`, `catid`, `title`, `username`, `note`, `coverpic`, `dateline`, `viewnum`) VALUES
(1, 1, '田园布艺沙发', 'admin', '            沙发产品所用皮料均选用西欧国家的进口皮；进口皮无刮痕，且加工工艺先进，环保性能好。全张皮色泽一致，厚薄均匀，柔软而富有弹性，无异味；皮革都经过严格挑选，纹路细致、均匀。布艺沙发用跳跃的色彩，流露出活泼的气氛，以素雅的色调调和，尽显现代家居追求个性的潮流。沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"49804700.jpg";}', 1353036944, 1),
(2, 1, '简洁大方款组合沙发', 'admin', ' 全张皮色泽一致，厚薄均匀，柔软而富有弹性，无异味；皮革都经过严格挑选，纹路细致、均匀。布艺沙发用跳跃的色彩，流露出活泼的气氛，以素雅的色调调和，尽显现代家居追求个性的潮流。沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。沙发根据人体工程学的原理，不同部位采用不同标准的海绵。海绵质量达到国际环保标准，让消费者在使用过程中感到舒适、耐用且有环保。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"00000300.jpg";}', 1353037051, 1),
(3, 2, '韩版时尚白色系列', 'admin', ' 沙发产品所用皮料均选用西欧国家的进口皮；进口皮无刮痕，且加工工艺先进，环保性能好。全张皮色泽一致，厚薄均匀，柔软而富有弹性，无异味；皮革都经过严格挑选，纹路细致、均匀。布艺沙发用跳跃的色彩，流露出活泼的气氛，以素雅的色调调和，尽显现代家居追求个性的潮流。沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"79883000.jpg";}', 1353037123, 1),
(4, 2, '紫色幽雅系列沙发', 'admin', ' 沙发产品所用皮料均选用西欧国家的进口皮；进口皮无刮痕，且加工工艺先进，环保性能好。全张皮色泽一致，厚薄均匀，柔软而富有弹性，无异味；皮革都经过严格挑选，纹路细致、均匀。布艺沙发用跳跃的色彩，流露出活泼的气氛，以素雅的色调调和，尽显现代家居追求个性的潮流。沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"50879000.jpg";}', 1353037175, 1),
(5, 1, '2012复古沙发', 'admin', ' 沙发产品所用皮料均选用西欧国家的进口皮；进口皮无刮痕，且加工工艺先进，环保性能好。全张皮色泽一致，厚薄均匀，柔软而富有弹性，无异味；皮革都经过严格挑选，纹路细致、均匀。布艺沙发用跳跃的色彩，流露出活泼的气氛，以素雅的色调调和，尽显现代家居追求个性的潮流。沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"44433700.jpg";}', 1353037247, 1),
(6, 1, '高档宫廷式真皮沙发', 'admin', ' 沙发所使用的海绵根据其密度、回弹率、硬度的不同，分为软超、中超、高弹超等。沙发根据人体工程学的原理，不同部位采用不同标准的海绵。海绵质量达到国际环保标准，让消费者在使用过程中感到舒适、耐用且有环保。', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/11/cover/";s:10:"cover_name";s:12:"52343800.jpg";}', 1353037318, 1),
(8, 1, '新商品啊啊', 'admin', '   说明', 'a:2:{s:9:"cover_dir";s:37:"../attachments/produce/2012/10/cover/";s:10:"cover_name";s:12:"98152700.jpg";}', 1351520183, 1);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixsettings`
--

CREATE TABLE IF NOT EXISTS `$dbprefixsettings` (
  `variable` varchar(32) NOT NULL COMMENT '变量名',
  `value` text NOT NULL COMMENT '变量值'
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

--
-- 导出表中的数据 `$dbprefixsettings`
--

INSERT INTO `$dbprefixsettings` (`variable`, `value`) VALUES
('format_type', 'Y-m-d'),
('hash_code', '123456'),
('enable_gzip', '1'),
('unrepeat_num', '0'),
('member_num', '0'),
('allow_guest_down', '0'),
('article_title_len', '30'),
('article_num', '10'),
('sitename', '企业网站'),
('siteurl', 'http://localhost');

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixsinglecategories`
--

CREATE TABLE IF NOT EXISTS `$dbprefixsinglecategories` (
  `catid` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parentid` smallint(6) NOT NULL DEFAULT '0' COMMENT '上一级分类id',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `note` text NOT NULL COMMENT '分类说明',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `url` varchar(200) NOT NULL COMMENT '跳转链接',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`catid`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='页单分类表' AUTO_INCREMENT=3 ;

--
-- 导出表中的数据 `$dbprefixsinglecategories`
--

INSERT INTO `$dbprefixsinglecategories` (`catid`, `parentid`, `name`, `note`, `template`, `url`, `displayorder`) VALUES
(1, 0, '企业简介', '这是一组单页，包括企业简介，企业文化', '', '', 0),
(2, 0, '联系我们', '这里只是单独的一个页面', '', '', 0);

-- --------------------------------------------------------

--
-- 表的结构 `$dbprefixsinglepage`
--

CREATE TABLE IF NOT EXISTS `$dbprefixsinglepage` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT COMMENT '信息id',
  `catid` smallint(6) NOT NULL COMMENT '分类id',
  `title` char(80) NOT NULL COMMENT '信息标题',
  `template` varchar(80) NOT NULL COMMENT '自定义的模板文件',
  `url` varchar(200) NOT NULL COMMENT '跳转链接',
  `target` tinyint(1) NOT NULL,
  `content` text NOT NULL COMMENT '内容',
  `displayorder` mediumint(6) NOT NULL DEFAULT '0' COMMENT '分类显示顺序',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='单页信息表' AUTO_INCREMENT=4 ;

--
-- 导出表中的数据 `$dbprefixsinglepage`
--

INSERT INTO `$dbprefixsinglepage` (`id`, `catid`, `title`, `template`, `url`, `target`, `content`, `displayorder`) VALUES
(1, 1, '关于企业', '', '', 0, '<p><img src="http://localhost/phpweb/attachments/editor/day_091117/200911171129211945.jpg" /><br /></p><p>集团始创于1990年，经过十八年的励精图治，已发展成集设计开发、生产、销售于一体的现代化大型企业集团。</p> <br />\r\n　　位于中国工东顺德的融合家具工业园，占地数百亩，拥有现代化标准钢制厂房和国内一流的家具研发中心、物流中心和展示中心，从德国、意大利引进了世界一\r\n流自动化生产线及具有国际先进水平的质量检测实验室，并依托著名院校组建了具有强大研发实力的研发中心。集团现下辖板式家具厂、沙发厂、茶几厂、大理石\r\n厂、餐桌厂、电视柜厂、床垫厂。<br />  <br />\r\n　　遍布全国的统一装修风格、统一品牌形象、统一经营模式的专卖店已达千余家。目前，家具不仅深受国内消费者的喜爱，还远销日本、澳大利亚、中亚等国家和地区。<br />  <br />\r\n　　品质铸就品牌，服务造就市场，融合人以开放、包容的姿态迎接市场的挑战，不断推出质量上乘、款式新颖、价格合理的优质产品，让每一位选择掌上明珠的顾客，切身感受到掌上融合家居生活方式带来的舒适、温馨与快乐。<br /> <br />\r\n　　公司拥有完善的科研中心和强大的设计、研发能力，坚持“以人为本，创建绿色人居”的设计理念，引进德国、意大利的全套大型一流设备，运用先进的ERP信息管理系统和扁平化管理思想，确保了融合家具不断推陈创新、领导家具潮流。<br /> <br />\r\n　　融合家私在全国家具行业通过ISO9001:2000质量管理体系认证、ISO14001环境管理体系认证、OSHMS18001职业健康安全管理体\r\n系认证，是全国三体系认证、“四证”齐全的家具企业；2004年10月20日荣获中国环境标志产品十环认证；2006年9月，融合家私获国家质量监督检验\r\n检疫总局颂发的板式家具中国名牌产品称号，在此之后于2007年9月11日，2008年3月又陆续获得融合沙发中国名牌称号，中国驰名商标等多项殊荣.<br /> <br />\r\n　　融合家私以客户为中心，诚信经营，持续创新，致力于推动21世纪中国绿色人居，立志打造中国民族家具企业第一品牌。', 0),
(2, 1, '企业文化', '', '', 0, '&nbsp; &nbsp; &nbsp; &nbsp; 融合家具的宗旨&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 努力，让顾客感动。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的人格&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 诚信，自强到永远企业与外部、企业内部之间的人与人以诚相待，自信、自强、自律。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的目标&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 从优秀到卓越。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的理念&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 人是第一资本。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的哲学&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 伟大，在于创造。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的战略&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 在涉足的领域中，迅猛做大、做强、做精、做透，构筑世界一流企业。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的方针&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 精益求精，永创第一。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的定位&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 全球名牌家电生产制造中心。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的精神&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 团结，拼搏，求实，创新。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的口号&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 为融合家具卓越而战。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的精髓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 变革，创新，速度。核心是奋斗。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的危机&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 离我们不远昨天的辉煌不足以抵抗明天的危机，今天必须拼搏才有可能消除明天的危机。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的反对&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 反对无效浪费、无为落后、骄傲自满、损公利已、拜金主义、弄虚作假、形式主义、官僚主义。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的管理&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 用数字说话模棱两可的汇报、说明和研究都是废话，是无效工作。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的作风&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 我要干 光明正大，谦虚谨慎，不骄不躁，务实进取，简单有效，雷厉风行, 坚忍不拔，对工作有火一般的热诚。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的质量目标&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 6个西格玛 用科学的方法和先进的管理思想，全面提升融合家具管理水平。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的最大追求&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 最大限度地发挥潜能。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的最高境界&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 实现自我 自我是广义的，指包括企业、部门、各个环节及个人。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的敌人&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 自己。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具最有力的激励&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 价值体现和尊重。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的人&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 社会人，文明人。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的观点&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 智产比资产更重要。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的人文环境&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 开放式优秀团队环境。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的信念&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 充满信心，高度认同，奋勇前进。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的人际关系&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 开放式合作关系。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的成果&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 开放式分享。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的责权利&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 责是核心 强化责任和义务，淡化权利。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的本色&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 真、善、美。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的形象&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 平实、质朴 品牌亲和实在，值得信赖；产品货真价实，价廉物美。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的产品&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 时尚精品。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的精粹&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 动真感情去做事，去做人。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的情结&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 以情为重 情商、智商，首选情商。<br />\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 融合家具的支柱&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 勤奋。', 2),
(3, 2, '联系我们', 'about-us.tpl', '', 1, '<span style="font-family:Simsun;font-size:medium;color:#000000;background-color: transparent; border-collapse: separate; font-style: normal; font-variant: normal; font-weight: normal; letter-spacing: normal; line-height: normal; orphans: 2; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px;"><span style="font-size: 12px; line-height: 18px;"><strong>通讯地址：</strong></span></span><p>　　江苏省扬中市华鹏路1号</p><strong>集团办公室：</strong><p>　　总机电话：0511—88411156</p><p>　　总机传真：0511—88411155</p><strong>市场部：</strong><p>　　电话：0511—88416015</p><p>　　传真：0511—88410008</p><strong>人力资源部</strong><p>　　电话：0511—88416633</p><strong>知识产权办公室</strong><p>　　打假维权热线：0511-88419999</p>', 0);
