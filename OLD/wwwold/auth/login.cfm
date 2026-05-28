<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->
<!-- InstanceBeginEditable name="head" --><!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="Head" -->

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

<div align="center">
    <h2>FHE Member Login</h2>
<p>
<cfif IsDefined("URL.Message")>
<cfoutput><b>#URL.Message#</b></cfoutput>
</cfif>

<cfform action="login2.cfm?ref=#URL.ref#" method="post" >

<cfif IsDefined("URL.UserName")>
	<b>Email Address:</b> <cfinput type="Text" required="Yes" message="Please Enter a User Name" name="UserName" value="#URL.UserName#">
<cfelse>
	<b>Email Address:</b> <cfinput type="Text" required="Yes" message="Please Enter a User Name" name="UserName" >
</cfif>
<p>
<b>Password:</b> <cfinput type="Password" required="Yes" message="Please Enter a Password" name="Password"><p>

<input type="submit" value="Login!">

</cfform>
<cfoutput>
*This site is for registered users. If you are not a currently a member, you may  <a href="registration.cfm?ref=#URL.ref#">register here</a>
</cfoutput>
</font>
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