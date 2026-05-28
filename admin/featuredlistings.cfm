<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->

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
    <td width="774" height="100%" bgcolor="#FFFFFF">	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="featuredlistings" datasource="custom">
Select *
from dbo."featured"
</cfquery>


<table width="44%"  border="0" align="center">
  <tr>
    <th width="30%" scope="row">FHE ID </th>
    <td width="28%">&nbsp;</td>
  </tr>
  <cfoutput query="featuredlistings">
  <tr>
    <th scope="row"><div align="center">#fheid#</div></th>
    <td><div align="center"><a href="editfeaturedlistings.cfm?fheid=#fheid#">EDIT</a></div></td>
  </tr>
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
</BODY><!-- InstanceEnd -->