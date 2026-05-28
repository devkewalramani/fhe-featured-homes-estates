<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Featured Homes &amp; Estates - Registration</TITLE>
<!-- InstanceEndEditable --><meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- InstanceBeginEditable name="head" --><!-- InstanceEndEditable --><!-- InstanceBeginEditable name="Head" -->

<!-- InstanceEndEditable -->
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" bgcolor="#CCCCCC">
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	  <!-- InstanceBeginEditable name="body" -->
 
<cfif CGI.REQUEST_METHOD is "Post">
    <!-- check to see that passwords match in case the user had javascript disabled-->
    <cfif form.Password neq form.Password2>
    The passwords you entered on the registration screen do not match. <br>Please hit your browser's back button and try again.
    <cfabort>
    </cfif>
    <!--Check to make sure the email (the primary key) doesn't already exist.  If it does, make sure the user go back and enter a diferent email -->
    <cfquery name="CheckPK" datasource="custom">
    Select email
    From dbo."user"
    Where email=<cfqueryparam value="#form.email#" cfsqltype="cf_sql_varchar" maxlength="255">
    </cfquery>
    
    
    <cfif CheckPK.RecordCount GT 0>
    <cflocation URL="registration.cfm?Message=#URLEncodedFormat("the address you entered already exists, please type a different email address.")#&name=#URLEncodedFormat(form.FullName)#" addtoken="no">
    </cfif>
    <!--create salt for the password hash-->
    <cfset salt="">
    <cfloop index="i" from="1" to="12">
    <cfset salt=salt & chr(RandRange(65,90))>
    </cfloop>
    
<!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
    <cfquery name="adduser" datasource="custom">
    insert into dbo."user"(email,salt,password,name,address,city,state,zip,eveningph,dayph,cellph,months,bedrooms,bathrooms,sqfoot,price,age,type,credit,ziplocation) values('#form.email#','#salt#','#Hash(salt & form.Password)#','#form.FullName#','#form.address#','#form.city#','#form.state#','#form.zip#','(#form.eveningph1#)#form.eveningph2#-#form.eveningph3#','(#form.dayph1#)#form.dayph2#-#form.dayph3# x#form.dayext#','(#form.cellph1#)#form.cellph2#-#form.cellph3#','#form.months#','#form.bedrooms#','#form.bathrooms#','#form.sqfoot#','#form.price#','#form.age#','#form.type#','#form.credit#','#form.ziplocation#')
    </cfquery>
    
<cflocation URL="login.cfm?ref=#URL.ref#&Message=#URLEncodedFormat("Profile successfully created. Please login below")#" addtoken="no">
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
          <h2><img src="Banner-Registration.jpg" width="774" height="185"></h2>
    <cfif IsDefined('URL.Message')>
    <cfoutput><span style="Message">#URL.Message#</span></cfoutput>
    <p>
    </cfif>
    
