<cfsilent>
<cfapplication name="fhe" clientmanagement="yes" sessionmanagement="yes" setclientcookies="yes" sessiontimeout="#CreateTimeSpan(0,0,30,0)#" applicationtimeout="#CreateTimeSpan(0,0,30,0)#" clientstorage="Registry">

<!--Set the default session state to false-->
<cflock name="sLogin_Lock" type="exclusive" timeout="10">
<cfparam name="session.LoggedIn" default="false">
</cflock>  

<!--If the user isn't logged in or they aren't on the login page or registration page, send them to the login page -->
<cflock name="sLogin_Lock" type="readonly" timeout="10">
<cfif (not session.LoggedIn) and (CGI.SCRIPT_NAME is not "/auth1/login.cfm") and (CGI.SCRIPT_NAME is not "/auth1/registration.cfm")>
<cfoutput>
<cfif IsDefined('URL.fhe_id')>
<cflocation url="login.cfm?fhe_id=#url.fhe_id#" addtoken="no">
<cfelse>
<cflocation url="login.cfm" addtoken="no">
</cfif>
</cfoutput>
</cfif>
</cflock>

<cfif IsDefined('URL.Logout') and URL.Logout>
<!--Terminate the user's session deleting all session variables-->
<cflock scope="session" type="exclusive" timeout="10">
<cfset StructClear(session)>
</cflock>
<cflocation url="login.cfm?Message=#URLEncodedFormat("Thank you for logging out.")#" addtoken="no">
</cfif>

<!-- Reset the CFID and CFToken cookies to expire session and client variables ater the user's browser closes-->
<cfif IsDefined("cookie.CFID") and IsDefined("cookie.CFToken")>
<cfcookie name="CFID" value="#cookie.CFID#">
<cfcookie name="CFToken" value="#cookie.CFToken#">
</cfif>

<!-- check to see if the application has been initialized. If not, set the necessary application variables and initialize the app-->
<cflock timeout="30" throwontimeout="no" type="readonly" scope="application">
<cfset IsInitialized = IsDefined('application.Initialized')>
</cflock>

<cfif not IsInitialized>
<cflock type="Exclusive" scope="Application" timeout="10">
<cfif not IsDefined('application.Initialized')>
<cfset application.DSN = "custom">
<cfset application.AdminEmail = "webmaster@4featuredhomes.com">
<cfset application.Initialized = true>
</cfif>
</cflock>
</cfif>

</cfsilent>