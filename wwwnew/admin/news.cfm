<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable --><meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- InstanceBeginEditable name="head" --><!-- InstanceEndEditable --><!-- InstanceBeginEditable name="Head" -->

<!-- InstanceEndEditable -->
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" bgcolor="#CCCCCC">
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	  <!-- InstanceBeginEditable name="body" -->

<cfquery name="list" datasource="custom">
Select *
from dbo.news
</cfquery>
<a href="add.cfm">Add News</a>
<hr>
<table width="100%"  border="0" align="center" cellpadding="1" cellspacing="1" bgcolor="#CCCCCC">
    <tr bgcolor="#FFFFFF">
      <th scope="col"></th>
      <th scope="col"><div align="left">Date</div></th>
      <th scope="col"><div align="left">Title</div></th>
      <th scope="col"><div align="left">News</div></th>
      <th scope="col"></th>
    </tr>
    <cfoutput query="list">
    <tr bgcolor="##FFFFFF">
      <td></td>
      <td>#dateformat(ndate,'mm/dd/yyyy')#</td>
      <td>#ntitle#</td>
      <td><textarea cols="50" rows="5">#fhenews#</textarea></td>
	  <td><a href="update.cfm?id=#id#">Update</a> / <a href="deletescript.cfm?id=#id#">Delete</a></tr>
    </cfoutput>
</table> 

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