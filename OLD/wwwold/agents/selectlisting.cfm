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
    </td>
	</tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->