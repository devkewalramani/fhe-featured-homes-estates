<!--- Get user's details from the database --->
<cfquery name="GetUser" datasource="custom">
    Select name,salt,password
    from dbo."user"
    where email= <cfqueryparam value="#form.UserName#" cfsqltype="cf_sql_varchar" maxlength="255">
    </cfquery>

<!--- Check if we have a winner! --->
<cfif (GetUser.RecordCount eq 1) and (GetUser.password is Hash(GetUser.salt & form.password))>
	
	<!--- Store the user id in session variables and cookies. --->
	<cfset session.name=GetUser.name>
	<cfcookie name="UserID" value="#GetUser.name#" expires="NEVER">
	
	
<!--- If user exists--->
<cfif IsDefined("URL.ref")>
<cflocation url="http://idx.4featuredhomes.com/setLogin.php?ref=#URL.ref#">
</cfif>


<cfelse>
<!--- User does not exist --->
<!--- Pass the variables back in the URL - message and UserName --->
<cfset loginpage = "login.cfm?Message=" & URLEncodedFormat("Invalid User Name/Password Combination")>
<cfset loginpage = loginpage & "&UserName=" & URLEncodedFormat(#Form.UserName#) & "&ref=" & #URL.ref#>
<cflocation url="#loginpage#">
</cfif>
