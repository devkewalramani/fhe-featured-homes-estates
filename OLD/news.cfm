<!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->

<!-- InstanceEndEditable -->
</HEAD>

<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0" >

<table border="0" align="center" >
<tr>
    <td>
	<table width="810" height="100" background="images/template_banner.jpg">
	<td width="52" align="left" valign="bottom">&nbsp;</td>
	<td width="739" align="left" valign="bottom">
	<font size="5" face="Arial Narrow" color="#669ACC">
	<!-- InstanceBeginEditable name="Banner_Title" -->
	FHE NEWS <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="news" datasource="custom">
select *
from dbo."news"
where id='#url.id#'
</cfquery>
<cfoutput query="news">
  <table width="100%"  border="0">
    <tr>
      <th scope="col"><div align="left"><font size="1">#dateformat(ndate,'mm/dd/yyy')# - <span class="style1"><font color="##0000FF">#ntitle#</font></span></font></div></th>
    </tr>
    <tr>
      <td><textarea cols="100" rows="20">#fhenews#</textarea></td>
    </tr>
  </table>
</cfoutput>
<!-- InstanceEndEditable -->
	  </font>
    </td>
  </tr>
	<tr>
	<td><div align="left"><img src="images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->