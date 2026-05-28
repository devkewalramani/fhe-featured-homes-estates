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
	EDIT PROFILE <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfquery name="agentlookup" datasource="custom">
select *
from dbo."agent"
where agentid='#url.agentid#'
</cfquery>

<cfif #agentlookup.type# eq 'Agent' OR #agentlookup.type# eq 'Broker'> 

<cfform name="form" action="updateagentscript.cfm?code=1" method="post">
<cfoutput><input type="hidden" name="agentid" value="#url.agentid#"></cfoutput>
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font size="1">First Name : </font></th>
    <td width="69%"><cfoutput><input name="fname" type="text" tabindex="1" size="25" maxlength="50" value="#agentlookup.fname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Last Name : </font></th>
    <td width="69%"><cfoutput><input name="lname" type="text"  tabindex="2" size="25" maxlength="100" value="#agentlookup.lname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Business Phone : </font></th>
    <td width="69%"><cfoutput><input name="businessph" type="text"  maxlength="12" tabindex="3" value="#agentlookup.businessph#"></cfoutput>
    </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><cfoutput><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4" value="#agentlookup.ext#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><cfoutput><input name="cellph" type="text" id="cellph" tabindex="5" value="#agentlookup.cellph#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Fax : </font></th>
    <td width="69%"><cfoutput><input name="fax" type="text" id="fax" tabindex="6" value="#agentlookup.fax#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Email Address : </font></th>
    <td width="69%"><cfoutput><input name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" value="#agentlookup.email#"></cfoutput></td>
  </tr>
  <tr bgcolor="#eeeeee">
    <th align="right" bgcolor="#990033" scope="row">&nbsp;</th>
    <td bgcolor="#990033">&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Company Name : </font></th>
    <td width="69%"><cfoutput><input name="company" type="text" id="company" size="30" tabindex="8" maxlength="50" value="#agentlookup.company#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Business Address : </font></th>
    <td width="69%"><cfoutput><input name="company_address" type="text" id="company_address" tabindex="9" size="30" maxlength="50" value="#agentlookup.company_address#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">City : </font></th>
    <td width="69%"><cfoutput><input name="city" type="text" id="city" size="30" maxlength="50" tabindex="10" value="#agentlookup.city#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">State : </font></th>
    <td width="69%"><cfoutput>
<input type="text" name="state" tabindex="11" value="#agentlookup.state#"></cfoutput>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Zip : </font></th>
    <td width="69%"><div align="left">
      <cfoutput><input name="agent_zip" type="text" id="agent_zip" size="5" tabindex="12" maxlength="5" value="#agentlookup.zip#"></cfoutput>
    </div></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Select One (Agent/Broker) : </font></th>
    <td width="69%">
	<cfoutput><input type="text" name="type" tabindex="13" value="#agentlookup.type#"></cfoutput>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">License# : </font></th>
    <td width="69%"><cfoutput><input name="license" type="text" id="license" size="25" tabindex="14" maxlength="100" value="#agentlookup.license#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><cfoutput><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15" value="#agentlookup.website#"></cfoutput></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row">&nbsp;</th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left"><font size="1">Please select up to three Zip Codes from the areas and counties you wish to recieve leads in: (<a href="./zipcode.cfm" target="_blank">Click here to lookup Zip Codes</a>) </font></div></th>
    </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Zip Codes : </font></th>
    <th align="right" scope="row"><div align="left"><font size="1">
      1.
            <cfoutput>
              <input name="zip1" type="text" id="zip1" size="5" maxlength="5" tabindex="18" value="#agentlookup.zip1#">
            </cfoutput>
      2.
      <cfoutput>
        <input name="zip2" type="text" id="zip2" size="5" maxlength="5" tabindex="19" value="#agentlookup.zip2#">
      </cfoutput>
    3. 
    <cfoutput>
      <input name="zip3" type="text" id="zip3" size="5" maxlength="5" tabindex="20" value="#agentlookup.zip3#">
    </cfoutput>
    </font></div></th>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <th align="right" scope="row"><font size="1"></font></th>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row"><div align="left"><font size="1">Please type the maximum leads to be sent monthly.</font></div></th>
    </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Max Leads : </font></th>
    <th align="right" scope="row"><div align="left">
      <cfoutput><font size="1">
        <input name="leads" type="text" id="leads" tabindex="21" value="#agentlookup.leads#">
      </font></cfoutput>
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

