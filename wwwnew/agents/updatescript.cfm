<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->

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
    <td width="774" height="100%" bgcolor="#FFFFFF">	  <!-- InstanceBeginEditable name="body" -->

<cfquery name="updatelisting" datasource="custom">
UPDATE fhe_listings SET agentid='#form.agentid#',list_type='#form.list_type#',list_price='#form.list_price#',house_number='#form.house_number#',street_name='#form.street_name#',street_type='#form.street_type#',city='#form.city#',state='#form.state#',county='#form.county#',zip_code='#form.zip_code#',unit='#form.unit#',condo_bldg='#form.condo_bldg#',condo_floor='#form.condo_floor#',building_floors='#form.building_floors#',garage='#form.garage#',garage_type='#form.garage_type#',building_name_number='#form.building_name_number#',pets='#form.pets#',max_pet_weight='#form.max_pet_weight#',property_style='#form.property_style#',num_beds='#form.num_beds#',num_baths='#form.num_baths#',sq_feet_heated='#form.sq_feet_heated#',living_room='#form.living_room#',kitchen='#form.kitchen#', master_bedroom='#form.master_bedroom#',bed_two='#form.bed_two#',bed_three='#form.bed_three#',bed_four='#form.bed_four#',bed_five='#form.bed_five#',bonus_room='#form.bonus_room#',sq_ft_source='#form.sq_ft_source#',int_amenities='#form.int_amenities#,#form.int_amenities2#',appliances='#form.appliances#,#form.appliances2#',furnished='#form.furnished#',mls='#form.mls#',subdivision_name='#form.subdivision_name#',community_name='#form.community_name#',development_name='#form.development_name#',community_features='#form.community_features#,#form.community_features2#',yr_built='#yr_built#',architectural_type='#form.architectural_type#',rental_type='#form.rental_type#',rental_info='#rental_info#,#rental_info2#',total_acreage='#form.Total_Acreage#',location='#form.location#',water='#form.water#',water_type='#form.water_type#',pool='#form.pool#',pool_type='#form.pool_type#',home_owners='#form.home_owners#',homeowners_fee='#form.homeowners_fee#',elementary_school='#form.elementary_school#',middle_jr_school='#form.middle_jr_school#',high_school='#form.high_school#',comment='#form.comment#' where fhe_id='#URL.fhe_id#'
</cfquery>
<table align="center">
<tr>
<td colspan="2"><div align="center">Your listing has been updated </div></td>
</tr>
<tr>
<td> <a href=""><img src="./images/close.jpg" border="0"  onClick="window.close()"></a><br></td>
</tr>
</table>

<!-- InstanceEndEditable -->
    </td>
	</tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->