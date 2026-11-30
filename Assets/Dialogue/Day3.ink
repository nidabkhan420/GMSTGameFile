INCLUDE globals.ink
->Begin
===Begin===
# speaker:Narrator # portrait:portrait0 # layout:left
The following day, Anna paces to the garden, she knows if she is even one minute late,{flirt_yuri >= 30: Gertrude will have her head.}{flirt_yuri < 30: Gertrude will be disappointed.} She strides over to the table, where she sees Gertrude already sitting table.
#speaker:Gertrude # portrait:portrait2 # layout:Right
"At last, my{flirt_yuri >= 30: sweet darling.}{flirt_yuri < 30: my dear friend.} I was beginning to worry that you were going to abandon me today."
# speaker:Narrator # portrait:portrait0 # layout:left
~tea_sip = 1
Gertrude took a sip of her Jersey tea as she spoke calmly
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
"Now that the matter has been settled, let us continue the trial. Mr. Thurlow, you may proceed."
#speaker:Anna # portrait:portrait1 # layout:Left
“I had watched as Mr. Thurlow stood again..."
+[Waste of Time]
~flirt_yuri = flirt_yuri + 4
->savingyourtime
+[Not a Waste of Time]
~flirt_yuri = flirt_yuri + 8
~Scandal = Scandal + 5
->itisawaste
====savingyourtime===
#speaker:Anna # portrait:portrait1 # layout:Left
“I wasn't all that interested, in all honesty. After Mr. Wallace ran his mouth, I was rather unintruigued."
+[Continue]->court1___again____lamenamesareback
====itisawaste===
#speaker:Anna # portrait:portrait1 # layout:Left
“I was quite interested to see what new information he would bring before the court, especially after all the time we had wasted listening to that Mr. Wallace."
+[Continue]->court1___again____lamenamesareback
====court1___again____lamenamesareback===
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"My Lords, I believe it is important that we understand the true intentions behind Lady Elizabeth's actions."
"Mrs. Chudleigh got married while also being married becuase she was influenced by such wealth, status, and the desire to obtain a higher position in society."
"She knew what she was doing and did not do it based on ignorance or youthful passion!"
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Oh my! What an argument!"
# speaker:Mr. Wallace # portrait:portrait8 # layout:right
"Those are quiet the serious accusations, Mr. Thurlow. Surely, you cannot claim to know the intentions of another person. Mrs. Elizabeth Chudleigh got married after her first marriage ended"
"and thus, she was not married by the time of her second marriage."
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
"Silence, Mr. Wallace. You shall have your time to speak. I would like to hear Mr. Thurlow."
# speaker:Mr. Wallace # portrait:portrait8 # layout:right
"Gh.. Yes, your Lordship."
#speaker:Anna # portrait:portrait1 # layout:Left
“This is where it gets delectable, my Gertrude!"
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"I would like to examine her previous marriage to <b>Agustus Hervey</b> and allow the evidence to speak for itself."
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Now this is going somewhere!!"
+[Indeed]
~flirt_yuri = flirt_yuri + 10
~Scandal = Scandal + 10
->court2electricboogaloo
=====court2electricboogaloo===
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"Elizabeth Chudleigh and Agustus Hervey were secretly married in Winchester. Not long afterward, Mr. Hervey departed for naval service, and thier relationship would eventually begin to fall apart."
"It is also worth mentioning that Elizabeth had hoped Mr. Hervey would inherit the title of Earl of Bristol, which would make her the Countess of Bristol."

+[Continue to next day]
->NextScene
===NextScene===
~var_reset()
~scenechange = 4
->DONE