<cfelseif #agentlookup.type# eq 'FSBO(Yes)' OR #agentlookup.type# eq 'FSBO(No)'>

<cfform name="form" action="updateagentscript.cfm?code=2" method="post">
<cfoutput><input type="hidden" name="agentid" value="#url.agentid#"></cfoutput>
<table width="500"  border="0" align="center">
 <tr>
    <th width="31%" align="right" scope="row"><font size="1">First Name : </font></th>
    <td width="69%"><cfoutput><input name="fname" type="text" tabindex="1" size="25" maxlength="50" value="#agentlookup.fname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Last Name : </font></th>
    <td width="69%"><cfoutput><input name="lname" type="text"  tabindex="2" size="25" maxlength="100" value="#agentlookup.lname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Phone : </font></th>
    <td width="69%"><cfoutput><input name="businessph" type="text"  maxlength="12" tabindex="3" value="#agentlookup.businessph#"></cfoutput>
    </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><cfoutput><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4" value="#agentlookup.ext#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><cfoutput><input name="cellph" type="text" id="cellph" tabindex="5" value="#agentlookup.cellph#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Fax : </font></th>
    <td width="69%"><cfoutput><input name="fax" type="text" id="fax" tabindex="6" value="#agentlookup.fax#"></cfoutput> </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Email Address : </font></th>
    <td width="69%"><cfoutput><input name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" value="#agentlookup.email#"></cfoutput></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Agents Welcome?</font></th>
    <td width="69%"><cfoutput>
	<select name="type" tabindex="13">
	<option value="#agentlookup.type#" selected>#agentlookup.type#</option>
<option value="">Select One</option>
<option value="FSBO(Yes)">Yes</option>
  <option value="FSBO(No)">No</option>
  </select></cfoutput>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><cfoutput><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15" value="#agentlookup.website#"></cfoutput></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table>

</cfform>

<cfelseif #agentlookup.type# eq 'Builder'>

<cfform name="form" action="updateagentscript.cfm?code=3" method="post">
<cfoutput><input type="hidden" name="agentid" value="#url.agentid#"></cfoutput>
<table width="500"  border="0" align="center">
  <tr>
    <th width="31%" align="right" scope="row"><font size="1">First Name : </font></th>
    <td width="69%"><cfoutput><input name="fname" type="text" tabindex="1" size="25" maxlength="50" value="#agentlookup.fname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Last Name : </font></th>
    <td width="69%"><cfoutput><input name="lname" type="text"  tabindex="2" size="25" maxlength="100" value="#agentlookup.lname#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">  Phone : </font></th>
    <td width="69%"><cfoutput><input name="businessph" type="text"  maxlength="12" tabindex="3" value="#agentlookup.businessph#"></cfoutput>   </td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Ext : </font></th>
    <td><cfoutput><input name="ext" type="text" id="ext" size="7" maxlength="12" tabindex="4" value="#agentlookup.ext#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Cell : </font></th>
    <td><cfoutput><input name="cellph" type="text" id="cellph" tabindex="5" value="#agentlookup.cellph#"></cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Fax : </font></th>
    <td width="69%"><cfoutput><input name="fax" type="text" id="fax" tabindex="6" value="#agentlookup.fax#"> </cfoutput></td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Email Address : </font></th>
    <td width="69%"><cfoutput><input name="email" type="text" id="email" size="50" maxlength="100" tabindex="7" value="#agentlookup.email#"></cfoutput></td>
  </tr>
  <tr bgcolor="#990033">
    <th align="right" scope="row"><font size="1"></font></th>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Type :</font></th>
    <td width="69%">
	<cfoutput><input name="type" type="text" readonly="yes" value="Builder" tabindex="13"></cfoutput>
	</td>
  </tr>
  <tr>
    <th align="right" scope="row"><font size="1">Your website URL : </font></th>
    <td width="69%"><cfoutput><input name="website" type="text" id="website" size="50" maxlength="50" tabindex="15" value="#agentlookup.website#"></cfoutput></td>
  </tr>
  <tr>
    <th colspan="2" align="right" scope="row">
      <div align="center">
        <input type="submit" name="Submit" value="Submit" tabindex="23">
      </div></th>
  </tr>
</table>
</cfform>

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