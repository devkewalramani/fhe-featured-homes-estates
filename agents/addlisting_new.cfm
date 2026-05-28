<HEAD>
<TITLE>FHE - Add a Listing</TITLE>
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" cellpadding="0" cellspacing="0" bordercolor="#FFFFFF" bgcolor="#FFFFFF">
  <tr> 
    <td width="811" bgcolor="#FFFFFF"> <img src="images/BANNER-ADD-A-LISTING.jpg" width="810" height="100"></td>
  </tr>
  <tr> 
    <td width="811" height="100%" bgcolor="#FFFFFF">
	<cfquery name="lookupagent" datasource="custom">
      select * from dbo."agent" 
	  where agentid='#URL.agentid#'
	  </cfquery> 
      <hr width="100%"> 
	  <cfoutput query="lookupagent"> 
        <cfform method="post" action="addscript.cfm">
          <table width="100%"  border="0" cellpadding="0" cellspacing="0">
            <tr bgcolor="##FFFFFF"> 
              <th colspan="5" scope="col"><div align="left"><img src="images/Title-General-Information.jpg" width="700" height="25"></div></th>
            </tr>
            <tr bgcolor="##CCCCCC">
              <th colspan="3" align="left" bgcolor="##FFFFFF" scope="col">&nbsp;</th>
              <th width="2%" colspan="2" rowspan="25" bgcolor="##FFFFFF" scope="col">&nbsp; 
              </th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="3" align="left" bgcolor="##FFFFFF" scope="col"> 
			  <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGENT ID</font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <td colspan="3" align="left" bgcolor="##FFFFFF"> <div align="left"> 
                  <font size="1"> 
                  <input type="text" readonly="yes" name="agentid" value="#URL.agentid#">
                  </font></div></td>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" valign="top" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1" face="Eurostile"> 
                  <font color="##993300" face="Verdana, Arial, Helvetica, sans-serif">LIST 
                  PRICE</font></font><font color="##FF0000" size="1" face="Verdana, Arial, Helvetica, sans-serif">*</font><font size="1" face="Eurostile"><br>
                  <em><font face="Verdana, Arial, Helvetica, sans-serif">Do not 
                  use commas or a $</font></em> </font></div></th>
              <th align="left" valign="top" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">LIST 
                  TYPE</font><font color="##FF0000" size="1" face="Verdana, Arial, Helvetica, sans-serif">*</font></div></th>
              <th width="49%" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <td align="left" bgcolor="##FFFFFF"> <font size="1"> 
                <cfinput type="text" name="List_Price" required="yes" message="Please enter a list price" tabindex="2" validate="integer">
                </font> <div align="left"></div></td>
              <td align="left" bgcolor="##FFFFFF"> <font size="1"> 
                <cfselect name="List_Type" required="yes" message="Please select a Listing Type" tabindex="1">
                  <option value="">Select One</option>
                  <option value="Real estate agent">Real estate agent</option>
                  <option value="For sale by owner">For sale by owner</option>
                  <option value="Builder">Builder</option>
                </cfselect>
                </font></td>
              <td align="left" bgcolor="##FFFFFF"><font size="1">&nbsp;</font> 
              </td>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">HOUSE 
                  NUMBER</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <cfinput type="text" name="House_Number" tabindex="3">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">STREET 
                  NAME</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"><font color="##FF0000">*</font></font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">STREET 
                TYPE</font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"></div>
                <font size="1"> 
                <cfinput type="text" name="Street_Name" required="yes" message="Please enter a street name" tabindex="4">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"> 
                <cfinput type="text" name="Street_Type" tabindex="5">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font> 
              </th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th height="20" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CITY</font><font color="##FF0000" size="1" face="Verdana, Arial, Helvetica, sans-serif">*</font></div></th>
              <th height="20" align="left" bgcolor="##FFFFFF" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">COUNTY</font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <td align="left" bgcolor="##FFFFFF"> <font size="1"> 
                <cfinput type="text" name="City" required="yes" message="Please enter a city" tabindex="6">
                </font></td>
              <td align="left" bgcolor="##FFFFFF"><font size="1"> 
                <cfinput type="text" name="County">
                </font></td>
              <td align="left" bgcolor="##FFFFFF"><font size="1">&nbsp;</font> 
              </td>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">STATE</font><font size="1" face="Verdana, Arial, Helvetica, sans-serif"><font color="##FF0000">*</font></font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">ZIP 
                  CODE<font color="##FF0000">*</font></font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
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
                </cfselect>
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"> 
                <cfinput type="text" name="Zip_Code" required="yes" message="Please enter a zip code" tabindex="8">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"><hr></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">BUILDING 
                  NAME/NUMBER</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <input type="text" name="Building_Name_Number" tabindex="13">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">UNIT 
                  NUMBER</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CONDO 
                  BUILDING</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <td align="left" bgcolor="##FFFFFF"> <font size="1"> 
                <input type="text" name="Unit" tabindex="9">
                </font></td>
              <td align="left" bgcolor="##FFFFFF"> <font size="1"> 
                <input type="text" name="Condo_BLDG" tabindex="10">
                </font></td>
              <td align="left" bgcolor="##FFFFFF"><font size="1">&nbsp;</font> 
              </td>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">CONDO 
                  FLOOR</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">TOTAL 
                  FLOORS</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <input type="text" name="Condo_Floor" tabindex="11">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <input type="text" name="Building_Floors" tabindex="12">
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">PETS 
                  Y/N</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MAX 
                  PET WEIGHT</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <select name="Pets" tabindex="14">
                  <option value="">Select One</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </select>
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <font size="1"> 
                <select name="max_pet_weight" tabindex="15">
                  <option value="">Select One</option>
                  <option value="0-10">0-10</option>
                  <option value="20-30">20-30</option>
                  <option value="40-50">40-50</option>
                  <option value="50-100">50-100</option>
                  <option value="No Max">No Max</option>
                </select>
                </font></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"><font size="1"></font></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th colspan="2" align="left" bgcolor="##FFFFFF" scope="col"><hr></th>
              <th align="left" bgcolor="##FFFFFF" scope="col">&nbsp;</th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <th width="30%" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">GARAGE</font><font color="##FF0000" size="1">*</font></div></th>
              <th width="19%" align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">TYPE</font></div></th>
              <th align="left" bgcolor="##FFFFFF" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr bgcolor="##CCCCCC"> 
              <td align="left" bgcolor="##FFFFFF"> <cfselect name="garage" required="yes" message="Please specify if the property has a garage">
                  <option value="">Select One</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </cfselect></td>
              <td align="left" bgcolor="##FFFFFF"> <select name="garage_type">
                  <option value="">Select One</option>
                  <option value="Attached">Attached</option>
                  <option value="Dettached">Dettached</option>
                </select></td>
              <td align="left" bgcolor="##FFFFFF">&nbsp; </td>
            </tr>
          </table>
          <table width="100%"  border="0" cellpadding="0" cellspacing="0">
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="3" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="3" scope="col"><img src="images/Title-Interior-Information.jpg" width="700" height="25"></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF">
              <th colspan="3" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="3" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">PROPERTY 
                  STYLE<font color="##FF0000">*</font></font></div></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="3" scope="col"> <font size="1"> 
                <cfselect name="Property_Style" required="yes" message="Please select a property style" tabindex="16">
                  <option value="">Select One</option>
                  <option value="Single family home">Single family home</option>
                  <option value="Townhouse">Townhouse</option>
                  <option value="Condo">Condo</option>
                  <option value="Duplex">Duplex</option>
                  <option value="Co-op">Co-op</option>
                  <option value="Manufactured home w/ land">Manufactured home 
                  w/ land</option>
                  <option value="Mobile home">Mobile home</option>
                  <option value="Vacant Lot">Vacant Lot</option>
                  <option value="Planned Unit Development">Planned Unit Development</option>
                  <option value="Pre-construction Home">Pre-construction Home</option>
                  <option value="Pre-construction condo/town home">Pre-construction 
                  condo/town home</option>
                  <option value="SFR Rental">Single Family Rental Rental</option>
                  <option value="Condo/Rental Home Rental">Condo/Rental Home Rental</option>
                </cfselect>
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">NUMBER 
                OF BEDROOMS</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">NUMBER 
                OF BATHS</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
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
                </font></th>
              <th width="70%" scope="col"> <font size="1"> 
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
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">SQUARE 
                FOOT LIVING</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">LIVING 
                ROOM SIZE</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <cfinput type="text" name="Sq_Feet_heated" required="yes" message="Please enter total square feet" tabindex="19">
                </font></th>
              <th scope="col"> <font size="1"> 
                <input type="text" name="Living_Room" tabindex="20">
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MASTER 
                BEDROOM SIZE</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">2ND 
                BEDROOM SIZE</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <input type="text" name="Master_Bedroom" tabindex="22">
                </font></th>
              <th scope="col"> <font size="1"> 
                <input type="text" name="bed_two" tabindex="23">
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">3RD 
                BEDROOM SIZE</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">4TH 
                BEDROOM SIZE</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <input type="text" name="bed_three" tabindex="24">
                </font></th>
              <th scope="col"> <font size="1"> 
                <input type="text" name="bed_four" tabindex="25">
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">5TH 
                BEDROOM SIZE</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">BONUS 
                ROOM SIZE</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <input type="text" name="bed_five" tabindex="26">
                </font></th>
              <th scope="col"> <font size="1"> 
                <input type="text" name="Bonus_Room" tabindex="27">
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">KITCHEN 
                SIZE</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <input type="text" name="Kitchen" tabindex="21">
                </font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">SQUARE 
                FT SOURCE</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">FURNISHED</font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
                <select name="sq_ft_source" tabindex="28">
                  <option value="">Select One</option>
                  <option value="Owner">Owner</option>
                  <option value="Appraisal">Appraisal</option>
                  <option value="Builder">Builder</option>
                  <option value="Public Records">Public Records</option>
                </select>
                </font></th>
              <th scope="col"> <font size="1"> 
                <select name="furnished" tabindex="31">
                  <option value="">Select One</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </select>
                </font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">APPLIANCES 
                INCLUDED<font color="##FF0000">*</font></font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">INTERIOR 
                AMENITIES<font color="##FF0000">*</font></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"> <font size="1"> 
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
                <font color="##993300">hold down ctrl to select more than 1</font> 
                </font> </th>
              <th scope="col"> <font size="1"> 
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
                <font color="##993300">hold down ctrl to select more than 1 </font></font></th>
            </tr>
          </table>
          <table width="100%"  border="0" cellpadding="0" cellspacing="0">
            <tr bgcolor="##FFFFFF"> 
              <th colspan="4" align="left" scope="col">&nbsp;</th>
            </tr>
            <tr bgcolor="##FFFFFF"> 
              <th colspan="4" align="left" scope="col"><img src="images/Title-Exterior-Information.jpg" width="700" height="25"></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="4" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="4" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MLS 
                  ##</font></div></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td colspan="4"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <input name="mls" type="text">
                  </font></div></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th width="30%" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">SUBDIVISION 
                  NAME </font></div></th>
              <th width="29%" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">COMMUNITY 
                  NAME </font></div></th>
              <th width="19%" scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">DEVELOPMENT 
                  NAME </font></div></th>
              <th width="22%" scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <input type="text" name="Subdivision_name" tabindex="32">
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <input type="text" name="Community_name" tabindex="33">
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <input type="text" name="Development_name" tabindex="34">
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC" size="1"> <br>
                  </font> </div></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">COMMUNITY 
                FEATURES<font color="##FF0000">*</font></font></th>
              <th scope="col"> <div align="left"><font color="##993300" size="2" face="Verdana, Arial, Helvetica, sans-serif"><font size="1"></font></font></div></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##CCCCCC" size="1"> 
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
                <font color="##993300"><br>
                hold down ctrl to select more than 1 </font></font></th>
              <th scope="col"><font color="##CCCCCC" size="1"> </font></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">YEAR 
                  BUILT<font color="##FF0000">*</font></font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">ARCHITECTURAL 
                  TYPE<font color="##FF0000"> *</font></font></div></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <cfinput name="yr_built" required="yes" message="Please enter the year it was built">
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <cfselect name="architectural_type" required="yes" message="Please select the architectural type">
                    <option value="">Select One</option>
                    <option value="Traditional">Traditional</option>
                    <option value="Contemporary">Contemporary</option>
                    <option value="Colonial">Colonial</option>
                    <option value="Ranch">Ranch</option>
                    <option value="Other">Other</option>
                  </cfselect>
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC"><font size="1"></font> 
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC" size="1"> <br>
                  </font></div></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">TYPE 
                  OF RENTAL</font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">RENTAL 
                  INFO</font></div></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th valign="top" scope="col"><font color="##CCCCCC" size="1"> 
                <select name="rental_type" >
                  <option value="">Select One</option>
                  <option value="Vacation">Vacation</option>
                  <option value="Seasonal">Seasonal</option>
                  <option value="Annual">Annual</option>
                  <option value="Seasonal/Annual">Seasonal/Annual</option>
                </select>
                </font></th>
              <th scope="col"><font color="##CCCCCC" size="1"> <strong> 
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
                  <option value="Short term/corporate lease available">Short term/corporate 
                  lease available</option>
                </select>
                <font color="##993300">hold down ctrl to select</font></strong><font color="##993300"> 
                more than 1 </font></font> </th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">HOMEOWNERS 
                FEE?*</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">HOMEOWNERS 
                FEE AMOUNT*</font></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##CCCCCC" size="1"> 
                <cfselect name="home_owners" required="yes" message="Please specify if there is a home owners fee"tabindex="42">
                  <option value="">Select One</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </cfselect>
                </font></th>
              <th scope="col"><font color="##CCCCCC" size="1"> 
                <cfinput type="text" name="Homeowners_Fee" tabindex="43" required="yes" message="Please specify the home owners fee, 0 for none">
                </font></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">TOTAL 
                  ACREAGE</font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">LOCATION</font></div></th>
              <th scope="col"> <div align="left"><font size="1"></font></div></th>
              <th scope="col"> <div align="left"><font size="1"></font></div></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td> <div align="left"><font color="##CCCCCC" size="1"> 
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
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC" size="1"> 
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
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC"><font size="1"></font> 
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC"><font size="1"></font> 
                  </font></div></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">POOL*</font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">POOL 
                  TYPE* </font></div></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <cfselect name="Pool" tabindex="40" required="yes" message="Please select whether it has a pool or not">
                    <option value="">Select One</option>
                    <option value="Yes">Yes</option>
                    <option value="No">No</option>
                  </cfselect>
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC" size="1"> 
                  <cfselect name="Pool_Type" size="3" multiple tabindex="41" required="yes" message="Please select type of pool or N/A">
                    <option value="N/A">N/A</option>
                    <option value="Above ground">Above ground</option>
                    <option value="In ground">In ground</option>
                    <option value="Heated pool">Heated pool</option>
                    <option value="Heated spa">Heated spa</option>
                  </cfselect>
                  <br>
                  </font> </div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC"><font size="1"></font> 
                  </font></div></td>
              <td valign="top"> <div align="left"><font color="##CCCCCC"><font size="1"></font> 
                  </font></div></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">WATER</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">WATER 
                FRONT TYPE</font></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##CCCCCC" size="1"> 
                <select name="Water" tabindex="38">
                  <option value="">Select One</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </select>
                </font></th>
              <th scope="col"><font color="##CCCCCC" size="1"> 
                <select name="Water_Type" tabindex="39">
                  <option value="">Select One</option>
                  <option value="Lake Frontage">Lake Frontage</option>
                  <option value="Water view">Water view</option>
                  <option value="Water access">Boat Ramp</option>
                  <option value="Beach front">Beach front</option>
                  <option value="Beach access">Beach access</option>
                </select>
                </font></th>
              <th scope="col"><font size="1"></font></th>
              <th scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">ELEMENTARY 
                  SCHOOL </font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">MIDDLE/JR 
                  HIGH SCHOOL</font></div></th>
              <th scope="col"> <div align="left"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">HIGH 
                  SCHOOL </font></div></th>
              <th scope="col"> <div align="left"><font color="##CCCCCC"><font color="##993300"><font size="1"></font></font></font></div></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td> <div align="left"><font color="##CCCCCC"> 
                  <input type="text" name="Elementary_School" tabindex="44">
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC"> 
                  <input type="text" name="Middle_JR_School" tabindex="45">
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC"> 
                  <input type="text" name="High_School" tabindex="46">
                  </font></div></td>
              <td> <div align="left"><font color="##CCCCCC"></font></div></td>
            </tr>
            <tr bgcolor="##FFFFFF"> 
              <th colspan="4" align="left" scope="col">&nbsp;</th>
            </tr>
            <tr bgcolor="##FFFFFF"> 
              <th colspan="4" align="left" scope="col"><img src="images/Title-Marketing-Remarks.jpg" width="700" height="25"></th>
            </tr>
            <tr bgcolor="##FFFFFF"> 
              <td colspan="4" align="left">&nbsp;</td>
            </tr>
            <tr bgcolor="##FFFFFF"> 
              <td colspan="4" align="left"> <textarea name="comment" cols="80" rows="3" tabindex="47"></textarea> 
              </td>
            </tr>
          </table>
          <table width="100%"  border="0" cellpadding="0" cellspacing="0">
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="4" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="4" scope="col"><img src="images/Title-Realtor-Information.jpg" width="700" height="25"></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col">&nbsp;</th>
              <th scope="col">&nbsp;</th>
              <th scope="col">&nbsp;</th>
              <th scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">LISTING 
                AGENT NAME<font color="##FF0000">*</font></font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGENT 
                E-MAIL</font><font color="##FF0000" size="1" face="Verdana, Arial, Helvetica, sans-serif">* 
                </font></th>
              <th scope="col">&nbsp;</th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td> <font size="1"> 
                <cfinput type="text" name="Agent_Name" required="yes" message="Please enter the Agent's name" tabindex="48" value="#fname# #lname#">
                </font></td>
              <td> <font size="1"> 
                <cfinput type="text" name="Agent_Email" required="yes" message="Please enter the agent's email address" tabindex="49" value="#email#">
                </font></td>
              <td> <font size="1">&nbsp; </font></td>
              <td> <font size="1">&nbsp; </font></td>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGENT 
                DIRECT PHONE</font><font color="##FF0000" size="1" face="Verdana, Arial, Helvetica, sans-serif">*</font></th>
              <th scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGENT 
                OFFICE PHONE<font color="##FF0000">*</font></font></th>
              <th colspan="2" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th scope="col"><font size="1"> 
                <cfinput type="text" name="Agent_Direct_Phone" required="yes" message="Please enter the agent's direct phone number" tabindex="50" value="#cellph#">
                </font></th>
              <th scope="col"><font size="1"> 
                <cfinput type="text" name="Agent_Office_Phone" required="yes" message="Please enter the agent's office phone number" tabindex="50" value="#businessph# x #ext#">
                </font></th>
              <th colspan="2" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF">
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">AGENT/OFFICE 
                OFFICIAL WEBSITE</font></th>
              <th colspan="2" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font size="1">
                <input name="website" type="text" size="50" value="#website#">
                </font></th>
              <th colspan="2" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font size="1"></font></th>
              <th colspan="2" scope="col"><font size="1"></font></th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <th colspan="2" scope="col"><font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">OFFICE 
                ADDRESS</font></th>
              <th colspan="2" scope="col">&nbsp;</th>
            </tr>
            <tr align="left" bgcolor="##FFFFFF"> 
              <td colspan="2"> <font size="1"> 
                <textarea name="Office_Name" cols="50" rows="3" >
#company#
#company_address#
#city#,#state# #zip#
	  </textarea>
                </font></td>
              <td colspan="2" valign="top"> <font size="1">&nbsp; </font></td>
            </tr>
          </table>
          <table width="100%"  border="0">
            <tr> 
              <th colspan="4" bgcolor="##FFFFFF" scope="col">&nbsp;</th>
            </tr>
            <tr align="center"> 
              <th colspan="3" bgcolor="##FFFFFF" scope="col"> 
                <input type="submit" name="submit" value="Save Listing">
              </th>
              <th width="21%" bgcolor="##FFFFFF" scope="col">&nbsp;</th>
            </tr>
          </table>
        </cfform>
      </cfoutput> </td>
  </tr>
  <tr> 
    <td bgcolor="#FFFFFF"> <div align="left"><font color="#FFFFFF" size="1" face="Arial, Helvetica, sans-serif"><img src="images/copyright.jpg" width="700" height="15">.</font></div></td>
  </tr>
</table>
</BODY>
