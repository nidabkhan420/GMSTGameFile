===Day3===
->Begin_day3
===Begin_day3===
# speaker:Narrator # portrait:portrait0 # layout:Left
~intro_gardenambience = 1
The following day, Anna paces to the garden, she knows if she is even one minute late,{flirt_yuri >= 30: Gertrude will have her head.}{flirt_yuri < 30: Gertrude will be disappointed.} She strides over to the table, where she sees Gertrude already sitting table.
# speaker:Gertrude # portrait:portrait2 # layout:Right
"At last, my{flirt_yuri >= 30: sweet darling.}{flirt_yuri < 30: my dear friend.} I was beginning to worry that you were going to abandon me today."
# speaker:Narrator # portrait:portrait0 # layout:Left
~tea_sip = 1
Gertrude took a sip of her Jersey tea as she spoke calmly. Anna sits down as Gertrude passes her a cup.
# speaker:Anna # portrait:portrait1 # layout:Left
"I know, I know. The streets were busy today. It seems as if people are quite busy these days."
{flirt_yuri >= 30:
# speaker:Narrator # portrait:portrait0 # layout:Left
Gertrude nods while placing her cup down and smiles.
# speaker:Gertrude # portrait:portrait2 # layout:Right
"Now, dear, please continue on. I have been most anxiously waiting from where you last Left off yesterday. Once I got back home, I practically spent the rest of the day pacing around the house!"
# speaker:Narrator # portrait:portrait0 # layout:Left
The excitement in her eyes was palpable.
}
{flirt_yuri < 30: 
# speaker:Narrator # portrait:portrait0 # layout:Left
Gertrude nods while placing her cup down.
# speaker:Gertrude # portrait:portrait2 # layout:Right
"Now, please continue on, Anna. I have been waiting from where you last Left off yesterday."
}
# speaker:Anna # portrait:portrait1 # layout:Left
"Well, well, well, no need to keep you waiting much longer, dear Gertrude. We shall begin, with Mr. Wallace's argument."
+[Court Time!]
~intro_gardenambience = 0
~courtroom_theme = 1
->TimetoCourt
=====TimetoCourt====
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"Mr. Wallace, you may proceed."
~Scandal = Scandal+8
# speaker:Anna # portrait:portrait1 # layout:Left
"And begin he did. He had such a bad cause, my dear. That Wallace sifted every word to be urged for his side. Casting away as much as possible the material pointed arguments & dwell on trifles which he twisted about as well as he could."
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"Ladies and Gents of the courtroom, we all vaguely know how these proceedings work by now. The court assembles and doctors, judgesm and all kinds of smart alecks come by to give their two cents!"
~crowdlaugh = 1
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"They all proceed to resonate with you all, pour flattery into your ears. In order to convince thee that they are the ones' who are in the Right!"
"Please, all present, imagine this with me."
"On board to the West Indies, a common sailor was embezzled out of his wage. Not just this, but..."
{Scandal <= 20:
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"...The commissioners of the Highways... first Law... Table....."
{flirt_yuri >= 30:
# speaker:Anna # portrait:portrait1 # layout:Left
"...Hello.... Hello? Dearest, it appears you're drifting off a bit. 
# speaker:Gertrude # portrait:portrait2 # layout:Right
"My sincerest apologies, love. Mr. Wallace's argument..."
# speaker:Anna # portrait:portrait1 # layout:Left
I know. His speech did not convince me either, nor did it interest me. I promise you the juicier details are yet to come. Now where was I?"
+[There I was!]
->MLM
}
{flirt_yuri < 30:
# speaker:Anna # portrait:portrait1 # layout:Left
"...Hello.... Hello? Gertrude, it appears you're drifting off a bit. Should I come back another day?"
# speaker:Gertrude # portrait:portrait2 # layout:Right
"No, no, apologies dear friend. I must've not had enought tea yet. Please do continue."
+[Where was I?]
->Reiterate
}
}
{Scandal > 20:
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"The commissioners of the Highways have also seen their course of scandal, in the manner of which they conduct themselves!"
"My Lords, I have no doubt some time hence to see my learned friend, Mr. Thurloe, raised by his uncommon abilities to the first Law posts in this kingdom.
+[Wallace hounds on Thurloe]
~Scandal = Scandal+5
->MLM
+[Avoids hounding]
->Reiterate
}
====MLM===
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"Then I hope it will never be reproached that he Left a cause undecided from indolence; or because his friends expected him at Table; or that for the sake of future repose he submitted to the present dispatch of buisness."
# speaker:Gertrude # portrait:portrait2 # layout:Right
"So much talk, yet I feel as if so little has been said..."
# speaker:Anna # portrait:portrait1 # layout:Left
"Tragically correct, my dear."
+[Reiterate]
->Reiterate
====Reiterate===
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"I must reiterate that the manner of which this case is being investigated, if we must declare that Lady Elizabeth is guilty, then we should also investigate other manners as well,, I decree that Lord Mansfield be put to trial!"
~crowdgasp = 1
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"Recollect that Lord Mansfield owes most of, if not <b>all</b>, of his wealth that he possesses to Viner!"
"And most of the Law your Lordships have paid for and do paid for is for Viner!!"
~crowdchatter_loop = 1
# speaker:Narrator # portrait:portrait0 # layout:Left
The court buzzed with Mr. Wallace's spiel. He did make a fair point.
# speaker:Gertrude # portrait:portrait2 # layout:Right
"Oh goodness! Dragging in the lords?!"
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
~gavelbang = 1
~crowdchatter_loop = 0
"Order! Lord Mansfield, if you have any rebuttal, you may proceed now!"
# speaker:Lord Mansfield # portrait:portrait7 # layout:Right
"Your Lordships, we retain that the Ecclesiastical Court's sentence that was being used for my claim{Scandal <=20: is vastly different from when the one being used for the past three days."}{Scandal > 20: is being absurdly different from the very one that has been used from the last few days of this trial! It is being altered to accuse me! Your Lordships, we must not forget the plot!"}
# speaker:Narrator # portrait:portrait0 # layout:Left
The crowd awaits with anticipation for Lord Bathurst's response.
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"With such a claim... should we even proceed with the trial?"
# speaker:Gertrude # portrait:portrait2 # layout:Right
"They must decide a second time???"
# speaker:Anna # portrait:portrait1 # layout:Left
"Yes they must! Mr. Wallace's claim does indeed bring the possibility of the other Lords could be put to trial."
# speaker:Gertrude # portrait:portrait2 # layout:Right
"Please, my dearest Anna!! Tell me they continued with the court! Tell me they continued the theatrics!!!"
# speaker:Narrator # portrait:portrait0 # layout:Left
Anna smiles and continues.
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"It is decided. We must consult with the other judges and decide if this trial should resume."
# speaker:Narrator # portrait:portrait0 # layout:Left
As the judges and Lord Bathurst exited to the back of the courtroom. People whispered to each other, wondering if the trial would continue for a second time.
After a long wait, the Judges and Lord Bathurst returned.
+[The answer...]
~var_reset_NOMUSIC()
{ 
    - Scandal >= 25:
        ->TheShowMustGoOnAgain
    - else:
        ->Ending0
}
====TheShowMustGoOnAgain===
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
~gavelbang = 1
"We have come to the decision that the trial... will continue! This time, there will be no more discussions on the termination of this trial."
# speaker:Gertrude # portrait:portrait2 # layout:Right
~Scandal = Scandal+15
~flirt_yuri = flirt_yuri+10
"YES! That's exactly what I want to hear!"
# speaker: Chief Justice De Grey # portrait:portrait8 #layout:Left
"I speak for everyone here today, while we have much debated on this topic. We all have our differences in opinions, we have all decided that it is imperative for the trial to continue!
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"Thank you for your opinion, dear Judges. Sir Wedderburne, I ask that you proceed with the prosecution."
# speaker:Sir Wedderburne # portrait:portrait8 # layout:right
"Distinguished guests of the courtroom, the crime that is being discussed have ill consequences to the Laws of God and man!"
# speaker:Anna # portrait:portrait1 # layout:Left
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
# speaker:Mr. Thurlow # portrait:portrait6 # layout:Right
"My Lords, I believe it is important that we understand the true intentions behind Lady Elizabeth's actions."
"Mrs. Chudleigh got married while also being married becuase she was influenced by such wealth, status, and the desire to obtain a higher position in society."
"She knew what she was doing and did not do it based on ignorance or youthful passion!"
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Oh my! What an argument!"
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"Those are quiet the serious accusations, Mr. Thurlow. Surely, you cannot claim to know the intentions of another person. Mrs. Elizabeth Chudleigh got married after her first marriage ended"
"and thus, she was not married by the time of her second marriage."
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"Silence, Mr. Wallace. You shall have your time to speak. I would like to hear Mr. Thurlow."
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"Gh.. Yes, your Lordship."
#speaker:Anna # portrait:portrait1 # layout:Left
“This is where it gets delectable, my Gertrude!"
# speaker:Mr. Thurlow # portrait:portrait6 # layout:Right
"I would like to examine her previous marriage to <b>Agustus Hervey</b> and allow the evidence to speak for itself."
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Now this is going somewhere!!"
+[Indeed]
~flirt_yuri = flirt_yuri + 10
~Scandal = Scandal + 10
->court2electricboogaloo
=====court2electricboogaloo===
# speaker:Mr. Thurlow # portrait:portrait6 # layout:Right
"Elizabeth Chudleigh and Agustus Hervey were secretly married in Winchester. Not long afterward, Mr. Hervey departed for naval service, and thier relationship would eventually begin to fall apart."
"It is also worth mentioning that Elizabeth had hoped Mr. Hervey would inherit the title of Earl of Bristol, which would make her the Countess of Bristol."

+[Continue to next day]
->NextScene_day3
===NextScene_day3===
~var_reset()
~scenechange = 5
->DONE
====Ending0===
# speaker:Narrator # portrait:portrait0 # layout:Left
After a long and arduous wait, the judges and His Lordship finally returned. The audience begins to settle down as they seat themselves. The gavel banged as Lord  Bathurst began.
~gavelbang = 1
# speaker:Lord Bathurst # portrait:portrait4 # layout:Right
"We have come to the decision that the trial... will NOT continue."
~crowdgasp = 1
~cough = 1
# speaker:Narrator # portrait:portrait0 # layout:Left
The audience was relatively silent. A couple coughs scattered about.
#speaker:Gertrude # portrait:portrait2 # layout:Right
"I beg your pardon? Really? <b><i>NOW</i></b> they decide to stop??"
~gavelbang = 0
#speaker:Anna # portrait:portrait1 # layout:Left
"Yes. It surprised me the most, given how this had happened for a second time."
#speaker:Gertrude # portrait:portrait2 # layout:Right
"But... Huh... Well that stings, don't it?"
# speaker:Narrator # portrait:portrait0 # layout:Left
Elizabeth Chudleigh sighed a sigh of relief and Mr. Wallace was beaming.
# speaker:Mr. Wallace # portrait:portrait8 # layout:Right
"I thank you, your Lordship, for your collective decision to uphold the Ecclesiastical Court's decision."
# speaker:Clerk # portrait:portrait8 # layout:Right
"All rise! The court is adjourned."
~crowdrising = 1
~gavelbang = 1
~crowdwalking = 1
+[Adjourn the Short Trial]
~courtroom_theme = 0
~intro_gardenambience = 1
~ending_theme_bad = 1
->DamnYouFuckingSuckDudeAGAIN
=====DamnYouFuckingSuckDudeAGAIN===
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Does it really end like that, dear Anna? I was expecting more drama, more turmoil. A three day trial? I feel most disappointed."
#speaker:Anna # portrait:portrait1 # layout:Left
"I wish I could've changed the outcome, my dear Gertrude. But alas, I am but a civilian."
# speaker:Narrator # portrait:portrait0 # layout:Left
Gertrude sighs and slumps in her chair. She felt defeated from the lack of a trial that she heard so much about. The people most definetly exaggerated the tale.
~flirt_yuri = 0
#speaker:Gertrude # portrait:portrait2 # layout:Right
"My dearest Anna, I suppose at this point it is time for me to depart. I must go back to the English Isles."
#speaker:Anna # portrait:portrait1 # layout:Left
"W-Wait, Gertrude..."
#speaker:Gertrude # portrait:portrait2 # layout:Right
"I sincerely apologize, Anna. I bid you adieu."
# speaker:Narrator # portrait:portrait0 # layout:Left
Anna watches as Gertrude stands up and walks out of the garden, leaving her alone with her thoughts.
~footsteps_heels = 1
The Grand Trial of Bigamy had ended with a whimper, Elizabeth Chudleigh was let free without much a struggle as the court had decided it was not quite worth it to continue. Elizabeth lived a peaceful and comfortable life in England, without worry.
......
+[Continue]
->QuickEnd
===QuickEnd==
~var_reset()
~Scandal = 0
~scenechange = 10
->DONE