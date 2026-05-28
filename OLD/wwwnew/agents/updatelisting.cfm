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

<cfquery name="lookupagent" datasource="custom">
select *
from dbo."agent"
where agentid='#URL.agentid#'
</cfquery>

<cfquery name="lookuplisting" datasource="custom">
select *
from dbo."fhe_listings"
where fhe_id='#URL.fhe_id#'
</cfquery>

<center>
  <strong>UPDATE LISTING</strong>
</center>
<hr width="100%">
<cfoutput query="lookuplisting">
<cfform method="post" action="updatescript.cfm?fhe_id=#URL.fhe_id#&agentid=#URL.agentid#" >
  <table width="100%"  border="0">
    <tr bgcolor="##CCCCCC">
      <th colspan="4" scope="col">General Info </th>
    </tr>
	<tr>
	  <th scope="col" colspan="2"><div align="center">Agent Id</div></th>
      <th scope="col" colspan="2"><div align="center">List Type</div></th>
    </tr>
    <tr>
	<td colspan="2" align="center">
	  <div align="center">
	    <input type="text" readonly="yes" name="agentid" value="#URL.agentid#">
		  </div></td> 
      <td colspan="2" align="center">
	    <div align="center">Currently Selected:<br> 
	      <font color="##FF0000"><strong>#List_Type#</strong></font><br>
	          <select name="List_Type"  tabindex="1" >
	            <option value="#List_Type#">Select One</option>
		        <option value="Real estate agent">Real estate agent</option>
		        <option value="For sale by owner">For sale by owner</option>
		        <option value="Builder">Builder</option>
              </select>
        </div></td> 
    </tr>
    <tr>
      <th width="22%"  scope="col"><div align="center">List Price<br>
            <em><font size="-1">Do not use commas or a $</font></em> </div></th>
	  <th width="28%" scope="col"><div align="center">House Number</div></th>
	  <th width="29%" scope="col"><div align="center">Street Name</div></th>
	  <th width="21%" scope="col"><div align="center">Street Type</div></th>
    </tr>
    <tr>
      <td >
          <div align="center">
            <cfinput type="text" name="List_Price" required="yes" message="Please enter a list price" tabindex="2" validate="integer"value="#list_price#">
          </div></td>
      <td><div align="center">
        <cfinput type="text" name="House_Number" tabindex="3" value="#house_number#">
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="Street_Name" required="yes" message="Please enter a street name" tabindex="4" value="#street_name#">
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="Street_Type" tabindex="5" value="#street_type#">
      </div></td>
    </tr>
 <tr>
      <th  scope="col"><div align="center">City</div></th>
	  <th scope="col"><div align="center">State</div></th>
	  <th scope="col"><div align="center">County</div></th>
	  <th scope="col"><div align="center">Zip Code</div></th>
    </tr>
    <tr>
      <td >
          <div align="center">
            <cfinput type="text" name="City" required="yes" message="Please enter a city" tabindex="6" value="#city#">
          </div></td>
      <td><div align="center">Currently Selected:<br> 
        <font color="##FF0000"><strong>#state#</strong></font><br>
              <select name="state" tabindex="7" >
	            <option value="#state#">Select One</option>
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
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="County" value="#county#">
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="Zip_Code" required="yes" message="Please enter a zip code" tabindex="8" value="#zip_code#">
      </div></td>
    </tr>
	<tr>
      <th scope="col"><div align="center">Unit Number</div></th>
	  <th scope="col"><div align="center">Condo BLDG</div></th>
	  <th scope="col"><div align="center">Condo Floor</div></th>
	  <th scope="col"><div align="center">Building number of floors</div></th>
    </tr>
    <tr>
      <td >
            <div align="center">
              <input type="text" name="Unit" tabindex="9" value="#unit#">
            </div></td><td><div align="center">
              <input type="text" name="Condo_BLDG" tabindex="10" value="#condo_bldg#">
            </div></td>
      <td><div align="center">
        <input type="text" name="Condo_Floor" tabindex="11" value="#condo_floor#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Building_Floors" tabindex="12" value="#building_floors#">
      </div></td>
    </tr>
	<tr>
	<th scope="col"><div align="center">Garage (Yes/No) </div></th>
      <th scope="col"><div align="center">Type (Attached/Dettached</div></th>
      <th scope="col"><div align="center">Building name/number</div></th>
	  <th scope="col"><div align="center">Pets (Yes/No)</div></th>
    </tr>
    <tr>
	 <td><div align="center">
	   <input type="text" name="garage" value="#garage#">
	   </div></td> 
      <td><div align="center">
        <input type="text" name="garage_type" value="#garage_type#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Building_Name_Number" tabindex="13" value="#building_name_number#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Pets" tabindex="14" value="#pets#">
      </div></td>
    </tr>
	<tr>
	  <th scope="col"><div align="center">Maximum Pet weight</div></th>
	  <th scope="col"><div align="center"></div></th>
	  <th scope="col"><div align="center"></div></th>
	  <th scope="col"><div align="center"></div></th>
    </tr>
    <tr>
	<td><div align="center">Currently Selected: <font color="##FF0000"><strong>#max_pet_weight#</strong></font><br>        
	        <select name="max_pet_weight" tabindex="15" value="#max_pet_weight#">
	          <option value="#max_pet_weight#">Select One</option>
	          <option value="0-10">0-10</option>
	          <option value="20-30">20-30</option>
	          <option value="40-50">40-50</option>
	          <option value="50-100">50-100</option>
	          <option value="No Max">No Max</option>
	          </select>
	  </div></td>
	 <td><div align="center"></div></td> 
      <td><div align="center"></div></td>
      <td><div align="center"></div></td>
    </tr>
  </table> 

 <table width="100%"  border="0">
    <tr bgcolor="##CCCCCC">
      <th colspan="4" scope="col">Interior Information</th>
    </tr>
    <tr>
      <th scope="col"><div align="center">Property Style </div></th>
	  <th scope="col"><div align="center">Number of Bedrooms</div></th>
	  <th scope="col"><div align="center">Number of Baths</div></th>
	  <th scope="col"><div align="center">Square foot living </div></th>
    </tr>
	<tr>
      <td><div align="center">Currently Selected:<br><strong><font color="##FF0000">#property_style#</font></strong>
        <br>
        <select name="Property_Style" tabindex="16" >
	      <option value="#property_style#">Select One</option>
	      <option value="Single family home">Single family home</option>
	      <option value="Townhouse">Townhouse</option>
	      <option value="Condo">Condo</option>
	      <option value="Duplex">Duplex</option>
	      <option value="Co-op">Co-op</option>
	      <option value="Manufactured home w/ land">Manufactured home w/ land</option>
	      <option value="Mobile home">Mobile home</option>
		  <option value="Vacant Lot">Vacant Lot</option>
	      <option value="Planned Unit Development">Planned Unit Development</option>
	      <option value="Pre-construction Home">Pre-construction Home</option>
	      <option value="Pre-construction condo/town home">Pre-construction condo/town home</option>
	      <option value="SFR Rental">Single Family Rental Rental</option>
	      <option value="Condo/Rental Home Rental">Condo/Rental Home Rental</option>
	      </select>
      </div></td>
	  <td><div align="center">
	    Currently Selected: <br><strong><font color="##FF0000">#num_beds#</font></strong><br>
	    <select name="Num_Beds"  tabindex="17" >
	      <option value="#num_beds#">Select One</option>
	      <option value="1">1</option>
	      <option value="2">2</option>
	      <option value="3">3</option>
	      <option value="4">4</option>
	      <option value="5">5</option>
	      <option value="6">6</option>
	      <option value="7">7</option>
	      <option value="8">8</option>
	      <option value="9">9</option>
	      <option value="10">10</option>
	      </select>
	    </div></td>
      <td><div align="center">Currently Selected:<br> 
        <strong><font color="##FF0000">#num_baths#</font></strong>
        <br>
        <select name="Num_Baths" tabindex="18" >
	      <option value="#num_baths#">Select One</option>
	      <option value="1">1</option>
	      <option value="2">2</option>
	      <option value="3">3</option>
	      <option value="4">4</option>
	      <option value="5">5</option>
	      <option value="6">6</option>
	      <option value="7">7</option>
	      <option value="8">8</option>
	      <option value="9">9</option>
	      <option value="10">10</option>
	      </select>
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="Sq_Feet_heated" required="yes" message="Please enter total square feet" tabindex="19" value="#sq_feet_heated#">
      </div></td>
    </tr>
	<tr>
      <th scope="col"><div align="center">Living room size</div></th>
	  <th scope="col"><div align="center">Kitchen size</div></th>
	  <th scope="col"><div align="center">Master bedroom size</div></th>
	  <th scope="col"><div align="center">2nd bedroom size</div></th>
    </tr>
	<tr>
      <td><div align="center">
        <input type="text" name="Living_Room" tabindex="20" value="#living_room#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Kitchen" tabindex="21" value="#kitchen#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Master_Bedroom" tabindex="22" value="#master_bedroom#">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_two" tabindex="23" value="#bed_two#">
      </div></td>
    </tr>
	<tr>
      <th scope="col"><div align="center">3rd bedroom size</div></th>
	  <th scope="col"><div align="center">4th bedroom size</div></th>
	  <th scope="col"><div align="center">5th bedroom size</div></th>
	  <th scope="col"><div align="center">Bonus Room size</div></th>
    </tr>
	<tr>
      <td><div align="center">
        <input type="text" name="bed_three" tabindex="24" value="#bed_three#">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_four" tabindex="25" value="#bed_four#">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_five" tabindex="26" value="#bed_five#">
      </div></td>
      <td><div align="center">
        <input type="text" name="Bonus_Room" tabindex="27" value="#bonus_room#">
      </div></td>
    </tr>
	<tr>
      <th scope="col"><div align="center">Square ft source </div></th>
	  <th scope="col"><div align="center">Interior Amenities</div></th>
	  <th scope="col"><div align="center">Appliances included </div></th>
	  <th scope="col"><div align="center">Furnished</div></th>
    </tr>
	<tr>
      <td valign="top">
        <div align="center">
          <select name="sq_ft_source" tabindex="28" value="#sq_ft_source#">
	          <option value="">Select One</option>
	          <option value="Owner">Owner</option>
	          <option value="Appraisal">Appraisal</option>
	          <option value="Builder">Builder</option>
	          <option value="Public Records">Public Records</option>
	          </select>
        </div></td>
      <td>
            <div align="center">Currently Selected:<br>
              <textarea cols="15" rows="1" readonly style="background-color:##FF0000" name="int_amenities">#int_amenities#</textarea>
              <br>
              <select name="int_amenities2" size="3" tabindex="29" >
			  <option value="" selected>N/A</option>
                  <option value="Hardwood floors">Hardwood floors</option>
	              <option value="Tile">Tile</option>
	              <option value="Carpet">Carpet</option>
	              <option value="Vaulted ceilings">Vaulted ceilings</option>
	              <option value="Walk-in closets">Walk-in closets</option>
	              <option value="Fireplace">Fireplace</option>
	              <option value="Forced Air">Forced Air</option>
	              <option value="Basement">Basement</option>
	              <option value="Laundry hook up">Laundry hook up</option>
	              <option value="Security Alarm">Security Alarm</option>
	              <option value="Eat in Kitchen">Eat in Kitchen</option>
	              <option value="Disability Features">Disability Features</option>
	              <option value="Den/Office">Den/Office</option>
	              <option value="Family/great room">Family/great room</option>
                </select>
              <br>
              <font size="-1">hold down ctrl  to select more than 1 </font><br>
            </div></td>
			<td><div align="center">Currently Selected:<br>
              <textarea cols="15" rows="1" readonly style="background-color:##FF0000" name="appliances">#appliances#</textarea> 
              <br>			
                <select name="appliances2" size="3" multiple  tabindex="30">
				<option value="" selected>N/A</option>
	            <option value="Washer">Washer</option>
		        <option value="Dryer">Dryer</option>
		        <option value="Fridge">Fridge</option>
		        <option value="Range">Range</option>
		        <option value="Dishwasher">Dishwasher</option>
		        <option value="Garbage disposal">Garbage disposal</option>
	            </select>
            <br>
            <font size="-1">hold down ctrl to select more than 1 </font> </div></td>
      <td valign="top"><div align="center">Currently Selected:<br>
        <strong><font color="##FF0000">#furnished#</font></strong>
        <br>
        <select name="furnished" tabindex="31" value="#furnished#">
	      <option value="#furnished#">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	      </select>
      </div></td>
    </tr>
</table>

<table width="100%"  border="0">
    <tr bgcolor="##CCCCCC">
      <th colspan="4" scope="col">Exterior Information</th>
    </tr>
	<tr>
      <th scope="col" colspan="4">MLS ##</th>
    </tr>
	<tr>
	<td colspan="4"><div align="center">
	  <input name="mls" type="text" value="#mls#">
	  </div></td>
	</tr>
	<tr>
      <th scope="col">Subdivision name</th>
	  <th scope="col">Community name</th>
	  <th scope="col">Development name</th>
	  <th scope="col">Community Features</th>
    </tr>
	<tr>
      <td valign="top"><div align="center">
        <input type="text" name="Subdivision_name" tabindex="32" value="#subdivision_name#">
      </div></td>
      <td valign="top"><div align="center">
        <input type="text" name="Community_name" tabindex="33" value="#community_name#">
      </div></td>
      <td valign="top"><div align="center">
        <input type="text" name="Development_name" tabindex="34" value="#development_name#">
      </div></td>
      <td><div align="center">
        Currently Selected:<br>
              <textarea cols="15" rows="1" readonly style="background-color:##FF0000" name="community_features">#community_features#</textarea>
              <br>
        <select name="community_features2" size="3" multiple  tabindex="35" >
		<option value="" selected>N/A</option>
	      <option value="Clubhouse/Rec room">Clubhouse/Rec room</option>
	      <option value="Active adult community">Active adult community</option>
	      <option value="Tennis">Tennis</option>
	      <option value="Playground">Playground</option>
	      <option value="Horses allowed">Horses allowed</option>
	      <option value="Equestrian facilities">Equestrian facilities</option>
	      <option value="Close to schools">Close to schools</option>
	      <option value="Close to shops">Close to shops</option>
	      <option value="Close to dining">Close to dining</option>
	      <option value="Airstrip available">Airstrip available</option>
	      <option value="Golf course">Golf course</option>
	      <option value="Exercise Room">Exercise room</option>
	      <option value="Dock Available">Dock Available</option>
	      <option value="Pool">Pool</option>
	      <option value="Trash Included">Trash Included</option>
	      <option value="Cable Included">Cable Included</option>
	      <option value="Water/Sewer Included">Water/Sewer Included</option>
	      <option value="Security gate">Security gate</option>
	      <option value="Boat Ramp">Boat Ramp</option>
	      </select>
        <br>
        <font size="-1">hold down ctrl to select more than 1 </font>      </div></td>
    </tr>
	 <tr>
	  <th scope="col"><div align="center">Year Built</div></th>
	  <th scope="col"><div align="center">Architectural Type</div></th>
	  <th scope="col"><div align="center">Type of Rental</div></th>
	  <th scope="col"><div align="center">Rental Info</div></th>
    </tr>
	<tr>
	<td valign="top"><div align="center">
	  <input name="yr_built" value="#yr_built#">
	  </div></td>
	<td valign="top"><div align="center">Currently Selected:<br>
	  <strong><font color="##FF0000">#architectural_type#</font></strong>
	  <br>
	  <select name="architectural_type">
	    <option value="#architectural_type#">Select One</option>
	    <option value="Traditional">Traditional</option>
	    <option value="Contemporary">Contemporary</option>
	    <option value="Colonial">Colonial</option>
	    <option value="Ranch">Ranch</option>
	    <option value="Other">Other</option>
	    </select>
	  </div></td>
	<td valign="top"><div align="center">Currently Selected:<br>
	  <strong><font color="##FF0000">#rental_type#</font></strong>
	  <br>
	  <select name="rental_type" >
	    <option value="#rental_type#">Select One</option>
	    <option value="Vacation">Vacation</option>
	    <option value="Seasonal">Seasonal</option>
	    <option value="Annual">Annual</option>
	    <option value="Seasonal/Annual">Seasonal/Annual</option>
	    </select>
	  </div></td>
	<td><div align="center">Currently Selected:<br>
              <textarea cols="15" rows="1" readonly style="background-color:##FF0000" name="rental_info">#rental_info#</textarea>
              <br>
	  <select name="rental_info2" multiple size="3" >
	    <option value="" selected>N/A</option>
	    <option value="Furnished">Furnished</option>
	    <option value="Unfurnished">Unfurnished</option>
	    <option value="High Speed Internet">High Speed Internet</option>
	    <option value="Washer/dryer included">Washer/dryer included</option>
	    <option value="Washer/dryer hook up">Washer/dryer hook up</option>
	    <option value="Dishwasher">Dishwasher</option>
	    <option value="Water/Sewer included">Water/Sewer included</option>
	    <option value="Fitnes">Fitnes</option>
	    <option value="Cable included">Cable included</option>
	    <option value="All Utilities included">All Utilities included</option>
	    <option value="Short term/corporate lease available">Short term/corporate lease available</option>
	    </select>
	  <br>
	  <font size="-1">hold down ctrl to select more than 1 </font>	  <br>
	</div></td>
	</tr>
    <tr>
      <th scope="col"><div align="center">Total Acreage</div></th>
	  <th scope="col"><div align="center">Location</div></th>
	  <th scope="col"><div align="center">Water (Yes/No)</div></th>
	  <th scope="col"><div align="center">Water front type</div></th>
    </tr>
	<tr>
      <td><div align="center">
        <input type="text" name="Total_Acreage" tabindex="36" value="#total_acreage#">
      </div></td>
	  <td><div align="center">Currently Selected:<br> 
	    <strong><font color="##FF0000">#location#</font></strong>
	    <br>
	    <select name="Location" tabindex="37">
	      <option value="#location#">Select One</option>
	      <option value="In city limits">In city limits</option>
	      <option value="Conservation area">Conservation area</option>
	      <option value="Corner lot">Corner lot</option>
	      <option value="Corner unit">Corner unit</option>
	      <option value="Golf course frontage">Golf course frontage</option>
	      <option value="In county">In county</option>
	      <option value="Zoning permits horses">Zoning permits horses</option>
	      </select>
	    </div></td>
     <td><div align="center">
       <input type="text" name="Water" tabindex="38" value="#water#">
     </div></td>
      <td><div align="center">Currently Selected:<br> 
	    <strong><font color="##FF0000">#Water_Type#</font></strong>
	    <br>
        <select name="Water_Type" tabindex="39" >
	      <option value="#Water_Type#">Select One</option>
	      <option value="Lake Frontage">Lake Frontage</option>
	      <option value="Water view">Water view</option>
	      <option value="Water access">Boat Ramp</option>
	      <option value="Beach front">Beach front</option>
	      <option value="Beach access">Beach access</option>
	      </select>
      </div></td>
    </tr>
	<tr>
      <th scope="col"><div align="center">Pool (Yes/No) </div></th>
	  <th scope="col"><div align="center">Pool Type</div></th>
	  <th scope="col"><div align="center">Homeowners Fee (Yes/No)</div></th>
	  <th scope="col"><div align="center">HomeOwners Fee Amount</div></th>
    </tr>
	<tr>
	<td valign="top"><div align="center">
	  <input type="text" name="Pool" tabindex="40" value="#pool#">
	  </div></td>
      <td><div align="center">
        <input type="text" name="Pool_Type" tabindex="41" value="#pool_type#">
        <br>
        <font size="-1">hold down ctrl to select more than 1 </font>      </div></td>
	  <td valign="top"><div align="center">
	    <input type="text" name="home_owners" tabindex="42" value="#home_owners#"> 
	    
	    </div></td>
	  <td valign="top"><div align="center">
	    <cfinput type="text" name="Homeowners_Fee" tabindex="43" required="yes" message="Please specify the home owners fee, 0 for none" value="#homeowners_fee#">
	    </div></td>
	</tr>
	<tr>
      <th scope="col"><div align="center">Elementary School</div></th>
	  <th scope="col"><div align="center">Middle or Junior High school</div></th>
	  <th scope="col"><div align="center">High School</div></th>
	  <th scope="col"><div align="center"></div></th>
    </tr>
	<tr>
	<td><div align="center">
	  <input type="text" name="Elementary_School" tabindex="44" value="#Elementary_School#">
	  </div></td>
	  <td><div align="center">
	    <input type="text" name="Middle_JR_School" tabindex="45" value="#Middle_JR_School#">
	    </div></td>
	  <td><div align="center">
	    <input type="text" name="High_School" tabindex="46" value="#High_School#">
	    </div></td>
	  <td><div align="center"></div></td>
	</tr>
	<tr>
      <th scope="col" colspan="4">Marketing remarks</th>
    </tr>
	<tr>
	<td colspan="4" align="center">
	  <textarea name="comment" cols="80" rows="3" tabindex="47">#comment#</textarea></td>
	</tr>
</table>
<table width="100%"  border="0">
    <tr bgcolor="##CCCCCC">
      <th colspan="4" scope="col"><input type="submit" name="submit" value="Update Listing"></th>
    </tr>
</table>
</cfform></cfoutput>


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