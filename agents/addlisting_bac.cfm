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

<center>
  <strong>ADD A NEW LISTING</strong>
</center>
<hr width="100%">
<cfoutput query="lookupagent">
<cfform method="post" action="addscript.cfm">
  <table width="100%"  border="0">
    <tr>
      <th colspan="5" scope="col">General Info </th>
    </tr>
	<tr bgcolor="##CCCCCC">
	  <th colspan="3" scope="col">Agent Id</th>
      <th colspan="2" scope="col"><font color="##FF0000">*</font>List Type</th>
    </tr>
    <tr bgcolor="##CCCCCC">
	<td colspan="3" align="center">
	  <input type="text" readonly="yes" name="agentid" value="#URL.agentid#">		</td> 
      <td colspan="2" align="center">
	  <cfselect name="List_Type" required="yes" message="Please select a Listing Type" tabindex="1">
	  <option value="">Select One</option>
		<option value="Real estate agent">Real estate agent</option>
		<option value="For sale by owner">For sale by owner</option>
		<option value="Builder">Builder</option>
        </cfselect>		</td> 
    </tr>
    <tr bgcolor="##CCCCCC">
      <th colspan="2" scope="col"><font color="##FF0000">*</font> List Price<br>
        <em><font size="-1">Do not use commas or a $</font></em> </th>
	  <th scope="col">House Number</th>
	  <th scope="col"><font color="##FF0000">*</font> Street Name</th>
	  <th scope="col">Street Type</th>
    </tr>
    <tr bgcolor="##CCCCCC">
      <td colspan="2"><cfinput type="text" name="List_Price" required="yes" message="Please enter a list price" tabindex="2" validate="integer"></td>
      <td><cfinput type="text" name="House_Number" tabindex="3"></td>
      <td><cfinput type="text" name="Street_Name" required="yes" message="Please enter a street name" tabindex="4"></td>
      <td><cfinput type="text" name="Street_Type" tabindex="5"></td>
    </tr>
 <tr bgcolor="##CCCCCC">
      <th colspan="2" scope="col"><font color="##FF0000">*</font> City</th>
	  <th scope="col"><font color="##FF0000">*</font> State</th>
	  <th scope="col">County</th>
	  <th scope="col"><font color="##FF0000">*</font> Zip Code</th>
    </tr>
    <tr bgcolor="##CCCCCC">
      <td colspan="2"><cfinput type="text" name="City" required="yes" message="Please enter a city" tabindex="6"></td>
      <td>
	  <cfselect name="state" required="yes" message="Please select a State" tabindex="7">
	  <option value="">Select One</option>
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
        </cfselect>	  </td>
      <td><cfinput type="text" name="County"></td>
      <td><cfinput type="text" name="Zip_Code" required="yes" message="Please enter a zip code" tabindex="8"></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th colspan="2" scope="col">Unit Number</th>
	  <th scope="col">Condo BLDG</th>
	  <th scope="col">Condo Floor</th>
	  <th scope="col">Building number of floors</th>
    </tr>
    <tr bgcolor="##CCCCCC">
      <td colspan="2"><input type="text" name="Unit" tabindex="9"></td>
      <td><input type="text" name="Condo_BLDG" tabindex="10"></td>
      <td><input type="text" name="Condo_Floor" tabindex="11"></td>
      <td><input type="text" name="Building_Floors" tabindex="12"></td>
    </tr>
	<tr bgcolor="##CCCCCC">
	<th scope="col"><font color="##FF0000">*</font> Garage</th>
      <th scope="col">Type</th>
      <th scope="col">Building name/number</th>
	  <th scope="col">Pets Y/N</th>
	  <th scope="col">Maximum Pet weight</th>
	  
    </tr>
    <tr bgcolor="##CCCCCC">
	 <td><cfselect name="garage" required="yes" message="Please specify if the property has a garage">
	 <option value="">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	 </cfselect></td>
      <td><select name="garage_type">
	  <option value="">Select One</option>
	      <option value="Attached">Attached</option>
	      <option value="Dettached">Dettached</option>
	  </select></td>
      <td><input type="text" name="Building_Name_Number" tabindex="13"></td>
      <td><select name="Pets" tabindex="14">
	  <option value="">Select One</option>
	  <option value="Yes">Yes</option>
	  <option value="No">No</option>
	  </select></td>
      <td><select name="max_pet_weight" tabindex="15">
	  <option value="">Select One</option>
	  <option value="0-10">0-10</option>
	  <option value="20-30">20-30</option>
	  <option value="40-50">40-50</option>
	  <option value="50-100">50-100</option>
	  <option value="No Max">No Max</option>
	  </select></td>
     
    </tr>
  </table> 

 <table width="100%"  border="0">
    <tr>
      <th colspan="4" scope="col">Interior Information</th>
    </tr>
    <tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center"><font color="##FF0000">*</font>Property Style </div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Number of Bedrooms</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Number of Baths</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Square foot living </div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td><div align="center">
        <cfselect name="Property_Style" required="yes" message="Please select a property style" tabindex="16">
	      <option value="">Select One</option>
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
	      </cfselect>
      </div></td>
	  <td><div align="center">
	    <cfselect name="Num_Beds" required="yes" message="Please select number of bedrooms" tabindex="17">
	      <option value="">Select One</option>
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
	      </cfselect>
	    </div></td>
      <td><div align="center">
        <cfselect name="Num_Baths" required="yes" message="Please select number of Baths" tabindex="18">
	      <option value="">Select One</option>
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
	      </cfselect>
      </div></td>
      <td><div align="center">
        <cfinput type="text" name="Sq_Feet_heated" required="yes" message="Please enter total square feet" tabindex="19">
      </div></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center">Living room size</div></th>
	  <th scope="col"><div align="center">Kitchen size</div></th>
	  <th scope="col"><div align="center">Master bedroom size</div></th>
	  <th scope="col"><div align="center">2nd bedroom size</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td><div align="center">
        <input type="text" name="Living_Room" tabindex="20">
      </div></td>
      <td><div align="center">
        <input type="text" name="Kitchen" tabindex="21">
      </div></td>
      <td><div align="center">
        <input type="text" name="Master_Bedroom" tabindex="22">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_two" tabindex="23">
      </div></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center">3rd bedroom size</div></th>
	  <th scope="col"><div align="center">4th bedroom size</div></th>
	  <th scope="col"><div align="center">5th bedroom size</div></th>
	  <th scope="col"><div align="center">Bonus Room size</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td><div align="center">
        <input type="text" name="bed_three" tabindex="24">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_four" tabindex="25">
      </div></td>
      <td><div align="center">
        <input type="text" name="bed_five" tabindex="26">
      </div></td>
      <td><div align="center">
        <input type="text" name="Bonus_Room" tabindex="27">
      </div></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center">Square ft source </div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Interior Amenities</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Appliances included </div></th>
	  <th scope="col"><div align="center">Furnished</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td valign="top">
        <div align="center">
          <select name="sq_ft_source" tabindex="28">
	          <option value="">Select One</option>
	          <option value="Owner">Owner</option>
	          <option value="Appraisal">Appraisal</option>
	          <option value="Builder">Builder</option>
	          <option value="Public Records">Public Records</option>
	          </select>
        </div></td>
      <td>
            <div align="center">
              <cfselect name="int_amenities" size="3" multiple required="yes" message="Please Select Interior Amenities" tabindex="29">
                   <option value="None">None</option>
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
                </cfselect>
              <br>
              <font size="-1">hold down ctrl  to select more than 1 </font>            <br>
            </div></td><td>
              <div align="center">
            <cfselect name="appliances" size="3" multiple required="yes" message="Please select which appliances are included" tabindex="30">
	             <option value="None">None</option>
				<option value="Washer">Washer</option>
		        <option value="Dryer">Dryer</option>
		        <option value="Fridge">Fridge</option>
		        <option value="Range">Range</option>
		        <option value="Dishwasher">Dishwasher</option>
		        <option value="Garbage disposal">Garbage disposal</option>
	            </cfselect>
            <br>
            <font size="-1">hold down ctrl to select more than 1 </font> </div></td>
      <td valign="top"><div align="center">
        <select name="furnished" tabindex="31">
	      <option value="">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	      </select>
      </div></td>
    </tr>
