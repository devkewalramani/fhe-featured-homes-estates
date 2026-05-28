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
<cfif IsDefined("url.code") and #url.code# eq '1'>

<cfquery name="updateagent" datasource="custom">
UPDATE agent SET fname='#form.fname#',lname='#form.lname#',businessph='#form.businessph#',ext='#form.ext#',cellph='#form.cellph#',fax='#form.fax#',email='#form.email#',company='#form.company#',company_address='#form.company_address#',city='#form.city#',state='#form.state#',zip='#form.agent_zip#',type='#form.type#',license='#form.license#',website='#form.website#',zip1='#form.zip1#',zip2='#form.zip2#',zip3='#form.zip3#',leads='#form.leads#' where agentid='#form.agentid#'
</cfquery>

<cfelseif IsDefined("url.code") and #url.code# eq '2'>

<cfquery name="updateagent" datasource="custom">
UPDATE agent SET fname='#form.fname#',lname='#form.lname#',businessph='#form.businessph#',ext='#form.ext#',cellph='#form.cellph#',fax='#form.fax#',email='#form.email#',type='#form.type#',website='#form.website#' where agentid='#form.agentid#'
</cfquery>

<cfelseif IsDefined("url.code") and #url.code# eq '3'>

<cfquery name="updateagent" datasource="custom">
UPDATE agent SET fname='#form.fname#',lname='#form.lname#',businessph='#form.businessph#',ext='#form.ext#',cellph='#form.cellph#',fax='#form.fax#',email='#form.email#',type='#form.type#',website='#form.website#' where agentid='#form.agentid#'
</cfquery>

</cfif>

<table align="center">
<tr>
<td colspan="2"><div align="center">Your profile has been updated </div></td>
</tr>
<tr>
<td> <a href=""><img src="./images/close.jpg" border="0"  onClick="window.close()"></a><br></td>
</tr>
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