
<!-- TWO STEPS TO INSTALL CLICK-TO-EXPAND MENU:

  1.  Copy the coding into the HEAD of your HTML document
  2.  Add the last code into the BODY of your HTML document  -->

<!-- STEP ONE: Paste this code into the HEAD of your HTML document  -->

<HEAD>

<script type="text/javascript" src="scripts.js">

<!-- This script and many more are available free online at -->
<!-- The JavaScript Source!! http://javascript.internet.com -->

</script>

<style type="text/css"><!--

#containerul, #containerul ul{
  text-align:left;
  margin:0;				/* Removes browser default margins applied to the lists. */
  padding:0;				/* Removes browser default padding applied to the lists. */
}

#containerul li{
  margin:0 0 0 30px;			/* A left margin to indent the list items and give the menu a sense of structure. */
  padding:0;				/* Removes browser default padding applied to the list items. */
  list-style-type:none;			/* Removes the bullet point that usually goes next to each item in a list. */
}

#containerul .symbols{			/* Various styles to position the symbols next to the items in the menu. */
  float:left;
  width:12px;
  height:1em;
  background-position:0 50%;
  background-repeat:no-repeat;
}

--></style>
</HEAD>

<!-- STEP TWO: Copy this code into the BODY of your HTML document  -->

<BODY>
<cfset test=1234>
<ul id="containerul">
  <li>
    Blog Sites
    <ul>
      <li>
        <a href="http://www.autisticcuckoo.net?id=#test#">Tommy Olsen</a>
      </li>
      <li>
        <a href="http://www.zeldman.com">Jeffrey Zeldman</a>
      </li>
      <li>
        <a href="http://www.meyerweb.com">Eric Meyer</a>
      </li>
    </ul>
  </li>
  <li>
    Other Sites
    <ul>
      <li>
        <a href="http://www.accessify.com/">Accessify</a>
      </li>
      <li>
        <a href="http://www.w3.org/">World Wide Web Consortium</a>
        <ul>
          <li>
            <a href="http://validator.w3.org/">The W3C Markup Validator</a>
          </li>
          <li>
            <a href="http://jigsaw.w3.org/css-validator/">The W3C CSS Validator</a>
          </li>
          <li>
            <a href="http://www.w3.org/TR/WAI-WEBCONTENT/">The Web Content Accessibility Guidelines</a>
          </li>
        </ul>
      </li>
    </ul>
  </li>
</ul>

<script type="text/javascript">
initiate();		// This must be placed immediately after the menu in order to format it properly.
</script>

<p><center>
<font face="arial, helvetica" size"-2">Free JavaScripts provided<br>
by <a href="http://javascriptsource.com">The JavaScript Source</a></font>
</center><p>

<!-- Script Size:  2.75 KB -->