<!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->

<style type="text/css">
<!--
.style1 {color: #FFFFFF}
-->
</style>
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
	<!-- InstanceBeginEditable name="Banner_Title" -->SEARCH RESULTS<!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->


<!--determine which kind of search-->


<cfif IsDefined ('URL.search') and #url.search# eq "1">
<cfquery name="fheidlookup" datasource="custom">
select *
from dbo."fhe_listings"
where fhe_id='#form.fhe_id#'
</cfquery>
<cfset type='1'>

<cfelseif IsDefined ('URL.search') and #url.search# eq "2"> 

<cfif IsDefined ('URL.state')>
<cfset query="where state='#URL.state#' ">
</cfif>

<cfif IsDefined ('form.state')>
<cfset query="where state='#form.state#' ">
</cfif>

<cfif #form.type# neq "">
<cfset #query#=#query# & "and property_style='#form.type#' ">
<cfelse>
<cfset #query#=#query# & "and property_style like '%' ">
</cfif>

<cfif #form.city# neq "">
<cfset #query#=#query# & "and city='#form.city#' ">
<cfelse>
<cfset #query#=#query# & "and city like '%' ">
</cfif>

<cfif #form.price1# neq "" and #form.price2# neq "">
<cfset #query#=#query# & "and list_price between '#form.price1#' and '#form.price2#' ">
<cfelseif #form.price1# neq "" and #form.price2# eq "" >
<cfset #query#=#query# & "and list_price >= '#form.price1#' ">
<cfelseif #form.price1# eq "" and #form.price2# neq "" >
<cfset #query#=#query# & "and list_price <= '#form.price2#' ">
<cfelse>
<cfset #query#=#query# & "and list_price like '%' ">
</cfif>

<cfif #form.bedrooms# neq "">
<cfset #query#=#query# & "and num_beds >= '#form.bedrooms#' ">
<cfelse>
<cfset #query#=#query# & "and num_beds like '%' ">
</cfif>

<cfif #form.bathrooms# neq "">
<cfset #query#=#query# & "and num_baths >= '#form.bathrooms#' ">
<cfelse>
<cfset #query#=#query# & "and num_baths like '%' ">
</cfif>

<cfif #form.garage# neq "">
<cfset #query#=#query# & "and garage='#form.garage#' ">
<cfelse>
<cfset #query#=#query# & "and garage like '%' ">
</cfif>

<cfif #form.pool# neq "">
<cfset #query#=#query# & "and pool='#form.pool#' ">
<cfelse>
<cfset #query#=#query# & "and pool like '%' ">
</cfif>

<cfif #form.waterfront# neq "">
<cfset #query#=#query# & "and water='#form.waterfront#' ">
<cfelse>
<cfset #query#=#query# & "and water like '%' ">
</cfif>


<cfquery name="fheidlookup" datasource="custom">
select *
from dbo."fhe_listings"
#PreserveSingleQuotes(query)#
</cfquery>

<cfset type='2'>
</cfif>


<!--If searching by house id number-->
<cfif #type# eq '1' and #fheidlookup.RecordCount# eq '1'>
<cfoutput>
<table width="100%"  border="0">
  <tr>
    <th bgcolor="##669ACC" scope="col"><span class="style1">MATCHES FOUND #fheidlookup.RecordCount#</span></th>
  </tr>
  <tr>
    <td>&nbsp;</td>
  </tr>
</table>
</cfoutput> 
<BR>
<cfoutput query="fheidlookup">
<table width="555"  border="0" align="center" bgcolor="##CCCCCC">
  <tr>
    <th width="26%" rowspan="4" bgcolor="##FFFFFF" scope="col">
	<a href="/auth1/details.cfm?fhe_id=#fhe_id#" target="_blank"><img src="./houses/#fhe_id#/#fhe_id#_1.jpg" alt="No Image Available" width="129" height="86" border="0"></a></th>
    <th colspan="3" scope="col"><div align="left">$#Numberformat(list_price)# Located in #city# (#zip_code#)</div></th>
  </tr>
  <tr>
    <td colspan="2">Type: #property_style#</td>
    <td width="25%">&nbsp;</td>
  </tr>
  <tr>
    <td width="24%">#num_beds# Bedrooms</td>
    <td width="25%">&nbsp;</td>
    <td>Approx: #sq_feet_heated# sq ft</td>
  </tr>
  <tr>
    <td>#num_baths# Bathrooms</td>
    <td>&nbsp;</td>
    <td>Built: #yr_built#</td>
  </tr>
  <tr>
    <td><strong>FHE##: #fhe_id#</strong></td>
    <td></td>
    <td>&nbsp;</td>
    <td><font size="-1" ><strong><a href="/auth1/details.cfm?fhe_id=#fhe_id#" target="_blank">MORE INFO &gt;&gt;</a></strong> </font></td>
  </tr>
</table>
<br>
</cfoutput>
</cfif>



<!--if searching by critea-->
<cfif #type# eq '2'>
<cfoutput>
<table width="100%"  border="0">
  <tr>
    <th bgcolor="##669ACC" scope="col"><span class="style1">MATCHES FOUND #fheidlookup.RecordCount#  </span></th>
  </tr>
  <tr>
    <td>&nbsp;</td>
  </tr>
</table>
</cfoutput>
<BR>
<cfoutput query="fheidlookup">
<table width="555"  border="0" align="center" bgcolor="##CCCCCC">
  <tr>
    <th width="26%" rowspan="4" bgcolor="##FFFFFF" scope="col">
	<a href="/auth1/details.cfm?fhe_id=#fhe_id#" target="_blank"><img src="./houses/#fhe_id#/#fhe_id#_1.jpg" alt="No Image Available" width="129" height="86" border="0"></a></th>
    <th colspan="3" scope="col"><div align="left">$#Numberformat(list_price)# Located in #city# (#zip_code#)</div></th>
  </tr>
  <tr>
    <td colspan="2">Type: #property_style#</td>
    <td width="25%">&nbsp;</td>
  </tr>
  <tr>
    <td width="24%">#num_beds# Bedrooms</td>
    <td width="25%">&nbsp;</td>
    <td>Approx: #sq_feet_heated# sq ft</td>
  </tr>
  <tr>
    <td>#num_baths# Bathrooms</td>
    <td>&nbsp;</td>
    <td>Built: #yr_built#</td>
  </tr>
  <tr>
    <td><strong>FHE##: #fhe_id#</strong></td>
    <td></td>
    <td>&nbsp;</td>
    <td><font size="-1" ><strong><a href="/auth1/details.cfm?fhe_id=#fhe_id#" target="_blank">MORE INFO &gt;&gt;</a></strong> </font></td>
  </tr>
</table>
<br>
</cfoutput>
</cfif>


<!--no hits-->

<cfif #fheidlookup.RecordCount# eq 0>
<BR>
<table width="100%"  border="0">
  <tr>
    <th bgcolor="#669ACC" scope="col"><span class="style1">NO MATCHES FOUND</span></th>
  </tr>
  <tr>
    <td>&nbsp;</td>
  </tr>
</table>
</cfif>
<hr align="center" width="100%" noshade>


<!-- InstanceEndEditable -->
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->