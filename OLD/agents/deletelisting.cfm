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
    <td bgcolor="#FFFFCD">
	<table width="810" height="100" background="../images/template_banner.jpg">
	<td width="52" align="left" valign="bottom">&nbsp;</td>
	<td width="739" align="left" valign="bottom">
	<font size="5" face="Arial Narrow" color="#669ACC">
	<!-- InstanceBeginEditable name="Banner_Title" -->DELETE LISTING <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
	<div align="right"><font size="2" face="Verdana"><a href="http://www.4featuredhomes.com">HOME</a> | <a href="http://www.4featuredhomes.com/aboutus.cfm">ABOUT US</a> | <a href="http://www.4featuredhomes.com/contactus.cfm">CONTACT US</a> </font></div>    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->

<cfset attributes.directory="c:\Inetpub\wwwroot\houses\#url.fhe_id#">
<cfparam name="Attributes.level" default=0>

<cfif not isDefined("request.directoryList")>
	<cfset request.directoryList="#attributes.directory#">
</cfif>

<cfdirectory action="LIST" directory="#attributes.directory#" name="dir">

<cfloop query="dir">
	<cfif dir.name is not "." and dir.name is not ".." and dir.type is "dir">
		<cfset request.directoryList=listAppend(request.directoryList,attributes.directory & "\" & dir.name)>
		<!--- Delete all of the files --->
		<cfdirectory action="LIST" directory="#attributes.directory#\#dir.name#" name="files">
		<cfset path="#attributes.directory#\#dir.name#\">
		
		<cfloop query="files">
			<cfif type eq "file">
				<cffile action="DELETE" file="#path##name#">
			</cfif>
		</cfloop>
		<cf_emernet_deltree
			level="#evaluate(attributes.level + 1)#"
			directory="#attributes.directory#\#dir.name#">
	</cfif>
</cfloop>

<cfif attributes.level eq 0>
	<cfset request.directoryList=listSort(request.directoryList,"TextNoCase","DESC")>
	<cfloop list="#request.directoryList#" index="dir">
		<cfdirectory action="LIST" directory="#dir#" name="files">
		<cfset path="#dir#\">
		
		<cfloop query="files">
			<cfif type eq "file">
				<cffile action="DELETE" file="#path##name#">
			</cfif>
		</cfloop>
		<!--- Delete each directory --->
		<cfdirectory action="DELETE" directory="#dir#">
	</cfloop>
</cfif>

<cfquery name="delete" datasource="custom">
delete from fhe_listings where fhe_id='#url.fhe_id#' and agentid='#url.agentid#'
</cfquery>

<cfoutput>
<table align="center">
<tr>
<td colspan="2"><div align="center"><font size="2" face="Verdana">Listing information and Images for #url.fhe_id# has been deleted!</font></div></td>
</tr>
<tr>
<td><div align="center"><a href=""><img src="./images/close.jpg" border="0"  onClick="window.close()"></a></div></td>
</tr>
</table>
</cfoutput>
<!-- InstanceEndEditable -->
	  </font>
    </td>
  </tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->