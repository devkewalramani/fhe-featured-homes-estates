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
	<table width="810" height="100" background="../images/template_banner.jpg">
	<td width="52" align="left" valign="bottom">&nbsp;</td>
	<td width="739" align="left" valign="bottom">
	<font size="5" face="Arial Narrow" color="#669ACC">
	<!-- InstanceBeginEditable name="Banner_Title" -->SEARCH RESULTS <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="search" datasource="custom">
Select * 
from dbo.agent
where lname='#form.lname#' and active = 'no'
order by lname ASC
</cfquery>

  <table width="800"  border="0">
    <tr>
	  <th scope="col">Agent ID</th>
      <th scope="col">Last Name </th>
      <th scope="col">First Name </th>
      <th scope="col">Business ph </th>
      <th scope="col">Email</th>
      <th scope="col">&nbsp;</th>
    </tr>
	<cfoutput query="search">
    <tr>
	  <td>#agentid#</td>
      <td>#lname#</td>
      <td>#fname#</td>
      <td>#businessph#</td>
      <td>#email#</td>
      <td><a href="activateaccount.cfm?agentid=#agentid#" target="_blank">Activate</a></td>
    </tr>
	</cfoutput>
  </table>

<!-- InstanceEndEditable -->
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->