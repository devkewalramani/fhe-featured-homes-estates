<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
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
<cfquery name="propertylookup" datasource="custom">
select *
from dbo."fhe_listings"
where fhe_id='#url.fhe_id#'
</cfquery>

<cfquery name="agentlookup" datasource="custom">
select *
from dbo."agent"
where agentid='#propertylookup.agentid#'
</cfquery>

<cfoutput query="agentlookup">
<table width="100%"  border="0">
  <tr>
    <td width="15%" rowspan="5" valign="top"><img src="../agents/agentimage/#agentid#/#agentid#.jpg" alt="Agent Picture Not Available" height="115" width="110"></td>
    <td width="85%">Agent Name: #fname# #lname#</td>
  </tr>
  <tr>
    <td>Agent Address: #company_address#</td>
  </tr>
  <tr>
    <td>#city#,#state# #zip#</td>
  </tr>
  <tr>
    <td>Agent Phone: #businessph# x#ext# </td>
  </tr>
  <tr>
    <td height="26">Agent Cell Phone: #cellph# </td>
  </tr>
</table>
</cfoutput>
<br>
<hr width="100%" noshade>
<cfoutput>
  <table width="531" height="396"  border="0" align="center">
    <tr>
      <td width="102" height="79">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=1');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_1.jpg" width="100" height="75" border="1" alt="No Image Available">
          </a>
	      </div></td>
      <td width="154">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=2');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_2.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
      <td width="155">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=3');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_3.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
      <td width="102">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=4');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_4.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
    </tr>
    <tr>
      <td width="102" height="230">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=5');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_5.jpg" width="100" height="75" border="1" alt="No Image Available">
          </a>
	      </div></td>
      <td colspan="2">
	    <div align="center">
	      <iframe height="100%" width="100%"  align="middle" frameborder="0" id="master" scrolling="no" src="" >
          </iframe>
	      </div></td>
      <td width="102">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=6');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_6.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
    </tr>
    <tr>
      <td width="102">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=7');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_7.jpg" width="100" height="75" border="1" alt="No Image Available">
          </a>
	      </div></td>
      <td width="154">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=8');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_8.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
      <td width="155">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=9');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_9.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
      <td width="102">
	    <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=10');return document.MM_returnValue">
	      <img src="/houses/#url.fhe_id#/#url.fhe_id#_10.jpg" width="100" height="75" border="1" alt="No Image Available">
        </a> </div></td>
    </tr>
  </table>
</cfoutput>
<hr width="100%" noshade>
<table width="100%"  border="0">
  <tr>
    <th scope="col"><div align="left">Marketing Remarks:</div></th>
  </tr>
  <tr>
    <td><textarea cols="80" rows="6"><cfoutput>#propertylookup.comment#</cfoutput></textarea></td>
  </tr>
</table>
<hr width="100%" noshade>
<cfoutput>
<table width="100%"  border="0">
  <tr>
    <th scope="col"><div align="left">Fhe_Id: #propertylookup.fhe_id#</div></th>
  </tr>
  <tr>
    <td>#propertylookup.house_number# #propertylookup.street_name# #propertylookup.street_type#</td>
  </tr>
  <tr>
    <td>#propertylookup.city#,#propertylookup.state# #propertylookup.zip_code#</td>
  </tr>
