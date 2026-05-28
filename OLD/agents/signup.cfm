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
	<!-- InstanceBeginEditable name="Banner_Title" -->
	<cfif IsDefined("url.code") and #url.code# eq '1'>
	AGENT | BROKER REGISTRATION
	<cfelseif IsDefined("url.code") and #url.code# eq '2'>
	FOR SALE BY OWNER REGISTRATION
	<cfelseif IsDefined("url.code") and #url.code# eq '3'>
	BUILDER REGISTRATION
	</cfif>
	<!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfif IsDefined("url.code") and #url.code# eq '1'> 
	  <div align="center"><br>
        <strong>Agent/Broker<br>Please fill out the form below</strong><br>
        <br>
        <strong>Required fields are marked with an *<br>
      </strong>      </div>
<cfform name="form" action="signupscript.cfm?code=#url.code#" method="post">
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font color="#FF0000" size="1">*</font> <font size="1">First Name : </font></th>
    <td width="69%"><cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Last Name : </font></th>
    <td width="69%"><cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Business Phone : </font></th>
    <td width="69%"><cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      <font size="1">(xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><input name="cellph" type="text" id="cellph" tabindex="5"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Fax : </font></th>
    <td width="69%"><cfinput name="fax" type="text" id="fax" tabindex="6" required="yes" message="Please enter in your fax number">       <font size="1">(xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Email Address : </font></th>
    <td width="69%"><cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address"></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Company Name : </font></th>
    <td width="69%"><cfinput name="company" type="text" id="company" size="30" tabindex="8" maxlength="50" required="yes" message="Please enter in your company name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Business Address : </font></th>
    <td width="69%"><cfinput name="company_address" type="text" id="company_address" tabindex="9" size="30" maxlength="50" required="yes" message="Please enter in your company's address"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> City : </font></th>
    <td width="69%"><cfinput name="city" type="text" id="city" size="30" maxlength="50" tabindex="10" required="yes" message="Please enter city your company is located in"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> State : </font></th>
    <td width="69%">
<cfselect name="state" required="yes" message="Please select the state your company is located in" tabindex="11">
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
</cfselect>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Zip : </font></th>
    <td width="69%"><div align="left">
      <cfinput name="agent_zip" type="text" id="agent_zip" size="5" tabindex="12" maxlength="5" required="yes" message="Please enter in the zip code for your company's address">
    </div></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Select One : </font></th>
    <td width="69%">
	<cfselect name="type"  required="yes" message="Please select Agent or Broker" tabindex="13">
<option value="">--</option>
<option value="Agent">Agent</option>
  <option value="Broker">Broker</option>
  </cfselect>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> License# : </font></th>
    <td width="69%"><cfinput name="license" type="text" id="license" size="25" tabindex="14" maxlength="100" required="yes" message="Please enter in your license number"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15"></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Password : </font></th>
    <td width="69%"><input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      <font size="1">(max of 16 characters) </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Confirm Password : </font></th>
    <td width="69%"><input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17"></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left"><font size="1">Please select up to three Zip Codes from the areas and counties you wish to recieve leads in: <a href="../selectstate.cfm" target="_blank">(Click here to lookup Zip Codes)</a> </font></div></th>
    </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Zip Codes : </font></th>
    <th align="right" scope="row"><div align="left"><font size="1">
      1.
            <input name="zip1" type="text" id="zip1" size="5" maxlength="5" tabindex="18">
      2.
      <input name="zip2" type="text" id="zip2" size="5" maxlength="5" tabindex="19">
    3. 
    <input name="zip3" type="text" id="zip3" size="5" maxlength="5" tabindex="20">
    </font></div></th>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <th align="right" scope="row">&nbsp;</th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left"><font size="1">Please type the maximum leads to be sent monthly.</font></div></th>
    </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Max Leads : </font></th>
    <th align="right" scope="row"><div align="left">
      <font size="1">
      <input name="leads" type="text" id="leads" tabindex="21">
      </font></div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><font size="1"><br>
        <br>
        </font>
    <div align="center"><font size="1">**<a href="FHE.pdf" target="_blank">Please Click Here To Read The Agent Disclosure</a> **</font></div>
        <font size="1"><br>
        <br>
    </font></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000" size="1">*</font><font size="1"> I have read and understand the agent disclosure: 
          <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </font></div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table>
</cfform>

<cfelseif IsDefined("url.code") and #url.code# eq '2'>
<div align="center"><strong>For Sale by Owner </strong><br>
        <strong>Please fill out the form below</strong><br>
        <br>
        <strong>Required fields are marked with an *<br>
      </strong>      </div>
<cfform name="form" action="signupscript.cfm?code=#url.code#" method="post">
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> First Name : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Last Name : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1">  Phone : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      (xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><font size="1">
      <input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><font size="1">
      <input name="cellph" type="text" id="cellph" tabindex="5">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1"> Fax : </font></th>
    <td width="69%"><font size="1">
      <input name="fax" type="text" id="fax" tabindex="6"> 
      (xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Email Address : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address">
    </font></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td><font size="1">&nbsp;</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1">Agents Welcome?</font></th>
    <td width="69%">
	<cfselect name="type"  required="yes" message="Please select Agent or Broker" tabindex="13">
      <font size="1">
      <option value="">Select One</option>
      <option value="FSBO(Yes)">Yes</option>
      <option value="FSBO(No)">No</option>
      </font>
	</cfselect>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><font size="1">
      <input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15">
    </font></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td><font size="1">&nbsp;</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Password : </font></th>
    <td width="69%"><font size="1">
      <input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      (max of 16 characters) </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Confirm Password : </font></th>
    <td width="69%"><font size="1">
      <input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17">
    </font></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><font size="1"><br>
        <br>      
        <div align="center">**<a href="FHE.pdf" target="_blank">Please Click Here To Read The Seller Disclosure</a> **</div>
        <br>
        <br>
    </font></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000" size="1">*</font><font size="1"> I have read and understand the Seller disclosure: 
          <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </font></div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table>
</cfform>

<cfelseif IsDefined("url.code") and #url.code# eq '3'>
<div align="center"><strong>Builder</strong><br>
        <strong>Please fill out the form below</strong><br>
        <br>
        <strong>Required fields are marked with an *<br>
      </strong>      </div>
<cfform name="form" action="signupscript.cfm?code=#url.code#" method="post">
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> First Name : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Last Name : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1">  Phone : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      (xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><font size="1">
      <input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><font size="1">
      <input name="cellph" type="text" id="cellph" tabindex="5">
    </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1"> Fax : </font></th>
    <td width="69%"><font size="1">
      <input name="fax" type="text" id="fax" tabindex="6"> 
      (xxx-xxx-xxxx)</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Email Address : </font></th>
    <td width="69%"><font size="1">
      <cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address">
    </font></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td><font size="1">&nbsp;</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Type :</font></th>
    <td width="69%">
	  <font size="1">
	  <input name="type" type="text" readonly="yes" value="Builder" tabindex="13">
	  </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><font size="1">
      <input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15">
    </font></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td><font size="1">&nbsp;</font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Password : </font></th>
    <td width="69%"><font size="1">
      <input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      (max of 16 characters) </font></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000" size="1">*</font><font size="1"> Confirm Password : </font></th>
    <td width="69%"><font size="1">
      <input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17">
    </font></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><font size="1"><br>
        <br>
        <div align="center">**<a href="FHE.pdf" target="_blank">Please Click Here To Read The Builder Disclosure</a> **</div>
        <br>
        <br>
    </font></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000" size="1">*</font><font size="1"> I have read and understand the Builder disclosure: 
          <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </font></div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table>
</cfform>
<cfelse>
<cflocation url="type.cfm">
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