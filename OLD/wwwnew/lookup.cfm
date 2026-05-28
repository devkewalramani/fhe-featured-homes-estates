<HEAD>
<TITLE>FHE-Search Featured Homes and Estates Listings</TITLE>

</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center">
  <tr>
    <td width="774" height="100%">
<cfquery name="state" datasource="custom">
select *
from dbo."state"
where state='#form.state#'
</cfquery>
<cfquery name="citylookup" datasource="custom">
select distinct city
from dbo."zipcode"
where state='#form.state#'
</cfquery>
<cfquery name="mlslookup" datasource="custom">
Select *
from dbo."mls"
where state='#form.state#'
</cfquery>

<cfif #state.approved# eq 'y'>
  <br>
  <table width="100%"  border="0">
    <tr>
      <td colspan="4"><img src="images/BANNER-SEARCH-FHE-LISTINGS.jpg" width="810" height="100"></td>
    </tr>
    <tr>
      <td colspan="4">&nbsp;</td>
    </tr>
    <tr>
      <td width="33%"  bgcolor="#990033"><img src="images/Title-FHE-Id.jpg">
          <div align="left"></div></td>
    <td width="33%">&nbsp;</td>
	  <td colspan="2">&nbsp;</td>
    </tr>
    <tr>
      <td ><div align="left"><font color="#993300" size="1" face="Verdana">Quick Search by FHE id </font></div></td>
    <td >&nbsp;</td>
      <td colspan="2">&nbsp;</td>
    </tr>
    <tr bgcolor="#CCCCCC">
    <form name="form" action="results.cfm?search=1" method="post">
      <td bgcolor="#ffffcc" >
          <div align="left">
            <input type="text" name="fhe_id">
            <input type="submit" name="Submit" value="GO">
          </div></td></form>
    
	  <td bgcolor="#FFFFFF">&nbsp;</td>
      </tr>
    <tr bgcolor="#CCCCCC">
      <td bgcolor="#FFFFFF"><font color="#993300" size="1" face="Verdana">OR</font></td>
      <td bgcolor="#FFFFFF" ><div align="center"></div></td>
      <td colspan="2" bgcolor="#FFFFFF">&nbsp;</td>
    </tr>
    <tr>
      <td colspan="4"><hr align="center" width="100%" noshade color="#666666"></td>
      </tr>
	  </table>
	  
	<cfoutput><form name="form" action="results.cfm?search=2&state=#form.state#" method="post"></cfoutput>
	  <table width="100%"  border="0" bgcolor="#FFFFFF">
    <tr bgcolor="#990033">
      <td width="35%"><div align="left"><strong><font color="#FFFFFF"><img src="images/Title-Property-Type.jpg"></font></strong></div></td>
      <td width="31%"><div align="left"><font color="#FFFFFF"><img src="images/Title-Price-Range.jpg"></font></div></td>
      <td colspan="2"><font color="#FFFFFF"><img src="images/Title-Property-Features.jpg"></font></td>
    </tr>
    <tr>
      <td><div align="left"><font color="#993300" size="1" face="Verdana">Select the type of property</font></div></td>
      <td><div align="left"><font color="#993300" size="1" face="Verdana">Select the price of the property</font></div></td>
      <td width="17%"><font color="#993300" size="1" face="Verdana">Min Bedrooms</font></td>
      <td width="17%"><font color="#993300" size="1" face="Verdana">Min Bathrooms</font></td>
    </tr>
    <tr>
      <td bgcolor="#ffffcc">
	  <select name="type" >
	  <option value="" selected>No Preference</option>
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
      </select></td>
      <td><div align="left"><font color="#993300" size="1" face="Verdana">from</font>              
                <select name="price1">
	              <option value="" selected>No Preference</option>
                  <option value="150000">$150,000</option>
                  <option value="200000">$200,000</option>
                  <option value="250000">$250,000</option>
                  <option value="300000">$300,000</option>
                  <option value="350000">$350,000</option>
                  <option value="400000">$400,000</option>
                  <option value="500000">$500,000</option>
                  <option value="600000">$600,000</option>
                  <option value="700000">$700,000</option>
                  <option value="800000">$800,000</option>
                  <option value="900000">$900,000</option>
                  <option value="1000000">$1,000,000</option>
                  <option value="5000000">$5,000,000</option>
                  <option value="10000000">$10,000,000</option>
                  <option value="20000000">$20,000,000</option>
                  <option value="40000000">$40,000,000</option>
                </select>
      </div></td>
      <td bgcolor="#ffffcc"><select name="bedrooms">
	        <option value="" selected>No Preference</option>
	        <option value="1">1</option>
	        <option value="2">2</option>
	        <option value="3">3</option>
	        <option value="4">4</option>
		    <option value="5">5</option>
		    <option value="6">6 or more</option>
	        </select></td>
      <td bgcolor="#ffffcc"><select name="bathrooms">
	        <option value="" selected>No Preference</option>
	        <option value="1">1</option>
		    <option value="1.5">1.5</option>
	        <option value="2">2</option>
		    <option value="2.5">2.5</option>
	        <option value="3">3</option>
		    <option value="3">3.5</option>
	        <option value="4">4</option>
		    <option value="4">4.5</option>
		    <option value="5">5</option>
		    <option value="5">5 or more</option>
	        </select></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><div align="left"><font color="#993300" size="1" face="Verdana">to</font>              
                <select name="price2">
	              <option value="" selected>No Preference</option>
                  <option value="150000">$150,000</option>
                  <option value="200000">$200,000</option>
                  <option value="250000">$250,000</option>
                  <option value="300000">$300,000</option>
                  <option value="350000">$350,000</option>
                  <option value="400000">$400,000</option>
                  <option value="500000">$500,000</option>
                  <option value="600000">$600,000</option>
                  <option value="700000">$700,000</option>
                  <option value="800000">$800,000</option>
                  <option value="900000">$900,000</option>
                  <option value="1000000">$1,000,000</option>
                  <option value="5000000">$5,000,000</option>
                  <option value="10000000">$10,000,000</option>
                  <option value="20000000">$20,000,000</option>
                  <option value="40000000">$40,000,000</option>
                </select>
      </div></td>
      <td colspan="2"><font color="#993300" size="1">Garage</font></td>
    </tr>
    <tr>
      <td bgcolor="#990033"><font color="#FFFFFF"><img src="images/Title-City.jpg"></font></td>
      <td>&nbsp;</td>
      <td colspan="2" bgcolor="#ffffcc"><select name="garage">
			  <option value="" selected>No Preference</option>
                <option value="No">No</option>
                <option value="Yes">Yes</option>
            </select></td>
    </tr>
    <tr>
      <td><font color="#993300" size="1" face="Verdana">Select the cities where you want to search</font></td>
      <td>&nbsp;</td>
      <td><font color="#993300" size="1" face="Verdana">Pool</font></td>
      <td><font color="#993300" size="1" face="Verdana">Water front</font></td>
    </tr>
    <tr>
      <td bgcolor="#ffffcc"><select name="city" >
	  <option value="" selected>ALL</option>
	  <cfoutput query="citylookup">
	  <option value="#city#">#city#</option>
	  </cfoutput>
	  </select></td>
      <td><div align="center">
        <input type="submit" name="submit" value="SEARCH">
      </div></td>
      <td bgcolor="#ffffcc"><select name="pool">
			  <option value="" selected>No Preference</option>
                <option value="No">No</option>
                <option value="Yes">Yes</option>
            </select></td>
      <td bgcolor="#ffffcc"><select name="waterfront">
			  <option value="" selected>No Preference</option>
                <option value="No">No</option>
                <option value="Yes">Yes</option>
            </select></td>
    </tr>
    <tr>
      <td colspan="4"><div align="center"><font face="Verdana"><strong><font color="#993300" size="1">OR</font></strong></font></div></td>
      </tr>
    <tr>
      <td colspan="4"><hr align="center" width="100%" noshade color="#666666"></td>
    </tr>
    <cfoutput query="mlslookup">
    <tr>
      <td colspan="4">
	  <a href="#mlsurl#"><font color="##993300" size="2" face="Verdana">Click here to search #mlsname# MLS</font></a><br>
        </td>
    </tr>
  </cfoutput>
  </table>
  </form>
  

  <cfelseif #state.approved# eq 'n'>
  <br><br><br>
  <center>
    <font color="#993300" size="2" face="Verdana">We are sorry but Featured Homes and Estates currently has no listings in <cfoutput>#form.state#</cfoutput>
    <br>
    <cfoutput><a href="http://idx.4featuredhomes.com/dir/index.php?state=#form.state#">Please click here to search the #form.state#'s MLS
    </a></cfoutput>
    </font>
  </center>
  
<br><br><br>
  
</cfif>
    </td>
  </tr>
	<tr>
	<td><div align="right"><img src="images/copyright.jpg" width="810" height="15" align="left"></div></td>
  </tr>
</table>
</BODY>