</table>
</cfoutput>
<br>
<hr width="100%" noshade>
<cfoutput>
<table width="100%"  border="0">
  <tr>
    <th width="377" colspan="3" scope="col"><div align="left">Interior</div></th>
    <th width="1%" rowspan="9" valign="top" bgcolor="##CCCCCC" scope="col"><div align="center"></div></th>
    <th width="377" colspan="2" scope="col"><div align="left">Exterior</div></th>
  </tr>
  <tr>
    <td width="187"><font size="-1">Property Style: #propertylookup.property_style#</font></td>
    <td width="93"><font size="-1">Lr: #propertylookup.living_room#</font></td>
    <td width="93"><font size="-1">3rd bed: #propertylookup.bed_three#</font></td>
    <td width="187"><font size="-1">Subdivision name: #propertylookup.subdivision_name#</font></td>
    <td width="188"><font size="-1">Location: #propertylookup.location#</font></td>
  </tr>
  <tr>
    <td width="187"><font size="-1">Bedrooms: #propertylookup.num_beds#</font></td>
    <td width="93"><font size="-1">Kit: #propertylookup.kitchen#</font></td>
    <td width="93"><font size="-1">4th bed: #propertylookup.bed_four#</font></td>
    <td width="187"><font size="-1">Community name: #propertylookup.community_name#</font></td>
    <td width="188"><font size="-1">Water: #propertylookup.water#</font></td>
  </tr>
  <tr>
    <td width="187"><font size="-1">Bathrooms: #propertylookup.num_baths#</font></td>
    <td width="93"><font size="-1">Mbr: #propertylookup.master_bedroom#</font></td>
    <td width="93"><font size="-1">5th bed: #propertylookup.bed_five#</font></td>
    <td width="187"><font size="-1">Year Built: #propertylookup.yr_built#</font></td>
    <td width="188"><font size="-1">Water front type:#propertylookup.water_type#</font></td>
  </tr>
  <tr>
    <td width="187"><font size="-1">Square Feet: #propertylookup.sq_feet_heated#</font></td>
    <td width="93"><font size="-1">2nd bed: #propertylookup.bed_two#</font></td>
    <td width="93"><font size="-1">bonus: #propertylookup.bonus_room#</font></td>
    <td width="187"><font size="-1">Architectural Type: #propertylookup.architectural_type#</font></td>
    <td width="188"><font size="-1">Type of Rental: #propertylookup.rental_type#</font></td>
  </tr>
  <tr>
    <td><font size="-1">Sq ft source: #propertylookup.sq_ft_source#</font></td>
    <td colspan="2"><font size="-1">&nbsp;</font></td>
    <td><font size="-1">Total Acreage: #propertylookup.Total_Acreage#</font></td>
    <td><font size="-1">Homeowners Fee / Amt: #propertylookup.home_owners# / #propertylookup.homeowners_fee#</font></td>
  </tr>
  <tr>
    <td><font size="-1">Furnished: #propertylookup.furnished#</font></td>
    <td colspan="2"><font size="-1">&nbsp;</font></td>
    <td><font size="-1">Pool / Type: #propertylookup.pool# / #propertylookup.pool_type#</font></td>
    <td><font size="-1">&nbsp;</font></td>
  </tr>
  <tr>
    <td colspan="3"><font size="-1">Interior Amenities: #propertylookup.int_amenities#</font></td>
    <td colspan="2"><font size="-1">Rental Info: #propertylookup.rental_info#</font></td>
  </tr>
  <tr>
    <td colspan="3"><font size="-1">Appliances included: #propertylookup.appliances#</font></td>
    <td colspan="2"><font size="-1">Community Features: #propertylookup.community_features#</font></td>
  </tr>
</table>
</cfoutput>
<hr width="100%" noshade>
<table width="100%"  border="0">
  <tr>
    <th width="50%" scope="col"><a href="http://agent.nearbyhomesales.com/XFU9R5vyP03CqF5c6O0sDk0Jd5mYF0Wi">NEARBY HOME SALES</a> </th>
    <th width="50%" scope="col"><a href="http://agent.schooldigest.com/K8V5CWxWGNemx47OGf0Z74KzA2in8X6o">SCHOOL INFORMATION</a></th>
    <th width="50%" scope="col"><a href="%20http://agent.relocationdigest.com/HY555ad019E7d3p6h45ayQS0011m0k49">RELOCATION INFORMATION</a></th>
  </tr>
</table>
<hr width="100%" noshade>
<cfoutput query="agentlookup">
<table width="100%"  border="0">
  <tr>
    <td width="15%" rowspan="5" valign="top"><img src="../agents/agentimage/#agentid#/#agentid#.jpg" alt="Agent Picture Not Available" height="115" width="110"></td>
    <td width="85%">Agent Name: #fname# #lname#</td>
  </tr>
  <tr>
    <td>Agent Address: #company_address#</td>
  </tr>
  <tr>
    <td>#city#,#state# #zip#</td>
  </tr>
  <tr>
    <td>Agent Phone: #businessph# x#ext# </td>
  </tr>
  <tr>
    <td height="26">Agent Cell Phone: #cellph# </td>
  </tr>
</table>
</cfoutput>
<hr width="100%" noshade>


<!-- InstanceEndEditable -->
    </td>
  </tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->