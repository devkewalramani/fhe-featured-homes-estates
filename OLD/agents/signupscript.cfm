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
	<!-- InstanceBeginEditable name="Banner_Title" -->PACKAGE SIGNUP<!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->

<table border="0" align="center">
  <tr>
    <td width="774">
	
<!-- begin code for agent registration-->

<cfif CGI.REQUEST_METHOD is "Post" and IsDefined("url.code") and #url.code# eq '1'>
<!-- check to see that passwords match in case the user had javascript disabled-->
<cfif form.password neq form.password2>
The passwords you entered on the registration screen do not match. <br>Please hit your browser's back button and try again.
<cfabort>
</cfif>
    
<!--create salt for the password hash-->
<cfset salt="">
<cfloop index="i" from="1" to="12">
<cfset salt=salt & chr(RandRange(65,90))>
</cfloop>
<cfset active="no">   
<!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
<cfquery name="addagent" datasource="custom">
insert into dbo."agent"(fname,lname,businessph,ext,cellph,fax,email,company,company_address,city,state,zip,type,license,website,salt,password,zip1,zip2,zip3,leads,disclosure,active) values('#form.fname#','#form.lname#','#form.businessph#','#form.ext#','#form.cellph#','#form.fax#','#form.email#','#form.company#','#form.company_address#','#form.city#','#form.state#','#form.agent_zip#','#form.type#','#form.license#','#form.website#','#salt#','#Hash(salt & form.password)#','#form.zip1#','#form.zip2#','#form.zip3#','#form.leads#','#form.disclosure#','#active#')
</cfquery>
<cfmail to="leads@4featuredhomes.com"  from="FHE LEADS" subject="New Agent Lead">
EMAIL: #form.email#

NAME: #form.fname# #form.lname#

ADDRESS:
#form.company_address#
#form.city#, #form.state# #form.agent_zip#

BUSINESS PHONE: #form.businessph# x#form.ext#
CELL PHONE: #form.cellph#


ZIPCODE FOR LEADS: #form.zip1#, #form.zip2#, #form.zip3#
MAX LEADS PER MONTH: #form.leads#

</cfmail>
<!--for sale by owner-->

<cfelseif CGI.REQUEST_METHOD is "Post" and IsDefined("url.code") and #url.code# eq '2'>
<!-- check to see that passwords match in case the user had javascript disabled-->
<cfif form.password neq form.password2>
The passwords you entered on the registration screen do not match. <br>Please hit your browser's back button and try again.
<cfabort>
</cfif>
    
<!--create salt for the password hash-->
<cfset salt="">
<cfloop index="i" from="1" to="12">
<cfset salt=salt & chr(RandRange(65,90))>
</cfloop>
<cfset active="no">   
<!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
<cfquery name="addagent" datasource="custom">
insert into dbo."agent"(fname,lname,businessph,ext,cellph,fax,email,type,website,salt,password,disclosure,active) values('#form.fname#','#form.lname#','#form.businessph#','#form.ext#','#form.cellph#','#form.fax#','#form.email#','#form.type#','#form.website#','#salt#','#Hash(salt & form.password)#','#form.disclosure#','#active#')
</cfquery>
<cfmail to="leads@4featuredhomes.com"  from="FHE LEADS" subject="New FSBO Lead">
EMAIL: #form.email#

NAME: #form.fname# #form.lname#


BUSINESS PHONE: #form.businessph# x#form.ext#
CELL PHONE: #form.cellph#


</cfmail>

<!--Builder-->
<cfelseif CGI.REQUEST_METHOD is "Post" and IsDefined("url.code") and #url.code# eq '3'>
<!-- check to see that passwords match in case the user had javascript disabled-->
<cfif form.password neq form.password2>
The passwords you entered on the registration screen do not match. <br>Please hit your browser's back button and try again.
<cfabort>
</cfif>
    
<!--create salt for the password hash-->
<cfset salt="">
<cfloop index="i" from="1" to="12">
<cfset salt=salt & chr(RandRange(65,90))>
</cfloop>
<cfset active="no">   
<!-- Insert the user profile, into the database. note that the password is salted and then hashed using the hash() function-->
<cfquery name="addagent" datasource="custom">
insert into dbo."agent"(fname,lname,businessph,ext,cellph,fax,email,type,website,salt,password,disclosure,active) values('#form.fname#','#form.lname#','#form.businessph#','#form.ext#','#form.cellph#','#form.fax#','#form.email#','#form.type#','#form.website#','#salt#','#Hash(salt & form.password)#','#form.disclosure#','#active#')
</cfquery>
<cfmail to="leads@4featuredhomes.com"  from="FHE LEADS" subject="New Builder Lead">
EMAIL: #form.email#

