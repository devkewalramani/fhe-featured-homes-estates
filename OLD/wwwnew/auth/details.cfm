 
<HEAD>
<TITLE>FHE - Detailed Property Listing</TITLE>
<script language="JavaScript" type="text/JavaScript">
<!--
function MM_goToURL() { //v3.0
  var i, args=MM_goToURL.arguments; document.MM_returnValue = false;
  for (i=0; i<(args.length-1); i+=2) eval(args[i]+".location='"+args[i+1]+"'");
}
//-->
</script>
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#CCCCCC">
  <tr> 
    <td width="774" bgcolor="#FFFFCC"><img src="BANNER-PROPERTY-DETAILS.jpg" width="810" height="100"> 
    </td>
  </tr>
  <tr> 
    <td width="774" height="100%" bgcolor="#FFFFCC"> 
      <cfquery name="propertylookup" datasource="custom">
      select * from dbo."fhe_listings" where fhe_id='#url.fhe_id#' </cfquery> 
      <cfquery name="agentlookup" datasource="custom">
      select * from dbo."agent" where agentid='#propertylookup.agentid#' </cfquery> 
      <cfoutput query="agentlookup"> 
        <table width="100%"  border="0">
          <tr> 
            <td width="15%" rowspan="5" valign="top" bgcolor="##FFFFFF"><img src="../agents/agentimage/#agentid#/#agentid#.jpg" alt="Agent Picture Not Available" height="115" width="110"></td>
            <td width="85%" bgcolor="##FFFFFF"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Name: <font color="##000000">#fname# #lname#</font></font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFFF"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Address: <font color="##000000">#company_address#</font></font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFFF"><font color="##000000" size="2" face="Verdana, Arial, Helvetica, sans-serif">#city#,#state# 
              #zip#</font></td>
          </tr>
          <tr> 
            <td bgcolor="##FFFFFF"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Phone: <font color="##000000">#businessph# x#ext# </font></font></td>
          </tr>
          <tr> 
            <td height="26" bgcolor="##FFFFFF"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif">Agent 
              Cell Phone: <font color="##000000">#cellph# </font></font></td>
          </tr>
        </table>
      </cfoutput> <br> <hr width="100%" noshade> <cfoutput> 
        <table width="531" height="396"  border="0" align="center">
          <tr> 
            <td width="102" height="79"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=1');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_1.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="154"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=2');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_2.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="155"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=3');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_3.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="102"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=4');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_4.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
          </tr>
          <tr> 
            <td width="102" height="230"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=5');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_5.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td colspan="2" bgcolor="##FFFFCC"> 
              <div align="center"> 
                <iframe height="100%" width="100%"  align="middle" frameborder="0" id="master" scrolling="no" src="" > 
                </iframe>
              </div></td>
            <td width="102"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=6');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_6.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
          </tr>
          <tr> 
            <td width="102"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=7');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_7.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="154"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=8');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_8.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="155"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=9');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_9.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
            <td width="102"> <div align="center"><a href="javascript:;" onClick="MM_goToURL('master','display.cfm?fhe_id=#url.fhe_id#&image=10');return document.MM_returnValue"> 
                <img src="/houses/#url.fhe_id#/#url.fhe_id#_10.jpg" width="100" height="75" border="1" alt="No Image Available"> 
                </a> </div></td>
          </tr>
        </table>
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
            <th scope="col"><div align="left"><font size="1" face="Verdana, Arial, Helvetica, sans-serif">Fhe_Id: 
                #propertylookup.fhe_id#</font></div></th>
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
        <table width="100%"  border="0">
          <tr> 
            <th colspan="3" bgcolor="##990033" scope="col"> 
              <div align="left"><img src="title-interior.jpg" width="328" height="25"></div></th>
            <th width="10" rowspan="9" valign="top" bgcolor="##CCCCCC" scope="col"><div align="center"></div></th>
            <th colspan="2" bgcolor="##990033" scope="col"> 
              <div align="left"><img src="title-exterior.jpg" width="328" height="25"></div></th>
          </tr>
          <tr> 
            <td width="169"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Property 
              Style: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.property_style#</font></td>
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Lr:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.living_room#</font></td>
            <td width="157"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">3rd 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_three#</font></td>
            <td width="184"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Subdivision 
              name: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.subdivision_name#</font></td>
            <td width="175"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Location: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.location#</font></td>
          </tr>
          <tr> 
            <td width="169"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Bedrooms: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.num_beds#</font></td>
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Kit:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.kitchen#</font></td>
            <td width="157"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">4th 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_four#</font></td>
            <td width="184"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Community 
              name: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.community_name#</font></td>
            <td width="175"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Water: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.water#</font></td>
          </tr>
          <tr> 
            <td width="169"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Bathrooms: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.num_baths#</font></td>
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Mbr: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.master_bedroom#</font></td>
            <td width="157"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">5th 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_five#</font></td>
            <td width="184"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Year 
              Built: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.yr_built#</font></td>
            <td width="175"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Water 
              front type:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.water_type#</font></td>
          </tr>
          <tr> 
            <td width="169"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Square 
              Feet: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.sq_feet_heated#</font></td>
            <td width="176"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">2nd 
              bed: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.bed_two#</font></td>
            <td width="157"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">bonus: 
              </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.bonus_room#</font></td>
            <td width="184"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Architectural 
              Type: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.architectural_type#</font></td>
            <td width="175"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Type 
              of Rental: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.rental_type#</font></td>
          </tr>
          <tr> 
            <td><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Sq 
              ft source: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.sq_ft_source#</font></td>
            <td colspan="2"><font size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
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
            <td colspan="2"><font size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
            <td><font color="##990000" size="1" face="Verdana, Arial, Helvetica, sans-serif">Pool 
              / Type: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.pool# 
              / #propertylookup.pool_type#</font></td>
            <td><font size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp;</font></td>
          </tr>
          <tr> 
            <td colspan="3"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Interior 
              Amenities: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.int_amenities#</font></td>
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Rental 
              Info:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.rental_info#</font></td>
          </tr>
          <tr> 
            <td colspan="3"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Appliances 
              included:</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
              #propertylookup.appliances#</font></td>
            <td colspan="2"><font color="##990033" size="1" face="Verdana, Arial, Helvetica, sans-serif">Community 
              Features: </font><font size="1" face="Verdana, Arial, Helvetica, sans-serif">#propertylookup.community_features#</font></td>
          </tr>
        </table>
      </cfoutput> <hr width="100%" noshade> <table width="100%"  border="0">
        <tr> 
          <th width="50%" scope="col"><input type="button" value="School Info"></th>
          <th width="50%" scope="col"><input type="button" value="Demographics"></th>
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
  <tr> 
    <td bgcolor="#FFFFFF"> <div align="left"><img src="copyright.jpg" width="700" height="15"></div></td>
  </tr>
</table>
</BODY>