</table>

<table width="100%"  border="0">
    <tr>
      <th colspan="4" scope="col">Exterior Information</th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th colspan="4" scope="col">MLS ##</th>
    </tr>
	<tr bgcolor="##CCCCCC">
	<td colspan="4"><div align="center">
	  <input name="mls" type="text">
	  </div></td>
	</tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col">Subdivision name</th>
	  <th scope="col">Community name</th>
	  <th scope="col">Development name</th>
	  <th scope="col"><font color="##FF0000">*</font>Community Features</th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td valign="top"><div align="center">
        <input type="text" name="Subdivision_name" tabindex="32">
      </div></td>
      <td valign="top"><div align="center">
        <input type="text" name="Community_name" tabindex="33">
      </div></td>
      <td valign="top"><div align="center">
        <input type="text" name="Development_name" tabindex="34">
      </div></td>
      <td><div align="center">
        <cfselect name="community_features" size="3" multiple required="yes" message="Please select community features" tabindex="35">
	      <option value="None">None</option>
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
	      </cfselect>
        <br>
        <font size="-1">hold down ctrl to select more than 1 </font>      </div></td>
    </tr>
	 <tr bgcolor="##CCCCCC">
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Year Built</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Architectural Type</div></th>
	  <th scope="col"><div align="center">Type of Rental</div></th>
	  <th scope="col"><div align="center">Rental Info</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
	<td valign="top"><div align="center">
	  <cfinput name="yr_built" required="yes" message="Please enter the year it was built">
	  </div></td>
	<td valign="top"><div align="center">
	  <cfselect name="architectural_type" required="yes" message="Please select the architectural type">
	    <option value="">Select One</option>
	    <option value="Traditional">Traditional</option>
	    <option value="Contemporary">Contemporary</option>
	    <option value="Colonial">Colonial</option>
	    <option value="Ranch">Ranch</option>
	    <option value="Other">Other</option>
	    </cfselect>
	  </div></td>
	<td valign="top"><div align="center">
	  <select name="rental_type" >
	    <option value="">Select One</option>
	    <option value="Vacation">Vacation</option>
	    <option value="Seasonal">Seasonal</option>
	    <option value="Annual">Annual</option>
	    <option value="Seasonal/Annual">Seasonal/Annual</option>
	    </select>
	  </div></td>
	<td><div align="center">
	  <select name="rental_info" multiple size="3">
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
    <tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center">Total Acreage</div></th>
	  <th scope="col"><div align="center">Location</div></th>
	  <th scope="col"><div align="center">Water</div></th>
	  <th scope="col"><div align="center">Water front type</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td><div align="center">
        <select name="Total_Acreage" tabindex="36">
	      <option value="">Select One</option>
	      <option value="Zero lot line">Zero lot line</option>
	      <option value="Up to 10889 Sq. Ft.">Up to 10889 Sq. Ft.</option>
	      <option value="¼ acre to 21779 Sq ft">¼ acre to 21779 Sq ft</option>
	      <option value="½ acre to 1 acre">½ acre to 1 acre</option>
	      <option value="1 to 2 acres">1 to 2 acres</option>
	      <option value="2 to 5 acres">2 to 5 acres</option>
	      <option value="10+ acres">10+ acres</option>
	      <option value="20+ acres">20+ acres</option>
	      <option value="50+ acres">50+ acres</option>
	      <option value="50+ acres">100+ acres</option>
	      <option value="50+ acres">200+ acres</option>
	      <option value="50+ acres">500+ acres</option>
	      </select>
      </div></td>
	  <td><div align="center">
	    <select name="Location" tabindex="37">
	      <option value="">Select One</option>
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
       <select name="Water" tabindex="38">
	      <option value="">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	      </select>
     </div></td>
      <td><div align="center">
        <select name="Water_Type" tabindex="39">
	      <option value="">Select One</option>
	      <option value="Lake Frontage">Lake Frontage</option>
	      <option value="Water view">Water view</option>
	      <option value="Water access">Boat Ramp</option>
	      <option value="Beach front">Beach front</option>
	      <option value="Beach access">Beach access</option>
	      </select>
      </div></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center"><font color="##FF0000">*</font>Pool</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Pool Type</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>Homeowners Fee?</div></th>
	  <th scope="col"><div align="center"><font color="##FF0000">*</font>HomeOwners Fee Amount</div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
	<td valign="top"><div align="center">
	  <cfselect name="Pool" tabindex="40" required="yes" message="Please select whether it has a pool or not">
	      <option value="">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	      </cfselect>
	  </div></td>
      <td><div align="center">
        <cfselect name="Pool_Type" size="3" multiple tabindex="41" required="yes" message="Please select type of pool or N/A">
	      <option value="N/A">N/A</option>
	      <option value="Above ground">Above ground</option>
	      <option value="In ground">In ground</option>
	      <option value="Heated pool">Heated pool</option>
	      <option value="Heated spa">Heated spa</option>
	      </cfselect>
        <br>
        <font size="-1">hold down ctrl to select more than 1 </font>      </div></td>
	  <td valign="top"><div align="center">
	    <cfselect name="home_owners" required="yes" message="Please specify if there is a home owners fee"tabindex="42">
	      <option value="">Select One</option>
	      <option value="Yes">Yes</option>
	      <option value="No">No</option>
	      </cfselect>
	    </div></td>
	  <td valign="top"><div align="center">
	    <cfinput type="text" name="Homeowners_Fee" tabindex="43" required="yes" message="Please specify the home owners fee, 0 for none">
	    </div></td>
	</tr>
	<tr bgcolor="##CCCCCC">
      <th scope="col"><div align="center">Elementary School</div></th>
	  <th scope="col"><div align="center">Middle or Junior High school</div></th>
	  <th scope="col"><div align="center">High School</div></th>
	  <th scope="col"><div align="center"></div></th>
    </tr>
	<tr bgcolor="##CCCCCC">
	<td><div align="center">
	  <input type="text" name="Elementary_School" tabindex="44">
	  </div></td>
	  <td><div align="center">
	    <input type="text" name="Middle_JR_School" tabindex="45">
	    </div></td>
	  <td><div align="center">
	    <input type="text" name="High_School" tabindex="46">
	    </div></td>
	  <td><div align="center"></div></td>
	</tr>
	<tr>
      <th scope="col" colspan="4">Marketing remarks</th>
    </tr>
	<tr bgcolor="##CCCCCC">
	<td colspan="4" align="center">
	  <textarea name="comment" cols="80" rows="3" tabindex="47"></textarea></td>
	</tr>