<cfoutput>
    <form name="FHERegistration" action="#CGI.SCRIPT_NAME#" method="post" onSubmit="return formCheck()">
    </cfoutput>
    <input type="hidden" name="FullName_required" value="You must supply your Name">
    <input type="hidden" name="Password_required" value="You must supply a Password">
    <input type="hidden" name="Email_required" value="You must supply an Email Address">
	<input type="hidden" name="dayph2_required" value="You must supply a daytime phone number">
	<input type="hidden" name="price_required" value="You must supply a price range">
  
            <table width="729" border="0" bgcolor="#CCCCCC">
              <tr bgcolor="#000066"> 
                <td width="240"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Minimum 
                  Bedrooms:</font></td>
                <td width="213"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Minimum 
                  Bathrooms:</font></td>
                <td width="262"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Minimum 
                  Sq Footage:</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <select name="bedrooms">
                    <option value="">Select One</option>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                    <option value="6 or more">6 or more</option>
                    <option value="Dont know">Dont Know</option>
                  </select></td>
                <td> <select name="bathrooms">
                    <option value="">Select One</option>
                    <option value="1">1</option>
                    <option value="1.5">1.5</option>
                    <option value="2">2</option>
                    <option value="2.5">2.5</option>
                    <option value="3">3</option>
                    <option value="3">3.5</option>
                    <option value="4">4</option>
                    <option value="4">4.5</option>
                    <option value="5">5</option>
                    <option value="5 or more">5 or more</option>
                    <option value="Dont know">Dont Know</option>
                  </select></td>
                <td> <select name="sqfoot">
                    <option value="">Select One</option>
                    <option value="Under 1,000">Under 1,000</option>
                    <option value="1,000 - 1,250">1,000 - 1,250</option>
                    <option value="1,250 - 1,500">1,250 - 1,500</option>
                    <option value="1,500 - 1,750">1,500 - 1,750</option>
                    <option value="1,750 - 2,000">1,750 - 2,000</option>
                    <option value="2,000 - 2,500">2,000 - 2,500</option>
                    <option value="2,500 - 3,000">2,500 - 3,000</option>
                    <option value="3,000 - 3,500">3,000 - 3,500</option>
                    <option value="3,500 - 4,000">3,500 - 4,000</option>
                    <option value="4,000 - 4,500">4,000 - 4,500</option>
                    <option value="4,500 - 5,000">4,500 - 5,000</option>
                    <option value="Over 5,000">Over 5,000</option>
                  </select></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Price 
                  Range: <font color="#FF0000">*</font> </font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Age 
                  of home:</font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Type:</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <select name="price">
                    <option value="">Select One</option>
                    <option value="$150,000 - $200,000">$150,000 - $200,000</option>
                    <option value="$200,000 - $250,000">$200,000 - $250,000</option>
                    <option value="$250,000 - $300,000">$250,000 - $300,000</option>
                    <option value="$300,000 - $350,000">$300,000 - $350,000</option>
                    <option value="$350,000 - $400,000">$350,000 - $400,000</option>
                    <option value="$400,000 - $500,000">$400,000 - $500,000</option>
                    <option value="$500,000 - $600,000">$500,000 - $600,000</option>
                    <option value="$600,000 - $700,000">$600,000 - $700,000</option>
                    <option value="$700,000 - $800,000">$700,000 - $800,000</option>
                    <option value="$800,000 - $900,000">$800,000 - $900,000</option>
                    <option value="$900,000 - $1,000,000">$900,000 - $1,000,000</option>
                    <option value="Over $1,000,000">Over $1,000,000</option>
                  </select></td>
                <td> <select name="age">
                    <option value="">Select One</option>
                    <option value="Age not important">Age not important</option>
                    <option value="New">New</option>
                    <option value="Under 10 years">Under 10 years</option>
                    <option value="Over 10 years">Over 10 years</option>
                  </select></td>
                <td> <select name="type">
                    <option value="">Select One</option>
                    <option value="Single Family Home">Single Family Home</option>
                    <option value="Townhome">Townhome</option>
                    <option value="Condominium">Condominium</option>
                    <option value="Other">Other</option>
                  </select></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3" bgcolor="#000066"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">What 
                  best describes your credit history?</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <select name="credit">
                    <option value="">Select One</option>
                    <option value="Excellent">Excellent</option>
                    <option value="Good">Good</option>
                    <option value="Fair">Fair</option>
                    <option value="Poor">Poor</option>
                  </select></td>
                <td></td>
                <td></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td colspan="3"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Where 
                  are you looking for a home?<br>
                  Please enter the zip code</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <input type="text" name="ziplocation" size="10" maxlength="10"></td>
                <td></td>
                <td></td>
              </tr>
              
              <tr bgcolor="#000066"> 
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Name: 
                  <font color="#FF0000">*</font></font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Email: 
                  <font color="#FF0000">*</font></font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Address:</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td><font size="2" face="Arial, Helvetica, sans-serif"><cfoutput> 
                    <input type="text" name="FullName" size="25" maxlength="100" value="#form.FullName#">
                  </cfoutput></font></td>
                <td> <font size="2" face="Arial, Helvetica, sans-serif"> 
                  <input type="text" name="Email" size="25" maxlength="50">
                  </font></td>
                <td> <font size="2" face="Arial, Helvetica, sans-serif"> 
                  <input type="text" name="Address" size="25" maxlength="50">
                  </font></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">City:</font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">State:</font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Zip:</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <input type="text" name="City" size="25" maxlength="50"> 
                <td> <select name="State" width="15">
                    <option value="">--</option>
                    <option value="AA">AA</option>
                    <option value="AE">AE</option>
                    <option value="AK">AK</option>
                    <option value="AL">AL</option>
                    <option value="AP">AP</option>
                    <option value="AR">AR</option>
                    <option value="AS">AS</option>
                    <option value="AZ">AZ</option>
                    <option value="CA">CA</option>
                    <option value="CO">CO</option>
                    <option value="CT">CT</option>
                    <option value="DC">DC</option>
                    <option value="DE">DE</option>
                    <option value="FL">FL</option>
                    <option value="FM">FM</option>
                    <option value="GA">GA</option>
                    <option value="GU">GU</option>
                    <option value="HI">HI</option>
                    <option value="IA">IA</option>
                    <option value="ID">ID</option>
                    <option value="IL">IL</option>
                    <option value="IN">IN</option>
                    <option value="KS">KS</option>
                    <option value="KY">KY</option>
                    <option value="LA">LA</option>
                    <option value="MA">MA</option>
                    <option value="MD">MD</option>
                    <option value="ME">ME</option>
                    <option value="MH">MH</option>
                    <option value="MI">MI</option>
                    <option value="MN">MN</option>
                    <option value="MO">MO</option>
                    <option value="MP">MP</option>
                    <option value="MS">MS</option>
                    <option value="MT">MT</option>
                    <option value="NC">NC</option>
                    <option value="ND">ND</option>
                    <option value="NE">NE</option>
                    <option value="NH">NH</option>
                    <option value="NJ">NJ</option>
                    <option value="NM">NM</option>
                    <option value="NV">NV</option>
                    <option value="NY">NY</option>
                    <option value="OH">OH</option>
                    <option value="OK">OK</option>
                    <option value="OR">OR</option>
                    <option value="PA">PA</option>
                    <option value="PR">PR</option>
                    <option value="PW">PW</option>
                    <option value="RI">RI</option>
                    <option value="SC">SC</option>
                    <option value="SD">SD</option>
                    <option value="TN">TN</option>
                    <option value="TX">TX</option>
                    <option value="UT">UT</option>
                    <option value="VA">VA</option>
                    <option value="VI">VI</option>
                    <option value="VT">VT</option>
                    <option value="WA">WA</option>
                    <option value="WI">WI</option>
                    <option value="WV">WV</option>
                    <option value="WY">WY</option>
                  </select></td>
                <td> <input type="text" name="Zip" size="25" maxlength="50"></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Password: 
                  <font color="#FF0000">*</font></font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Confirm 
                  Password: <font color="#FF0000">*</font></font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">&nbsp;</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td> <input type="password" name="Password" size="25" maxlength="50"></td>
                <td> <input type="password" name="Password2" size="25" maxlength="50"></td>
                <td></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Day 
                  Time Phone: <font color="#FF0000">*</font></font> </td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Cell 
                  Phone:</font></td>
                <td><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">Evening 
                  Phone:</font></td>
              <tr bgcolor="#CCCCCC"> 
                <td>&nbsp;( 
                  <input type="text" name="dayph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="dayph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="dayph3" size="4" maxlength="4">
                  <br>
                  x 
                  <input type="text" name="dayext" size="10" maxlength="10"></td>
                <td valign="top">( 
                  <input type="text" name="cellph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="cellph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="cellph3" size="4" maxlength="4"></td>
                <td valign="top">( 
                  <input type="text" name="eveningph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="eveningph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="eveningph3" size="4" maxlength="4"></td>
              </tr>
              <tr bgcolor="#000066"> 
                <td colspan="3"><font color="#FFFFFF" size="2" face="HelveticaNeue LightCond">When are you looking to 
                  buy?</font></td>
              </tr>
              <tr bgcolor="#CCCCCC"> 
                <td colspan="3"> 
                  <select name="months">
                    <option value="N/A">N/A</option>
                    <option value="0-2">0-2 Months</option>
                    <option value="2-4">2-4 Months</option>
                    <option value="4-6">4-6 Months</option>
                    <option value="6 or more">6 Months or More</option>
                  </select>
                </td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3" align="center"><input type="submit" name="submit" value="Register"></td>
              </tr>
            </table>
  
</form>
  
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