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
<cfquery name="list" datasource="custom">
Select *
from dbo.news
</cfquery>
<a href="add.cfm">Add News</a>
<hr>
<table width="500"  border="0" align="center" cellpadding="1" cellspacing="1" bgcolor="#CCCCCC">
  <tr bgcolor="#FFFFFF">
    <th scope="col"><div align="left">ID</div></th>
    <th scope="col"><div align="left">Date</div></th>
    <th scope="col"><div align="left">Title</div></th>
    <th scope="col"><div align="left">News</div></th>
	 <th scope="col"></th>
  </tr>
  <cfoutput query="list">
  <tr bgcolor="##FFFFFF">
    <td>#id#</td>
    <td>#dateformat(ndate,'mm/dd/yyyy')#</td>
    <td>#ntitle#</td>
	 <div style="border:1px grey solid; height:20px; overflow-y:auto; overflow-x:auto; ">
    <td>#fhenews#</td>
	</div>
	<td><a href="update.cfm?id=#id#">Update</a> / <a href="deletescript.cfm?id=#id#">Delete</a></tr>
  </cfoutput>
</table>
<!-- InstanceEndEditable --> 
<div id="siteInfo">&copy;2003
Featured Homes &amp; Estates</div> 
<!--end pagecell1-->    
</div> 
</body>
<!-- InstanceEnd --></html>
