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
	<!-- InstanceBeginEditable name="Banner_Title" -->ZIP CODE LOOKUP <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="citylookup" datasource="custom">
SELECT zipcode, City
FROM dbo.zipcode
WHERE "State" = '#FORM.state#'
ORDER BY City ASC
</cfquery>

  <table width="525"  border="0" bgcolor="##993300">
    <tr bgcolor="##FFFFFF">
      <th width="286" bgcolor="#FFFFFF" scope="col"><font size="2" face="Verdana">CITY</font></th>
      <th width="104" bgcolor="#FFFFFF" scope="col"><font size="2" face="Verdana">ZIP CODE </font></th>
    </tr>
	<cfoutput query="citylookup" >
    <tr bgcolor="##FFFFFF">
      <td><font size="1" face="Verdana">#city#</font></td>
      <td><font size="1" face="Verdana">#zipcode#</font></td>
    </tr>
	</cfoutput>
  </table>


<!-- InstanceEndEditable -->
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->