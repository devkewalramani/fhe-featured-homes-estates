<html><!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<head>
<!-- InstanceBeginEditable name="doctitle" -->
<title>.:Featured Homes &amp; Estates</title>
<!-- InstanceEndEditable -->
<link rel="stylesheet" href="main.css" type="text/css">
<!-- InstanceBeginEditable name="head" -->

<!-- InstanceEndEditable -->
</head>

<body>
<div id="pagecell1"> 
<img src="../images/FHE-Logo-RED-Eurostile.jpg" width="221" height="29">
<br> 
<img src="../images/FILLER.png">
<img alt="" src="../images/tl_curve_white.gif" height="6" width="6" id="tl">
<img alt="" src="../images/tr_curve_white.gif" height="6" width="6" id="tr"> 
<!--pagecell1-->
<!-- InstanceBeginEditable name="body" -->
<cfquery name="addnews" datasource="custom">
insert into dbo."news"(ndate,ntitle,fhenews) values('#form.requireddate#','#form.title#','#form.news#')
</cfquery>

<div align="center">News has been added!<br>Refreshing page</div>
<meta http-equiv="refresh" content="2;URL=add.cfm">
<!-- InstanceEndEditable --> 
<div id="siteInfo">&copy;2003
Featured Homes &amp; Estates</div> 
<!--end pagecell1-->    
</div> 
</body>
<!-- InstanceEnd --></html>
