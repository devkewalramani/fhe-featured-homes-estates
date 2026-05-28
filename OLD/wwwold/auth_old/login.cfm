<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable --><meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- InstanceBeginEditable name="head" --><!-- InstanceEndEditable --><!-- InstanceBeginEditable name="Head" -->

<!-- InstanceEndEditable -->
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" bgcolor="#CCCCCC">
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	  <!-- InstanceBeginEditable name="body" -->
<cfoutput>#CGI.REQUEST_METHOD#</cfoutput>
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
    <cflocation URL="http://idx.4featuredhomes.com" addtoken="no">
    <cfelse>
    <!-- redirect the user back to the login page and display the error message-->
    <cflocation URL="login.cfm?Message=#URLEncodedFormat("Invalid Login and/or Password, Please Try Again")#&email=#form.Email#" addtoken="no">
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
    
<div align="center">
    <h2>FHE Member Login</h2>
    <cfif IsDefined('URL.Message')>
    <cfoutput><span style="Message">#Trim(URL.Message)#</span></cfoutput>
    <p>
    </cfif>
    
<cfoutput>
    <form name="ValidateUser" action="#CGI.script_name#" method="post">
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
    </tr>
    <tr>
    <td>Password:</td>
    <td>
    <cfoutput>
    <input type="password" name="Password" size="15" maxlength="255">
    </cfoutput>
    </td>
    </tr>
    <tr>
    <td colspan="2" align="center">
    <input type="submit" name="Submit" value="Submit">
    </td>
    </tr>
    </table>
    </form>
    *This site is for registered users. If you are not a currently a member, you may  <a href="registration.cfm">register here</a>
    </div>
</cfif>
<!-- InstanceEndEditable -->
    </td>
	</tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>

<!-- InstanceEnd -->