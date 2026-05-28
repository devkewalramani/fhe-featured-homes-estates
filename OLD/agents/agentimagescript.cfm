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
	<!-- InstanceBeginEditable name="Banner_Title" -->IMAGE SAVED<!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->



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
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->