<!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<title>.:Featured Homes &amp; Estates</title>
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
	<!-- InstanceBeginEditable name="Banner_Title" -->
	MEMBER LOGIN <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->

<cfif CGI.REQUEST_METHOD is "Post">
  <cfquery name="ValidateUser" datasource="#application.DSN#">
  Select name,salt,password
  from dbo."user"
  where email= <cfqueryparam value="#form.Email#" cfsqltype="cf_sql_varchar" maxlength="255">
  </cfquery>
  
<!-- if the login is successful, log the user in. otherwise, redirect them back ti the login.cfm page -->
  <cfif (ValidateUser.RecordCount eq 1) and (ValidateUser.password is Hash(ValidateUser.salt & form.password))>
  <!-- set session.LoggedIn to true, logging the user in -->
  <cflock name="sLogin_Lock" timeout="30" type="exclusive">
  <cfset session.LoggedIn = true>
  <cfset session.name=ValidateUser.name>
  </cflock>
  <!-- redirect the user to the referring page from idx search page-->
 <cfoutput><cflocation URL="details.cfm?fhe_id=#url.fhe_id#" addtoken="no"></cfoutput> 
  <cfelse>
  <!-- redirect the user back to the login page and display the error message-->
  <cflocation URL="login.cfm?Message=#URLEncodedFormat("Invalid Login and/or Password, Please Try Again")#&email=#form.Email#&fhe_id=#url.fhe_id#" addtoken="no">
  </cfif>
  
<cfelse>
  <cfparam name="form.Email" default="">
  
<cfif IsDefined('cookie.Email')>
  <cfset form.Email = cookie.Email>
  </cfif>
  
<!-- If there was an invalid login, reuse the email address -->
  <cfif IsDefined('URL.Email')>
  <cfset form.Email=URL.Email>
  </cfif>
  
<div align="left">
  <cfif IsDefined('URL.Message')>
  <cfoutput><font face="Verdana" size="2"><span style="Message">#Trim(URL.Message)#</span></font></cfoutput>
  </cfif>
<hr>
<div align="left"><font face="Verdana" size="2">-> EXISTING MEMBERS LOG IN HERE</font></div>
<cfoutput>
  <form name="ValidateUser" action="#CGI.script_name#?fhe_id=#url.fhe_id#" method="post">
  </cfoutput>
  <input type="hidden" name="Email_required" value="You must supply your email address">
  <input type="hidden" name="Password_required" value="You must supply a password">
  <table border="0">
  <tr>
  <td>Email Address:</td>
  <td>
  <cfoutput>
  <input type="text" name="Email" size="15" maxlength="255" value="#form.Email#">
  </cfoutput>
  </td>
  <td>Password:</td>
  <td>
  <cfoutput>
  <input type="password" name="Password" size="15" maxlength="255">
  </cfoutput>
  </td>
  <td colspan="2" align="center">
  <input type="submit" name="Submit" value="Submit">
  </td>
  </tr>
  </table>
  </form>
  <hr>
  <div align="left"><font face="Verdana" size="2">-> NEW TO FHE? PLEASE FILL OUT THE FORM BELOW</font></div><br>
  <cfoutput>
  <iframe  align="left" src='registration.cfm?fhe_id=#url.fhe_id#' name="featured"  width="746" height="650" marginwidth="0" marginheight="0" scrolling="no" frameborder="0" id="featured">
</iframe>
</cfoutput>
  </div>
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