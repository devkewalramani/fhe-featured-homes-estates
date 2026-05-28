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
	<!-- InstanceBeginEditable name="Banner_Title" -->MEMBER LOGIN <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->

<div align="left">
    <h2>
      <cfif IsDefined("URL.Message")>
        <cfoutput><font size="1"><b>#URL.Message#</b></font></cfoutput>
      </cfif>
</h2>
<hr>
<div align="left"><font face="Verdana" size="2">-> EXISTING MEMBERS LOG IN HERE</font></div>
<cfform action="login2.cfm?ref=#URL.ref#" method="post" >
<cfif IsDefined("URL.UserName")>
Email Address:<cfinput type="Text" required="Yes" message="Please Enter a User Name" name="UserName" value="#URL.UserName#">
<cfelse>
Email Address:<cfinput type="Text" required="Yes" message="Please Enter a User Name" name="UserName" >
</cfif>
Password:<cfinput type="Password" required="Yes" message="Please Enter a Password" name="Password">
<input type="submit" value="Login!">
</cfform>
 <hr>
  <div align="left"><font face="Verdana" size="2">-> NEW TO FHE? PLEASE FILL OUT THE FORM BELOW</font></div><br>
  <cfoutput>
  <iframe align="left" src='registration.cfm?ref=#URL.ref#' name="featured"  width="746" height="600" marginwidth="0" marginheight="0" scrolling="no" frameborder="0" id="featured">
</iframe>
</cfoutput>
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