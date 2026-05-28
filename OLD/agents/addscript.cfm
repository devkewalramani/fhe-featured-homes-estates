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
	<!-- InstanceBeginEditable name="Banner_Title" -->ADD PICTURES <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfset image="no">
<cfquery name="addlisting" datasource="custom">
insert into dbo."fhe_listings"(agentid,list_type,list_price,house_number,street_name,street_type,city,state,county,zip_code,unit,condo_bldg,condo_floor,building_floors,garage,garage_type,building_name_number,pets,max_pet_weight,property_style,num_beds,num_baths,sq_feet_heated,living_room,kitchen,master_bedroom,bed_two,bed_three,bed_four,bed_five,bonus_room,sq_ft_source,int_amenities,appliances,furnished,mls,subdivision_name,community_name,development_name,community_features,yr_built,architectural_type,rental_type,rental_info,Total_Acreage,location,water,water_type,pool,pool_type,home_owners,homeowners_fee,elementary_school,middle_jr_school,high_school,comment,agent_name,agent_email,agent_direct_phone,agent_office_phone,office_name,website) values('#form.agentid#','#form.list_type#','#form.list_price#','#form.house_number#','#form.street_name#','#form.street_type#','#form.city#','#form.state#','#form.county#','#form.zip_code#','#form.unit#','#form.condo_bldg#','#form.condo_floor#','#form.building_floors#','#form.garage#','#form.garage_type#','#form.building_name_number#','#form.pets#','#form.max_pet_weight#','#form.property_style#','#form.num_beds#','#form.num_baths#','#form.sq_feet_heated#','#form.living_room#','#form.kitchen#','#form.master_bedroom#','#form.bed_two#','#form.bed_three#','#form.bed_four#','#form.bed_five#','#form.bonus_room#','#form.sq_ft_source#','#form.int_amenities#','#form.appliances#','#form.furnished#','#form.mls#','#form.subdivision_name#','#form.community_name#','#form.development_name#','#form.community_features#','#yr_built#','#architectural_type#','#rental_type#','#rental_info#','#form.Total_Acreage#','#form.location#','#form.water#','#form.water_type#','#form.pool#','#form.pool_type#','#form.home_owners#','#form.homeowners_fee#','#form.elementary_school#','#form.middle_jr_school#','#form.high_school#','#form.comment#','#form.agent_name#','#form.agent_email#','#form.agent_direct_phone#','#form.agent_office_phone#','#form.office_name#','#form.website#')
</cfquery>
<table align="center">
<tr>
<td colspan="2"><div align="center">Your listing has been added.  Would you like to add to pictures?</div></td>
</tr>
<tr>
 <cfoutput>
<td><div align="center">
 <a href="selectlisting.cfm?agentid=#form.agentid#">YES
  </a></div></td></cfoutput>
<td><div align="center">
  <a href="index.cfm">NO
  </a></div></td>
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