</table>
<table width="100%"  border="0">
    <tr>
      <th colspan="4" scope="col">Realtor Information</th>
    </tr>
    <tr bgcolor="##CCCCCC">
      <th scope="col"><font color="##FF0000">*</font>Listing Agent Name</th>
	  <th scope="col"><font color="##FF0000">*</font>Agent Email</th>
	  <th scope="col"><font color="##FF0000">*</font>Agent Direct Phone</th>
	  <th scope="col"><font color="##FF0000">*</font>Agent Office Phone</th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td><cfinput type="text" name="Agent_Name" required="yes" message="Please enter the Agent's name" tabindex="48" value="#fname# #lname#"></td>
      <td><cfinput type="text" name="Agent_Email" required="yes" message="Please enter the agent's email address" tabindex="49" value="#email#"></td>
      <td><cfinput type="text" name="Agent_Direct_Phone" required="yes" message="Please enter the agent's direct phone number" tabindex="50" value="#cellph#"></td>
      <td><cfinput type="text" name="Agent_Office_Phone" required="yes" message="Please enter the agent's office phone number" tabindex="50" value="#businessph# x #ext#"></td>
    </tr>
	<tr bgcolor="##CCCCCC">
      <th colspan="2" scope="col">Office Address</th>
	  <th colspan="2" scope="col">Agent/Office website</th>
    </tr>
	<tr bgcolor="##CCCCCC">
      <td colspan="2" align="center"><textarea name="Office_Name" cols="50" rows="3" >
#company#
#company_address#
#city#,#state# #zip#
	  </textarea>	  </td>
	  <td colspan="2" align="center"><input name="website" type="text" size="50" value="#website#"></td>
    </tr>
	</table>
<table width="100%"  border="0">
    <tr>
      <th colspan="4" scope="col"><input type="submit" name="submit" value="Save Listing"></th>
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