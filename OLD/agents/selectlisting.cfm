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
	<!-- InstanceBeginEditable name="Banner_Title" -->MANAGE IMAGES <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="countlistings" datasource="custom">
select count(*) as count
from dbo."fhe_listings"
where agentid=#URL.agentid# and image_upload='no'
</cfquery>


<cfif countlistings.count eq 0>	
  <div align="center">No Listings Found
  </div>
<cfelse>  
<cfquery name="selectlisting" datasource="custom">
select *
from dbo."fhe_listings"
where agentid=#URL.agentid# and image_upload='no'
</cfquery>
<cfoutput query="selectlisting">
<div align="center"><br>Please select which listing to add images to...<br>
</div>
<table width="100%"  border="0" bgcolor="##CCCCCC">
  <tr bgcolor="##FFFFFF">
    <th scope="col">&nbsp;</th>
    <th scope="col">FHE ID</th>
    <th scope="col">Price</th>
    <th scope="col">Address</th>
  </tr>
  <tr bgcolor="##FFFFFF">
    <td><a href="uploadimage.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#">SELECT</a></td>
    <td>#fhe_id#</td>
    <td>#list_price#</td>
    <td>#house_number# #street_name# #street_type# #city#, #state# #zip_code#</td>
  </tr>
</table>
</cfoutput>
</cfif>
<!-- InstanceEndEditable -->
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->