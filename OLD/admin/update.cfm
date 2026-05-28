<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->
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

<!-- InstanceBeginEditable name="Head" -->

<!-- InstanceEndEditable -->
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">

<table border="0" align="center" bgcolor="#CCCCCC">
<tr>
    <td width="774" bgcolor="#FFFFFF">
	<img src="../images/FHE-logo.jpg">  
    </td>
	</tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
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
    </td>
	</tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>

<!-- InstanceEnd -->