<html><!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
<head>
<!-- InstanceBeginEditable name="doctitle" -->
<title>.:Featured Homes &amp; Estates</title>
<!-- InstanceEndEditable -->
<link rel="stylesheet" href="main.css" type="text/css">
<!-- InstanceBeginEditable name="head" -->
<!-- InstanceEndEditable -->
</head>

<body>
<div id="pagecell1"> 
<img src="../images/FHE-Logo-RED-Eurostile.jpg" width="221" height="29">
<br> 
<img src="../images/FILLER.png">
<img alt="" src="../images/tl_curve_white.gif" height="6" width="6" id="tl">
<img alt="" src="../images/tr_curve_white.gif" height="6" width="6" id="tr"> 
<!--pagecell1-->
<!-- InstanceBeginEditable name="body" -->

 

<cfif CGI.REQUEST_METHOD is "Post">
  <!-- check to see that passwords match in case the user had javascript disabled-->
  <cfif form.Password neq form.Password2>
  The passwords you entered on the registration screen do not match. Please hit your browser's back button and try again.
  <cfabort>
  </cfif>
  <!--Check to make sure the username (the primary key) doesn't already exist.  If it does, make sure the user go back and enter a diferent username -->
  <cfquery name="CheckPK" datasource="#application.DSN#">
  Select username
  From dbo."user"
  Where username=<cfqueryparam value="#form.Username#" cfsqltype="cf_sql_varchar" maxlength="255">
  </cfquery>
  
    
  <cfif CheckPK.RecordCount GT 0>
  <cflocation URL="registration.cfm?Message=#URLEncodedFormat("the username you chose already exists, please choose a different username.")#&name=#URLEncodedFormat(form.FullName)#" addtoken="no">
  </cfif>
  <!--create salt for the password hash-->
  <cfset salt="">
  <cfloop index="i" from="1" to="12">
  <cfset salt=salt & chr(RandRange(65,90))>
  </cfloop>
  
<!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
  <cfquery name="adduser" datasource="#application.DSN#">
  insert into dbo."user"(username,salt,password,name,address,city,state,zip,email,homeph,workph,workext,cellph,months) values('#form.Username#','#salt#','#Hash(salt & form.Password)#','#form.FullName#','#form.address#','#form.city#','#form.state#','#form.zip#','#form.email#','#form.homeph#','#form.workph#','#form.workext#','#form.cellph#','#form.months#')
  </cfquery>
  
<cflocation URL="login.cfm?Message=#URLEncodedFormat("Profile successfully created. Please login below")#" addtoken="no">
  <cfelse>
  <cfparam name="form.FullName" default="">
  
<!-- Function that ensures passwords match and that they aren't blank-->
  <script language="javascript">
function formCheck()
{
if (document.FHERegistration.Password.value != document.FHERegistration.Password2.value){
alert("The passwords you entered do not match. Please reenter them.");
document.FHERegistration.Password.value='';
document.FHERegistration.Password2.value='';
return false;
}
if (document.FHERegistration.Password.value==""||document.FHERegistration.Password2.value==""){
alert("You can not leave either the password field blank.");
return false;
}
}
</script>
  <div align="center">
  <h2>FHE Member Registration</h2>
  <cfif IsDefined('URL.Message')>
  <cfoutput><span style="Message">#URL.Message#</span></cfoutput>
  <p>
  </cfif>
  
<cfoutput>
  <form name="FHERegistration" action="#CGI.SCRIPT_NAME#" method="post" onSubmit="return formCheck()">
  </cfoutput>
  <input type="hidden" name="FullName_required" value="You must supply your Name">
  <input type="hidden" name="Username_required" value="You must supply a Username">
  <input type="hidden" name="Password_required" value="You must supply a Password">
  <input type="hidden" name="Email_required" value="You must supply an Email Address">
  <table border="0">
    <tr><td width="133">Name:</td><td width="152"><cfoutput><input type="text" name="FullName" size="25" maxlength="100" value="#form.FullName#"></cfoutput></td></tr>
	<tr><td>Email:</td><td><input type="text" name="Email" size="25" maxlength="50"></td></tr>
    <tr><td>Username:</td><td><input type="text" name="Username" size="25" maxlength="50"></td></tr>
	<tr><td>Password:</td><td><input type="password" name="Password" size="25" maxlength="50"></td></tr>
    <tr><td>Confirm Password:</td><td><input type="password" name="Password2" size="25" maxlength="50"></td></tr>
	<tr><td>Address:</td><td><input type="text" name="Address" size="25" maxlength="50"></td></tr>
	<tr><td>City:</td><td><input type="text" name="City" size="25" maxlength="50"></td></tr>
    <tr><td>State:</td><td><input type="text" name="State" size="25" maxlength="50"></td></tr>
    <tr><td>Zip:</td><td><input type="text" name="Zip" size="25" maxlength="50"></td></tr>
    <tr><td>Home Phone:</td><td><input type="text" name="Homeph" size="25" maxlength="50"></td></tr>
    <tr><td>Cell Phone:</td><td><input type="text" name="Cellph" size="25" maxlength="50"></td></tr>
	<tr><td>Work Phone:</td><td><input type="text" name="Workph" size="25" maxlength="50"></td></tr>
    <tr><td>Work Extension:</td><td><input type="text" name="Workext" size="25" maxlength="50"></td></tr>
	<tr><td>When are you looking to buy?</td>
	  <td><select name="months">
	    <option value="N/A">N/A</option>
	    <option value="0-2">0-2 Months</option>
	    <option value="2-4">2-4 Months</option>
	    <option value="4-6">4-6 Months</option>
	    <option value="6 or more">6 Months or More</option>
	    </select></td></tr>
    <tr><td colspan="2" align="center"><input type="submit" name="submit" value="Register"></td></tr>
  </table>
  </form>
  </div>
</cfif>
 

<!-- InstanceEndEditable --> 
<div id="siteInfo">&copy;2003
Featured Homes &amp; Estates</div> 
<!--end pagecell1-->    
</div> 
</body>
<!-- InstanceEnd --></html>
