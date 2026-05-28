<!-- InstanceBegin template="/Templates/fhe3.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Property Details</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->

<script language="JavaScript" type="text/JavaScript">
<!--
function MM_goToURL() { //v3.0
  var i, args=MM_goToURL.arguments; document.MM_returnValue = false;
  for (i=0; i<(args.length-1); i+=2) eval(args[i]+".location='"+args[i+1]+"'");
}
//-->
</script>
<!-- InstanceEndEditable -->
</HEAD>

<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0" >

<table width="816" border="0" align="center" bgcolor="#FFFFCD" >
<tr>
    <td bgcolor="#FFFFCD">
	<table width="810" height="100" background="../images/template_banner.jpg">
	<td width="52" align="left" valign="bottom">&nbsp;</td>
	<td width="739" align="left" valign="bottom">
	<font size="5" face="Arial Narrow" color="#669ACC">
	<!-- InstanceBeginEditable name="Banner_Title" -->PROPERTY DETAILS <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>    </td>
  </tr>
  <tr>
    <td width="810" height="100%" bgcolor="#FFFFCD">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<table width="814" border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#CCCCCC">
  <tr> 
    <td width="813" height="100%" bgcolor="#FFFFCC"> 
      <cfquery name="propertylookup" datasource="custom">
      select * from dbo."fhe_listings" where fhe_id='#url.fhe_id#' </cfquery> 
      <cfquery name="agentlookup" datasource="custom">
      select * from dbo."agent" where agentid='#propertylookup.agentid#' </cfquery> 
      <cfoutput query="agentlookup"> 
        <table width="100%"  border="0">
          <tr> 
            <td width="15%" rowspan="5" valign="top" bgcolor="##FFFFFF"><img src="../agents/agentimage/#agentid#/#agentid#.jpg" alt="Agent Picture Not Available" height="115" width="110"></td>
            <td width="85%" bgcolor="##FFFFCD"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Name: <font color="##000000">#fname# #lname#</font></font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFCD"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Address: <font color="##000000">#company_address#</font></font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFCD"><font color="##000000" size="2" face="Verdana, Arial, Helvetica, sans-serif">#city#,#state# 
              #zip#</font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFCD"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Phone: <font color="##000000">#businessph# x#ext# </font></font></td>
          </tr>
          <tr> 
            <td height="26" bgcolor="##FFFFCD"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Cell Phone: <font color="##000000">#cellph# </font></font></td>
          </tr>
        </table>
      </cfoutput> <br> <hr width="100%" noshade> 
	  <cfoutput> 
      <!-- image code here--> 
	   <table width="560" border="0">
  <tr>
    <td width="250"><table width="250" border="0">
  <tr valign="top">
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=1');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_1.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=2');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_2.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=3');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_3.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="32">&nbsp;</td>
  </tr>
  <tr valign="top">
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=4');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_4.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=5');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_5.jpg" width="75" height="75" border="1" alt="No Image Available"> </a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=6');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_6.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="32">&nbsp;</td>
  </tr>
  <tr valign="top">
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=7');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_7.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=8');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_8.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=9');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_9.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td width="32">&nbsp;</td>
  </tr>
  <tr valign="top">
   <td width="77">
	<a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=10');return document.MM_returnValue"><img src="/houses/#url.fhe_id#/#url.fhe_id#_10.jpg" width="75" height="75" border="1" alt="No Image Available"></a></td>
    <td></td>
    <td></td>
    <td></td>
  </tr>
</table>
</td>
    <td width="300" align="left" bgcolor="##FFFFCC">
	<div align="center">
	<iframe height="100%" width="100%" align="middle" frameborder="0" id="master" scrolling="no" src="display.cfm?fhe_id=#url.fhe_id#&image=1" ></iframe>
	</div></td>
  </tr>
</table>
<!-- end image code--> 
      </cfoutput> 
      <hr width="100%" noshade> <table width="100%"  border="0">
        <tr> 
          <th bgcolor="#990033" scope="col">