NAME: #form.fname# #form.lname#


BUSINESS PHONE: #form.businessph# x#form.ext#
CELL PHONE: #form.cellph#


</cfmail>

</cfif>




<!--end code-->




<FORM ACTION="https://www.securepay.com/easyshop/addprod.asp?mMerch_ID=36813" METHOD="POST">
  <INPUT TYPE="HIDDEN" NAME="fproductid" value="1">
  <INPUT TYPE="HIDDEN" NAME="fReturnURL" VALUE="http://www.4featuredhomes.com/">
  <table width="100%"  border="0">
  <tr>
  <td colspan="3" bgcolor="#FFFFFF"><div align="center">
    <p><strong><font color="#993300"><em>Thank you for registering with Featured Homes and Estates.</em></font></strong></p>
    <p>Your account is currently set to <strong><em><font color="#993300">non-active</font>. </em></strong>To activate your account please sign up for the package below. Once we have recieved confirmation that you have signed up for our Agents Solutions Package we will activate your account within 24 hours. You will be emailed your agent id with the confirmation when your account is activated. Thanks again for registering with Featured Homes and Estates.<br>
        </p>
  </div></td>
  </tr>
    <tr>
      <td colspan="3" bgcolor="#FFFFFF">        <div align="center"><strong>Agent Solutions
      </strong> </div>        <p align="center">Our featured listing package<br>
              $199.00 set up (One time accounting charge)<br>
            $39.99 a month unlimited listings</p>		 </td>
	</tr>
	<tr>	 
        <td align="left" valign="top" bgcolor="#FFFFFF"><p><strong>1. Neighborhood statistics</strong><br>
                <font size="-1">Age demographics<br>
                Population and housing info<br>
                Financial information<br>
                Employment information<br>
                Weather and Environment<br>
            Crime statistics</font></p></td>
       <td align="left" valign="top" bgcolor="#FFFFFF"> <p><strong>2. School reports</strong><br>
           <font size="-1">Elementary<br>
           Jr &amp; Middle schools<br>
          High Schools<br>
          Private Schools<br>
          Compare Schools, school districts, schools in same district, and schools in other districts</font>.</p></td>
        <td align="left" valign="top" bgcolor="#FFFFFF"><p><strong>3. Recent sales data</strong><br>
            <font size="-1">Compare recent sales data in the subdivision or neighborhood</font></p><td>

	</tr>
	<tr>
      <td align="left" valign="top" bgcolor="#FFFFFF"> <p><strong>4. Full detail listing</strong><font size="-1"><br>
                Our listing information give full details about the home<br>
                The buyer has more than enough information to make a decision whether they want to see the home<br>
                Saves you time<br>
            Give the buyer community information, zoning information, pet limitation, and more.</font></p></td> 
			  <td align="left" valign="top" bgcolor="#FFFFFF"><p><strong>5. Save listing feature</strong><font size="-1"><br>
          Let your buyer save all of his favorite listings.<br>
          Our members service help you work with the client because we give him the tools to research the homes they are interested in.</font></p></td>
        <td align="left" valign="top" bgcolor="#FFFFFF">          <p><strong>6. Virtual Tours<br>
        </strong><font size="-1">Yea the 360 things.</font></p>
          <font size="-1">&nbsp;</font></td>
	</tr>
	<tr>	
      <td colspan="3" align="left" valign="top" bgcolor="#FFFFFF"> <p><strong>Digital Brochures<br>
      </strong><font size="-1">We create on the fly marketing brochures that are a stand alone file. This means your interested buyer has nothing to download in order to see pictures and marketing detail of any of your listings. These brochures are built to enhance your internet marketing. All of our brochures come with a printable PDF file so you or your customer can easily have a hard copy print out of your listing. Your completed cutting edge digital brochure for each property is compressed in a tiny standalone file that can be emailed to arrive in minutes-helping to create the highest level of impression INSTANTLY. This interface is perfect for novice and professional users alike. As a finishing touch, the Digital brochure is fully customizable, and also includes a floor plan, and extensive property description.</font><br>
    </p>        </td> 
	</tr>	
    <tr>
      <td bgcolor="#FFFFFF"><strong>Price: $ 199.00</strong></td>
      <td bgcolor="#FFFFFF"><strong>Quantity: 
          <INPUT MAXLENGTH="4" NAME="fquantity" SIZE="4" VALUE="1">
      </strong></td>
      <td bgcolor="#FFFFFF"><strong>
        <INPUT TYPE="SUBMIT" VALUE="Add to Cart" NAME="ORDER">
      </strong></td>
    </tr>
  </table>
</FORM>
   </td>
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