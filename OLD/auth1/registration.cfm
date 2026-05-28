 
<HEAD>
<TITLE>Featured Homes &amp; Estates - Registration</TITLE>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" cellpadding="0" cellspacing="0" bordercolor="#FFFFFF" bgcolor="#CCCCCC">
  <tr> 
    <td width="774" height="100%" bordercolor="#FFFFFF" bgcolor="#FFFFFF"> 
      <cfif CGI.REQUEST_METHOD is "Post">
        <!-- check to see that passwords match in case the user had javascript disabled-->
        <cfif form.Password neq form.Password2>
          The passwords you entered on the registration screen do not match. <br>
          Please hit your browser's back button and try again. 
          <cfabort>
        </cfif>
        <!--Check to make sure the email (the primary key) doesn't already exist.  If it does, make sure the user go back and enter a diferent email -->
        <cfquery name="CheckPK" datasource="custom">
        Select email From dbo."user" Where email= 
        <cfqueryparam value="#form.email#" cfsqltype="cf_sql_varchar" maxlength="255">
        </cfquery>
        <cfif CheckPK.RecordCount GT 0>
          <cflocation URL="registration.cfm?fhe_id=#url.fhe_id#&Message=#URLEncodedFormat("the address you entered already exists, please type a different email address.")#&name=#URLEncodedFormat(form.FullName)#" addtoken="no">
        </cfif>
        <!--create salt for the password hash-->
        <cfset salt="">
        <cfloop index="i" from="1" to="12">
          <cfset salt=salt & chr(RandRange(65,90))>
        </cfloop>
        <!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
        <cfquery name="adduser" datasource="custom">
        insert into dbo."user"(email,salt,password,name,address,city,state,zip,eveningph,dayph,cellph,months,bedrooms,bathrooms,sqfoot,price,age,type,credit,ziplocation) 
        values('#form.email#','#salt#','#Hash(salt & form.Password)#','#form.FullName#','#form.address#','#form.city#','#form.state#','#form.zip#','(#form.eveningph1#)#form.eveningph2#-#form.eveningph3#','(#form.dayph1#)#form.dayph2#-#form.dayph3# 
        x#form.dayext#','(#form.cellph1#)#form.cellph2#-#form.cellph3#','#form.months#','#form.bedrooms#','#form.bathrooms#','#form.sqfoot#','#form.price#','#form.age#','#form.type#','#form.credit#','#form.ziplocation#') 
        </cfquery>
<cfoutput>	
<cfquery name="agentlookup" datasource="custom">
select agentid
from dbo."fhe_listings"
where fhe_id="#url.fhe_id#"
</cfquery>

<cfquery name="getagentemail" datasource="custom">
select email
from dbo."agent"
where agentid="#agentlookup.agentid#"
</cfquery>
		
<cfmail to="#getagentemail.email#"  from="FHE LEADS" subject="NEW LEAD">
EMAIL: #form.email#

NAME: #form.FullName#

ADDRESS:
#form.address#
#form.city#, #form.state# #form.zip#

EVENING PHONE: (#form.eveningph1#)#form.eveningph2#-#form.eveningph3#
DAY PHONE: (#form.dayph1#)#form.dayph2#-#form.dayph3# x#form.dayext#
CELL PHONE: (#form.cellph1#)#form.cellph2#-#form.cellph3#

HOW MANY MONTHS TO BUY: #form.months#
BEDROOMS: #form.bedrooms#
BATHROOMS: #form.bathrooms#
SQ FOOT: #form.sqfoot#
PRICE: #form.price#
AGE: #form.age#
TYPE OF HOME: #form.type#
CREDIT: #form.credit#
ZIPCODE FOR PURCHASE: #form.ziplocation#

</cfmail>
</cfoutput>	
		
        <cflocation URL="login.cfm?fhe_id=#URL.fhe_id#&Message=#URLEncodedFormat("Profile successfully created. Please login below")#" addtoken="no">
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
      
          <cfif IsDefined('URL.Message')> 
          <cfoutput><span style="Message">#URL.Message#</span></cfoutput> 
          <p> </cfif> <cfoutput> 
          <form name="FHERegistration" action="#CGI.SCRIPT_NAME#?fhe_id=#url.fhe_id#" method="post" onSubmit="return formCheck()"></cfoutput> 
            <input type="hidden" name="FullName_required" value="You must supply your Name">
            <input type="hidden" name="Password_required" value="You must supply a Password">
            <input type="hidden" name="Email_required" value="You must supply an Email Address">
            <input type="hidden" name="dayph2_required" value="You must supply a daytime phone number">
            <input type="hidden" name="price_required" value="You must supply a price range">
			<input type="hidden" name="address_required" value="You must supply a address">
			<input type="hidden" name="city_required" value="You must supply a city">
			<input type="hidden" name="state_required" value="You must supply a state">
			<input type="hidden" name="zip_required" value="You must supply a zip code">
			<input type="hidden" name="ziplocation_required" value="You must supply the zip code of the location your search">
            <table width="729" border="0" cellpadding="0" cellspacing="0" bgcolor="#CCCCCC">
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"><img src="TITLE-HOMEPREFERENCES.jpg" width="700" height="25"></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td width="240"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MINIMUM 
                  BEDROOMS:</font></td>
                <td width="213"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MINIMUM 
                  BATHROOMS :</font></td>
                <td width="262"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MINIMUM 
                  SQ FOOTAGE:</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="bedrooms">
                    <option value="">Select One</option>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                    <option value="6 or more">6 or more</option>
                    <option value="Dont know">Dont Know</option>
                  </select>
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="bathrooms">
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
                  </select>
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="sqfoot">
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
                  </select>
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">PRICE 
                  RANGE:<font color="#FF0000">* </font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGE 
                  OF HOME:</font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">TYPE:</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="price">
                    <option value="">Select One</option>
					<option value="Less than $150,000">Less than $150,000</option>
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
                  </select>
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="age">
                    <option value="">Select One</option>
                    <option value="Age not important">Age not important</option>
                    <option value="New">New</option>
                    <option value="Under 10 years">Under 10 years</option>
                    <option value="Over 10 years">Over 10 years</option>
                  </select>
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="type">
                    <option value="">Select One</option>
                    <option value="Single Family Home">Single Family Home</option>
                    <option value="Townhome">Townhome</option>
                    <option value="Condominium">Condominium</option>
                    <option value="Other">Other</option>
                  </select>
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3">&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF">
                <td colspan="3"><font color="#993300" size="1" face="Verdana">WHAT BEST DESCRIBES YOUR CREDIT HISTORY? </font></td>
              </tr>
              <tr bgcolor="#FFFFFF">
                <td colspan="3">
				<select name="credit">
                    <option value="">Select One</option>
                    <option value="Excellent">Excellent</option>
                    <option value="Good">Good</option>
                    <option value="Fair">Fair</option>
                    <option value="Poor">Poor</option>
                  </select>
				</td>
              </tr>
              <tr bgcolor="#FFFFFF">
                <td colspan="3">&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">WHERE 
                  ARE YOU LOOKING FOR A HOME? <a href="../selectstate.cfm" target="_blank">(Click here to lookup Zip Codes)</a><br>
                  PLEASE ENTER THE ZIP CODE <font color="#FF0000">*</font></font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="text" name="ziplocation" size="10" maxlength="10">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp; 
                  </font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"><img src="TITLE-ACCOUNT-PREFERENCES.jpg" width="700" height="25"></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">NAME: 
                  <font color="#FF0000">*</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">EMAIL:<font color="#FF0000"> 
                  *</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">ADDRESS: <font color="#FF0000">*</font></font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"><cfoutput> 
                    <input type="text" name="FullName" size="25" maxlength="100" value="#form.FullName#">
                  </cfoutput></font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="text" name="Email" size="25" maxlength="50">
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="text" name="Address" size="25" maxlength="50">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF">
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CITY: <font color="#FF0000">*</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">STATE: <font color="#FF0000">*</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">ZIP: <font color="#FF0000">*</font></font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="text" name="City" size="25" maxlength="50">
                  </font> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="State" width="15">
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
                  </select>
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="text" name="Zip" size="25" maxlength="50">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">PASSWORD: 
                  <font color="#FF0000">*</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CONFIRM 
                  PASSWORD: <font color="#FF0000">*</font></font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="password" name="Password" size="25" maxlength="50">
                  </font></td>
                <td> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <input type="password" name="Password2" size="25" maxlength="50">
                  </font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">DAY 
                  TIME PHONE: <font color="#FF0000">*</font></font> </td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CELL 
                  PHONE :</font></td>
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">EVENING 
                  PHONE:</font></td>
              <tr bgcolor="#FFFFFF"> 
                <td><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;( 
                  <input type="text" name="dayph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="dayph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="dayph3" size="4" maxlength="4">
                  <br>
                  x 
                  <input type="text" name="dayext" size="10" maxlength="10">
                  </font></td>
                <td valign="top"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">( 
                  <input type="text" name="cellph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="cellph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="cellph3" size="4" maxlength="4">
                  </font></td>
                <td valign="top"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">( 
                  <input type="text" name="eveningph1" size="3" maxlength="3">
                  ) 
                  <input type="text" name="eveningph2" size="3" maxlength="3">
                  - 
                  <input type="text" name="eveningph3" size="4" maxlength="4">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3">&nbsp;</td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"><font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">WHEN 
                  ARE YOU LOOKING TO BUY?</font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3"> <font color="#993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                  <select name="months">
                    <option value="N/A">N/A</option>
                    <option value="0-2">0-2 Months</option>
                    <option value="2-4">2-4 Months</option>
                    <option value="4-6">4-6 Months</option>
                    <option value="6 or more">6 Months or More</option>
                  </select>
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td colspan="3" align="center"><input type="submit" name="submit" value="Register"></td>
              </tr>
            </table>
          </form>
        </div>
      </cfif>
	 </td>
  </tr>
</table>
</BODY>