<div align="left"><img src="title-marketingremarks.jpg" width="328" height="25"></div></th>
        </tr>
        <tr> 
          <td><textarea cols="80" rows="6"><cfoutput>#propertylookup.comment#</cfoutput></textarea></td>
        </tr>
      </table>
      <hr width="100%" noshade> <cfoutput> 
        <table width="100%"  border="0">
          <tr> 
            <th scope="col"><div align="left"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Fhe_Id:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">                #propertylookup.fhe_id#</font></div></th>
          </tr>
          <tr> 
            <td><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.house_number# 
              #propertylookup.street_name# #propertylookup.street_type#</font></td>
          </tr>
          <tr> 
            <td><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.city#,#propertylookup.state# 
              #propertylookup.zip_code#</font></td>
          </tr>
        </table>
      </cfoutput> <br> <hr width="100%" noshade> <cfoutput> 
        <table width="805"  border="0">
          <tr> 
            <th colspan="2" bgcolor="##990033" scope="col"> 
              <div align="left"><img src="title-interior.jpg" width="328" height="25"></div></th>
            <th width="10" rowspan="11" valign="top" bgcolor="##CCCCCC" scope="col"><div align="center"></div></th>
            <th colspan="2" bgcolor="##990033" scope="col"> 
              <div align="left"><img src="title-exterior.jpg" width="328" height="25"></div></th>
          </tr>
          <tr> 
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Property 
              Style: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.property_style#</font></td>
            <td width="185"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Mbr: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.master_bedroom#</font></td>
            <td width="196"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Subdivision 
              name: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.subdivision_name#</font></td>
            <td width="223"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Location: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.location#</font></td>
          </tr>
          <tr> 
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Bedrooms: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.num_beds#</font></td>
            <td width="185"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">2nd 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_two#</font></td>
            <td width="196"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Community 
              name: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.community_name#</font></td>
            <td width="223"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Water: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.water#</font></td>
          </tr>
          <tr> 
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Bathrooms: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.num_baths#</font></td>
            <td width="185"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">3rd 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_three#</font></td>
            <td width="196"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Year 
              Built: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.yr_built#</font></td>
            <td width="223"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Water 
              front type:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.water_type#</font></td>
          </tr>
          <tr> 
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Square 
              Feet: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.sq_feet_heated#</font></td>
            <td width="185"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">4th 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_four#</font></td>
            <td width="196"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Architectural 
              Type: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.architectural_type#</font></td>
            <td width="223"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Type 
              of Rental: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.rental_type#</font></td>
          </tr>
          <tr> 
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Sq 
              ft source: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.sq_ft_source#</font></td>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">5th 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_five#</font></td>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Total 
              Acreage: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.Total_Acreage#</font></td>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Homeowners 
              Fee / Amt: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.home_owners# 
              / #propertylookup.homeowners_fee#</font></td>
          </tr>
          <tr> 
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Furnished: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.furnished#</font></td>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">bonus: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.bonus_room#</font></td>
            <td><font color="##990000" size="1" face="Verdana, Arial, Helvetica, sans-serif">Pool 
              / Type: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.pool# 
              / #propertylookup.pool_type#</font></td>
            <td><font size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
          </tr>
          <tr>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Lr:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.living_room#</font></td>
            <td></td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
          </tr>
          <tr>
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Kit:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.kitchen#</font></td>
            <td></td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
          </tr>
          <tr> 
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Interior 
              Amenities: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.int_amenities#</font></td>
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Rental 
              Info:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.rental_info#</font></td>
          </tr>
          <tr> 
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Appliances 
              included:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.appliances#</font></td>
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Community 
              Features: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.community_features#</font></td>
          </tr>
        </table>
      </cfoutput> <hr width="100%" noshade> <table width="108%"  border="0">
        <tr> 
          <th width="29%" scope="col"><font face="Verdana"><a href="http://agent.nearbyhomesales.com/XFU9R5vyP03CqF5c6O0sDk0Jd5mYF0Wi"><font size="2">NEARBY HOME SALES</font></a> </font></th>
    <th width="32%" scope="col"><a href="http://agent.schooldigest.com/K8V5CWxWGNemx47OGf0Z74KzA2in8X6o"><font size="2" face="Verdana">SCHOOL INFORMATION</font></a></th>
    <th width="39%" scope="col"><a href="%20http://agent.relocationdigest.com/HY555ad019E7d3p6h45ayQS0011m0k49"><font size="2" face="Verdana">RELOCATION INFORMATION</font></a></th>
        </tr>
      </table>
      <hr width="100%" noshade> <cfoutput query="agentlookup"> 
        <table width="100%"  border="0">
          <tr> 
            <td width="15%" rowspan="5" valign="top"><img src="../agents/agentimage/#agentid#/#agentid#.jpg" alt="Agent Picture Not Available" height="115" width="110"></td>
            <td width="85%"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Name:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #fname# #lname#</font></td>
          </tr>
          <tr> 
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Address:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #company_address#</font></td>
          </tr>
          <tr> 
            <td><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#city#,#state# 
              #zip#</font></td>
          </tr>
          <tr> 
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Phone:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #businessph# x#ext# </font></td>
          </tr>
          <tr> 
            <td height="26"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Cell Phone:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #cellph# </font></td>
          </tr>
        </table>
      </cfoutput> <hr width="100%" noshade> </td>
  </tr>
</table>
<!-- InstanceEndEditable -->	  </font>    </td>
  </tr>
	<tr>
	<td bgcolor="#FFFFCD"><div align="left"><img src="../images/copyright.jpg" width="100%" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->