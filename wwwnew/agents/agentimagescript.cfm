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



<cfset filefield="file1">

<cfcache action="flush">
<cfset imagedir="d:\Inetpub\wwwroot\agents\agentimage\" & #form.agentid#>

<cflock name="dir_lock" type="readonly" timeout="30">
<cfdirectory action="list" name="dir_check" directory="d:\Inetpub\wwwroot\agents\agentimage\">
</cflock>
 
<!-- Check to see if the directory exists-->
<cfset dir_exists='n'>

<cfoutput query="dir_check">
<cfif dir_check.Name eq #form.agentid#>
<cfset dir_exists='y'>
</cfif>
</cfoutput>


<cfif dir_exists eq 'y'>

<cfset filename=#form.agentid# & ".jpg">
<cfset imagefile=#imagedir# & "\" & #filename#>
<cffile action="upload" filefield=#filefield# destination=#imagefile#  nameconflict="overwrite">
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>

<cfelse>

<cflock name="dir_lock" type="exclusive" timeout="30">
<cfdirectory action="create" directory="#imagedir#">
</cflock>
<cfset filename=#form.agentid# & ".jpg">
<cfset imagefile=#imagedir# & "\" & #filename#>
<cffile action="upload" filefield=#filefield# destination=#imagefile# nameconflict="overwrite">
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>

</cfif>


<table align="center">
<tr>
<td colspan="2"><div align="center">Image saved </div></td>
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