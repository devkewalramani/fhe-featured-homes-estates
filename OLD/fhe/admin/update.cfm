<html><!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<head>
<!-- InstanceBeginEditable name="doctitle" -->
<title>.:Featured Homes &amp; Estates</title>
<!-- InstanceEndEditable -->
<link rel="stylesheet" href="main.css" type="text/css">
<!-- InstanceBeginEditable name="head" -->

<script language='javascript' src="popcalendar.js"></script>

<SCRIPT LANGUAGE="JavaScript">

function checkrequired(which) {
var pass=true;
if (document.images) {
for (i=0;i<which.length;i++) {
var tempobj=which.elements[i];
if (tempobj.name.substring(0,8)=="required") {
if (((tempobj.type=="text"||tempobj.type=="textarea")&&
tempobj.value=='')||(tempobj.type.toString().charAt(0)=="s"&&
tempobj.selectedIndex==0)) {
pass=false;
break;
         }
      }
   }
}
if (!pass) {
shortFieldName=tempobj.name.substring(8,30).toUpperCase();
alert("Please make sure the "+shortFieldName+" field was properly completed.");
return false;
}
else
return true;
}
</script>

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

<a href="news.cfm">Manage News</a>
<hr>
<cfquery name="getrec" datasource="custom">
select *
from dbo."news"
where id=#url.id#
</cfquery>
<cfoutput query="getrec">
<form name="form" method="post" action="updatescript.cfm">
<table width="100%"  border="0">
<tr>
<th width="20%" scope="row">
<input type="hidden" name="id" value="#id#">
<div align="right">Date:</div></th>
<td width="80%"><input type="text" name="requireddate" size="10" value="#dateformat(ndate,'mm/dd/yyyy')#">
<script language='javascript'>
if (!document.layers) {
document.write("<input type=button onclick='popUpCalendar(this, form.requireddate, \"m/d/yyyy\")' value='view calander' style='font-size:11px'>")
}
</script>
</td>
</tr>
<tr>
<th scope="row"><div align="right">Title:</div></th>
<td><input type="text" name="title" value="#ntitle#"></td>
</tr>
<tr>
<th scope="row"><div align="right">News</div></th>
<td><textarea name="news" cols="60" rows="5">#fhenews#</textarea></td>
</tr>
<tr>
<th colspan="2" ><input type="submit" name="Submit" value="Submit"></th>
</tr>
</table>
</form> 
</cfoutput>
<!-- InstanceEndEditable --> 
<div id="siteInfo">&copy;2003
Featured Homes &amp; Estates</div> 
<!--end pagecell1-->    
</div> 
</body>
<!-- InstanceEnd --></html>
