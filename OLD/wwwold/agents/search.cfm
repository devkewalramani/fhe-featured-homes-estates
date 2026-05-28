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
    <td width="774" height="100%" bgcolor="#FFFFFF">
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
    <th width="30%" scope="col">&nbsp;</th>
    <th width="10%" scope="col">FHE ID</th>
    <th width="11%" scope="col">Price</th>
    <th width="49%" scope="col">Address</th>
  </tr>
  <tr bgcolor="##FFFFFF">
    <td><a href="uploadimage.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#">Update Images</a> | <a href="updatelisting.cfm?fhe_id=#fhe_id#&agentid=#url.agentid#">Update Listing</a></td>
    <td>#fhe_id#</td>
    <td>#list_price#</td>
    <td>#house_number# #street_name# #street_type# #city#, #state# #zip_code#</td>
  </tr>
</table>
<br>
</cfoutput>
</cfif>
<!-- InstanceEndEditable -->
    </td>
	</tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->