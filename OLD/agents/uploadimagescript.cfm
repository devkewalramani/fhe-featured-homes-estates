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
	<!-- InstanceBeginEditable name="Banner_Title" -->IMAGE SAVED <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfif IsDefined ('form.file1')>
<cfset imagenum="1">
<cfset filefield="file1">
<cfelseif IsDefined ('form.file2')>
<cfset imagenum="2">
<cfset filefield="file2">
<cfelseif IsDefined ('form.file3')>
<cfset imagenum="3">
<cfset filefield="file3">
<cfelseif IsDefined ('form.file4')>
<cfset imagenum="4">
<cfset filefield="file4">
<cfelseif IsDefined ('form.file5')>
<cfset imagenum="5">
<cfset filefield="file5">
<cfelseif IsDefined ('form.file6')>
<cfset imagenum="6">
<cfset filefield="file6">
<cfelseif IsDefined ('form.file7')>
<cfset imagenum="7">
<cfset filefield="file7">
<cfelseif IsDefined ('form.file8')>
<cfset imagenum="8">
<cfset filefield="file8">
<cfelseif IsDefined ('form.file9')>
<cfset imagenum="9">
<cfset filefield="file9">
<cfelseif IsDefined ('form.file10')>
<cfset imagenum="10">
<cfset filefield="file10">
</cfif>



<cfcache action="flush">
<cfset housedir="d:\Inetpub\wwwroot\houses\" & #form.fhe_id#>

<cflock name="dir_lock" type="readonly" timeout="30">
<cfdirectory action="list" name="dir_check" directory="d:\Inetpub\wwwroot\houses\">
</cflock>
 
<!-- Check to see if the directory exists-->
<cfset dir_exists='n'>

<cfoutput query="dir_check">
<cfif dir_check.Name eq #form.fhe_id#>
<cfset dir_exists='y'>
</cfif>
</cfoutput>


<cfif dir_exists eq 'y'>

<cfset filename=#form.fhe_id# & "_" & #imagenum# & ".jpg">
<cfset imagefile=#housedir# & "\" & #filename#>
<cffile action="upload" filefield=#filefield# destination=#imagefile#  nameconflict="overwrite">
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>

<cfelse>

<cflock name="dir_lock" type="exclusive" timeout="30">
<cfdirectory action="create" directory="#housedir#">
</cflock>
<cfset filename=#form.fhe_id# & "_" & #imagenum# & ".jpg">
<cfset imagefile=#housedir# & "\" & #filename#>
<cffile action="upload" filefield=#filefield# destination=#imagefile# nameconflict="overwrite">
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>

</cfif>



<cfquery name="upload_image" datasource="custom">
update fhe_listings set image_upload='yes' where fhe_id=#form.fhe_id#
</cfquery>

<div align="center"><br>
  Image Saved
    <br>
    <br>
    <a href=""><img src="./images/close.jpg" border="0"  onClick="window.close()"></a><br>
  
</div>
	  <!-- InstanceEndEditable -->
	  </font>
    </td>
	</tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->