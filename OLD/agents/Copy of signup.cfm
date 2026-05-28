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
<cfif IsDefined("url.code") and #url.code# eq '1'> 
	  <div align="center"><br>
        <strong>Agent/Broker<br>Please fill out the form below</strong><br>
        <br>
        <strong>Required fields are marked with an *<br>
      </strong>      </div>
<cfform name="form" action="signupscript.cfm?code=#url.code#" method="post">
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font color="#FF0000">*</font> First Name : </th>
    <td width="69%"><cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Last Name : </th>
    <td width="69%"><cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Business Phone : </th>
    <td width="69%"><cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row">Ext : </th>
    <td><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4"></td>
  </tr>
  <tr>
    <th align="right" scope="row">Cell : </th>
    <td><input name="cellph" type="text" id="cellph" tabindex="5"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Fax : </th>
    <td width="69%"><cfinput name="fax" type="text" id="fax" tabindex="6" required="yes" message="Please enter in your fax number">       (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Email Address : </th>
    <td width="69%"><cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" bgcolor="#eeeeee" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Company Name : </th>
    <td width="69%"><cfinput name="company" type="text" id="company" size="30" tabindex="8" maxlength="50" required="yes" message="Please enter in your company name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Business Address : </th>
    <td width="69%"><cfinput name="company_address" type="text" id="company_address" tabindex="9" size="30" maxlength="50" required="yes" message="Please enter in your company's address"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> City : </th>
    <td width="69%"><cfinput name="city" type="text" id="city" size="30" maxlength="50" tabindex="10" required="yes" message="Please enter city your company is located in"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> State : </th>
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
    <th align="right" scope="row"><font color="#FF0000">*</font> Zip : </th>
    <td width="69%"><div align="left">
      <cfinput name="agent_zip" type="text" id="agent_zip" size="5" tabindex="12" maxlength="5" required="yes" message="Please enter in the zip code for your company's address">
    </div></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Select One : </th>
    <td width="69%">
	<cfselect name="type"  required="yes" message="Please select Agent or Broker" tabindex="13">
<option value="">--</option>
<option value="Agent">Agent</option>
  <option value="Broker">Broker</option>
  </cfselect>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> License# : </th>
    <td width="69%"><cfinput name="license" type="text" id="license" size="25" tabindex="14" maxlength="100" required="yes" message="Please enter in your license number"></td>
  </tr>
  <tr>
    <th align="right" scope="row">Your website URL : </th>
    <td width="69%"><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Password : </th>
    <td width="69%"><input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      (max of 16 characters) </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Confirm Password : </th>
    <td width="69%"><input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left">Please select up to three Zip Codes from the areas and counties you wish to recieve leads in: (<a href="./zipcode.cfm" target="_blank">Click here to lookup Zip Codes</a>) </div></th>
    </tr>
  <tr>
    <th align="right" scope="row">Zip Codes : </th>
    <th align="right" scope="row"><div align="left">
      1.
      <input name="zip1" type="text" id="zip1" size="5" maxlength="5" tabindex="18">
      2.
      <input name="zip2" type="text" id="zip2" size="5" maxlength="5" tabindex="19">
    3. 
    <input name="zip3" type="text" id="zip3" size="5" maxlength="5" tabindex="20">
    </div></th>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <th align="right" scope="row">&nbsp;</th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left">Please type the maximum leads to be sent monthly.</div></th>
    </tr>
  <tr>
    <th align="right" scope="row">Max Leads : </th>
    <th align="right" scope="row"><div align="left">
      <input name="leads" type="text" id="leads" tabindex="21">
    </div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><br><br><div align="center">** Agent Disclosure **</div><br><br></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000">*</font> I have read and understand the agent disclosure: 
        <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </div></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table></cfform>

<cfelseif IsDefined("url.code") and #url.code# eq '2'>
<div align="center"><strong>For Sale by Owner </strong><br>
        <strong>Please fill out the form below</strong><br>
        <br>
        <strong>Required fields are marked with an *<br>
      </strong>      </div>
<cfform name="form" action="signupscript.cfm?code=#url.code#" method="post">
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font color="#FF0000">*</font> First Name : </th>
    <td width="69%"><cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Last Name : </th>
    <td width="69%"><cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font>  Phone : </th>
    <td width="69%"><cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row">Ext : </th>
    <td><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4"></td>
  </tr>
  <tr>
    <th align="right" scope="row">Cell : </th>
    <td><input name="cellph" type="text" id="cellph" tabindex="5"></td>
  </tr>
  <tr>
    <th align="right" scope="row"> Fax : </th>
    <td width="69%"><input name="fax" type="text" id="fax" tabindex="6"> (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Email Address : </th>
    <td width="69%"><cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font>Agents Welcome?</th>
    <td width="69%">
	<cfselect name="type"  required="yes" message="Please select Agent or Broker" tabindex="13">
<option value="">Select One</option>
<option value="FSBO(Yes)">Yes</option>
  <option value="FSBO(No)">No</option>
  </cfselect>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row">Your website URL : </th>
    <td width="69%"><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Password : </th>
    <td width="69%"><input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      (max of 16 characters) </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Confirm Password : </th>
    <td width="69%"><input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17"></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><br><br>      <div align="center">** Seller Disclosure **</div><br><br></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000">*</font> I have read and understand the Seller disclosure: 
        <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </div></th>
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
    <th width="31%" align="right" scope="row"><font color="#FF0000">*</font> First Name : </th>
    <td width="69%"><cfinput name="fname" type="text" id="fname"  tabindex="1" size="25" maxlength="50" required="yes" message="Please enter in your first name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Last Name : </th>
    <td width="69%"><cfinput name="lname" type="text" id="lname" tabindex="2" size="25" maxlength="100" required="yes" message="Please enter in your last name"></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font>  Phone : </th>
    <td width="69%"><cfinput name="businessph" type="text" id="businessph" maxlength="12" tabindex="3" required="yes" message="Please enter in your business phone number">
      (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row">Ext : </th>
    <td><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4"></td>
  </tr>
  <tr>
    <th align="right" scope="row">Cell : </th>
    <td><input name="cellph" type="text" id="cellph" tabindex="5"></td>
  </tr>
  <tr>
    <th align="right" scope="row"> Fax : </th>
    <td width="69%"><input name="fax" type="text" id="fax" tabindex="6"> (xxx-xxx-xxxx)</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Email Address : </th>
    <td width="69%"><cfinput name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" required="yes" message="Please enter in your email address"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row">Type :</th>
    <td width="69%">
	<input name="type" type="text" readonly="yes" value="Builder" tabindex="13">
	</td>
  </tr>
  <tr>
    <th align="right" scope="row">Your website URL : </th>
    <td width="69%"><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15"></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Password : </th>
    <td width="69%"><input name="password" type="password" id="password1" size="16" maxlength="16" tabindex="16">
      (max of 16 characters) </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font color="#FF0000">*</font> Confirm Password : </th>
    <td width="69%"><input name="password2" type="password" id="password2" size="16" maxlength="16" tabindex="17"></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><br><br>
      <div align="center">** Builder Disclosure **</div>
      <br><br></th>
    </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="center"><font color="#FF0000">*</font> I have read and understand the Builder disclosure: 
        <cfinput name="disclosure" type="checkbox" id="disclosure" value="true" required="yes" message="Please select yes if you have read the agent disclosure" tabindex="22">
      Yes
    </div></th>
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
    </td>
  </tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>

<!-- InstanceEnd -->