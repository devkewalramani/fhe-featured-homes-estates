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
<cfquery name="deletenews" datasource="custom">
delete from dbo."news" where id=#url.id#
</cfquery>

<div align="center">Record has been deleted!<br>Refreshing page</div>
<meta http-equiv="refresh" content="2;URL=news.cfm">
<!-- InstanceEndEditable --> 
<div id="siteInfo">&copy;2003
Featured Homes &amp; Estates</div> 
<!--end pagecell1-->    
</div> 
</body>
<!-- InstanceEnd --></html>
