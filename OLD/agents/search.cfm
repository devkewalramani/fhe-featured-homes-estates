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
	<!-- InstanceBeginEditable name="Banner_Title" -->UPDATE LISTING<!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="listlistings" datasource="custom">
select *
from dbo."fhe_listings"
where agentid=#URL.agentid#
</cfquery>


<cfif listlistings.RecordCount eq 0>	
  <div align="center">No Listings Found
  </div>
<cfelse>  
<div align="center"><br>Please select which listing you want to update<br>
</div>
<cfoutput query="listlistings">
<table width="100%"  border="0" bgcolor="##CCCCCC">
  <tr bgcolor="##FFFFFF">
    <th width="41%" scope="col">&nbsp;</th>
    <th width="10%" scope="col"><font size="2" face="Verdana">FHE ID</font></th>
    <th width="10%" scope="col"><font size="2" face="Verdana">Price</font></th>
    <th width="39%" scope="col"><font size="2" face="Verdana">Address</font></th>
  </tr>
  <tr bgcolor="##FFFFFF">
    <td><font size="1" face="Verdana"><a href="uploadimage.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#">Update Images</a> | <a href="updatelisting.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#">Update Listing</a> | <font color="##669ACC"><a href="deletelisting.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#" target="_blank">Delete Listing</a></font></font></td>
    <td><font size="1" face="Verdana">#fhe_id#</font></td>
    <td><font size="1" face="Verdana">#list_price#</font></td>
    <td><font size="1" face="Verdana">#house_number# #street_name# #street_type# #city#, #state# #zip_code#</font></td>
  </tr>
</table>
<br>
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