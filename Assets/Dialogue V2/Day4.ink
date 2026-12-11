//RightVerion right? 12/1, 11am
===Day4===
->Begin_day4
===Begin_day4===
# speaker:Narrator # portrait:portrait0 # layout:left
The ensuing day, Gertrude was {flirt_yuri >= 40: painstaking waiting}{flirt_yuri < 40: patiently waiting}for her dear friend Anna to come by. The continuation of the trial had her mind {Scandal >= 40: ablaze. Just the sheer thought of the fate of Elizabeth Chudleigh, she could not wait to hear whose spoke next!}{Scandal < 40: wondering. Just thinking about the fate of Elizabeth Chudleigh, she could only ponder on where this trial goes}
~footsteps_heels = 1
# speaker:Narrator # portrait:portrait0 # layout:left
At such a thought, Gertrude mindlessly stirred her tea. She could not help but imagine how it all ends. This being day 4 of the trial, it is close to the end. The unfamiliar tea certainly did not help Gertrude's mind while it wonders. 
# speaker:Anna # portrait:portrait1 # layout:left
".....Gertrude? Earth to Gertrude?"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Huh?!"
# speaker:Narrator # portrait:portrait0 # layout:left
Gertrude shakes her head, as though she is waking up.
#speaker:Gertrude # portrait:portrait2 # layout:right
"I apologize, dear. It seems my mind wondered a bit too far"
+[Talk about the trial]->SmoothRecovery
~Scandal = Scandal + 5
+[Talk about a slight change]->StrangeTeaTime
~flirt_yuri = flirt_yuri + 5
===StrangeTeaTime===
#speaker:Gertrude # portrait:portrait2 # layout:right
"I do need to mention my deary, but they were unfortunately out of Jersey tea this morning. All they had was this tea...that I cannot seem to remember the name of?"
# speaker:Anna # portrait:portrait1 # layout:left
"It is alright, my darling. I had expected that one of these days, I would not be able to drink my precious tea. Especially with the constant battles that are happening nowadays."
~tea_sip = 1
# speaker:Anna # portrait:portrait1 # layout:left
"It is not too...bad. It certainly has an interesting taste."
+[...]->WeridTeaWonderWatCouldHappen
+[..!]->TeaTea
===TeaTea===
~flirt_yuri = flirt_yuri + 5
#speaker:Gertrude # portrait:portrait2 # layout:right
"Well nothing can be quite as good as your Jersey tea. Fortunately, from what they spoke of, they are recieving more Jersey tonight. So it should be here for tomorrow!"
# speaker:Anna # portrait:portrait1 # layout:left
"Such pleasant news indeed!"
+[Continue on]->SmoothRecovery
====WeridTeaWonderWatCouldHappen===
# speaker:Anna # portrait:portrait1 # layout:left
"...It will have to do, for now."
+[Contiune on]->SmoothRecovery
===SmoothRecovery===
#speaker:Gertrude # portrait:portrait2 # layout:right
"Besides that, my dear friend. I was beginning to worry that you were going to abandon me today!."
# speaker:Anna # portrait:portrait1 # layout:left
"My apologies, Gertrude. You remember George, right?
+[Yes]->BroTime
~flirt_yuri = flirt_yuri + 3
+[No]->WhoThat
===BroTime===
#speaker:Gertrude # portrait:portrait2 # layout:right
"Ah yes, your dear brother! Speaking of which, how is he? I heard he recently got engaged, is that true? 
# speaker:Anna # portrait:portrait1 # layout:left
"Yes! Finally to dear Henrietta. However they are waiting after the fighting is over to get properly married. As he's due to join any day now."
# speaker:Anna # portrait:portrait1 # layout:left
"Aside from that, he was actually one of Lord Steward's attendants during this trial. He even gets to hear the debates in the house of Lords."
# speaker:Anna # portrait:portrait1 # layout:left
"It was why I was late today, he was finishing up telling me all the juicy details. As I could not attend the fourth day."
~Scandal = Scandal + 1
# speaker:Narrator # portrait:portrait0 # layout:left
Gertrude stood up and lean over the table in excitement
#speaker:Gertrude # portrait:portrait2 # layout:right
"Let us not delay any further! Please my darling, recount your brother's tale."
->Start
===WhoThat===
# speaker:Anna # portrait:portrait1 # layout:left
"Oh...umm"
# speaker:Anna # portrait:portrait1 # layout:left
"...Sorry I assume you would know."
# speaker:Anna # portrait:portrait1 # layout:left
"Here's the jiff of it:"
# speaker:Anna # portrait:portrait1 # layout:left
"I was unable to get a ticket for the fourth day of the trial."
#speaker:Gertrude # portrait:portrait2 # layout:right
"Ah well it is alright Anna! We shall get the tea one way or another-”
# speaker:Anna # portrait:portrait1 # layout:left
"Sorry to cut you off. However, my brother,George, was able to attend."
#speaker:Gertrude # portrait:portrait2 # layout:right
"Oh good!"
# speaker:Anna # portrait:portrait1 # layout:left
"It was why I was late today, he was finishing up telling me all the juicy details. 
~Scandal = Scandal + 1
{Scandal >= 50:
# speaker:Narrator # portrait:portrait0 # layout:left
Gertrude stood up and lean over the table in excitement
#speaker:Gertrude # portrait:portrait2 # layout:right
"Let us not delay any further! 
}
# speaker:Anna # portrait:portrait1 # layout:left
“At last, from my brothers' recounting, this is what occurred..."
+[Gertude Nods]->Start
===Start===
# speaker:Narrator # portrait:portrait0 # layout:left
George Jason Larpent, Anna's dear younger brother, enters the courtroom.
# speaker:Clerk # portrait:portrait8 # layout:right
"All rise for His Lordship the Lord High Steward of England!"
# speaker:Narrator # portrait:portrait0 # layout:left
~crowdrising = 1
The crowd rises and Lord Bathurst enters, attendant by his side.
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
//Dear Dev team ! Yes this (and the clerk's) is the regular portrait, could yall pleaseeee sihouette both portraits? So that (Story wise) it seems normal until the reveal a few sentences later. If not, then just use the portraits as is! - G //
“Let the accused be brought forward.”
# speaker:Narrator # portrait:portrait0 # layout:left
~footsteps_heels = 1
The Duchess enters the room, wearing the same black dress as the previous days. 
# speaker:Narrator # portrait:portrait0 # layout:left
A <i>normalcy</i> at this point of the trial. 
# speaker:Elizabeth # portrait:portrait9 # layout:right
".........."
+[Continue to stare]
~Scandal = Scandal + 5
->Whatttttt
+[Proceed with trial]->BusniessAsUsual
===Whatttttt===
# speaker:Elizabeth # portrait:portrait9 # layout:right
"......hmph!"
+[Proceed with trial]->BusniessAsUsual
===BusniessAsUsual===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
"The accused stands ready for trial, my Lord."
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Let the prosecution be brought fourth."
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"......"
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
".....!!!"
//Yes normal portrait for thruloe (just for this moment!). It's kinda of funny if thurloe is the only one w/o a animal, sort of like a straight man in a comedy (for now)-G//
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"Sorry, my Lordships, but do my eyes deceive me......is your head on right, My Lord?!?"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right 
"What could you ever possibly mean? This courtroom is no laughing matter, Mr.Thurloe! Please refrain from such comments at once!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right 
"(Sighs)...Or perhaps, this trial has gone on for too long. Do you need a breather?" 
+[Yes.]
->ThurloeGoesToLooneyBin
+[No, please proceed with the trial.]
~Scandal = Scandal + 5
->TrialTrialTrialAnimalTrial
===ThurloeGoesToLooneyBin====
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"....You know what. I think I do need a bit of a ...break."
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"Perhaps... a good night of sleep... will do me good."
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"Ha...ha...I will see your Lordships... tomorrow... yes.. tomorrow indeed."
//Everyone back to regular portraits//
# speaker:George # portrait:portrait18 # layout:left 
Mr.Thurloe took off running as though he seen a ghost! Honestly Annie, it was the fastest I have ever seen anyone sprint!
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"How uncivilized..."
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Without a prosecution, this trial will be postponed until tomorrow."
# speaker:Clerk # portrait:portrait8 # layout:right
"All rise! The court is adjourned."
~crowdrising = 1
~gavelbang = 1
~crowdwalking = 1
+[Adjourn the Short Trial]
~courtroom_theme = 0
~intro_gardenambience = 1
~ending_theme_bad = 1
->BYE
===BYE===
//Scene back to tearoom//
# speaker:Anna # portrait:portrait1 # layout:left
"That is all my brother told me. As unexpectedly that would prove to be the last day of the trial. As Mr.Thurloe did not attend the next day."
# speaker:Anna # portrait:portrait1 # layout:left
"He was later found on the shoreline muttering "He was a donkey and she was fox, and I...was a walrus" over and over again. He was deemed unfit to continue on. Without him, the judges decided to end the trial, with Elizabeth cleared of all charges"
#speaker:Gertrude # portrait:portrait2 # layout:Right
"Does it really end like that, dear Anna? I was expecting more drama, more turmoil. A barely four day trial? I feel most disappointed."
#speaker:Anna # portrait:portrait1 # layout:Left
“I wish I could've changed the outcome, my dear Gertrude. But alas, I am but a civilian."
# speaker:Narrator # portrait:portrait0 # layout:left
Gertrude sighs and slumps in her chair. She felt defeated from the lack of a trial that she heard so much about. The people most definitely exaggerated the tale.
~flirt_yuri = -2147483647
#speaker:Gertrude # portrait:portrait2 # layout:Right
"My dearest Anna, I suppose at this point it is time for me to depart. I must go back to the English Isles."
#speaker:Anna # portrait:portrait1 # layout:Left
“W-Wait, Gertrude..."
#speaker:Gertrude # portrait:portrait2 # layout:Right
"I sincerely apologize, Anna. I bid you adieu."
# speaker:Narrator # portrait:portrait0 # layout:left
Anna watches as Gertrude stands up and walks out of the garden, leaving her alone with her thoughts.
~footsteps_heels = 1
The Grand Trial of Bigamy had ended with a whimper, Elizabeth Chudleigh was let free without much of a struggle as the court had decided it was not quite worth it to continue. Elizabeth lived a peaceful and comfortable life in England, without worry.
......
~var_reset()
~Scandal = 0
~scenechange = 10
->DONE
===TrialTrialTrialAnimalTrial===
# speaker:Mr. Thurloe # portrait:portrait6 # layout:right
"..."
~cough = 1
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
"No no, I believe I am alright now"
->Courtroomin
==Courtroomin===
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
"The Attorney General stands ready for trial my lord."
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Very well. We shall commence with the trial. Bring forward the prosecution’s witness.”
# speaker:George # portrait:portrait18 # layout: left
A gentleman in a full suit walks to the stand. He appears to be a bit nervous!
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
"Good day good sir, thank you for testiflying, to begin I’d like to ask for your last name."
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
"Caesar Hawkins, my Lord"
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
"and how you might know Lady Elizabeth."
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“I know Lady Elizabeth through Sir Augustus, my Lord.”
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“When Lady Elizabeth was first giving birth, Sir Augustus had contacted me to assist with their child’s birth-”
+[Interupt]->ABabyWhat
+[Proceed]->NormalBusiness
===ABabyWhat===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Their child!? What makes you so certain Sir Augustus was the child’s father?”
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“I’m fairly certain Sir Augustus was the father as I had ferried letters of divorce between the two of them.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“Then they indeed were married. How peculiar”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Not so, Mr Hawkins, how can you testify these were letters of divorce?”
->COURTTIMESS
===NormalBusiness===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Mr Hawkins, can you, by chance, testify these were letters of divorce?”
->COURTTIMESS
===COURTTIMESS====
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“I was in the audience when Sir Augustus’ frustrated reading one of the letters my lord.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“So the divorce wasn’t initiated by Lady Chudley?!”
+[Interrogate further]->WowowowLotsOfFighting
+[Do not push further]->NoTeaNoJuiceBoringggggg
===WowowowLotsOfFighting===
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“Pardon?”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“You said Sir Augustus was frustrated, that implies she initiated-”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“That’s quite the jump Mr Thurlow, just because he’s frustrated-”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“So you acknowledge she was married-”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“For the sake of argument Mr Thur-”
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
~gavelbang = 1 
 “Order in the court! I will remind you of your reputation gentlemen and demand you both sit down.”
 ->NoTeaNoJuiceBoringggggg
 ===NoTeaNoJuiceBoringggggg===
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Now Mr Hawkins, I would like to ask you who began sending the letters.”
~Scandal = Scandal + 5
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
 “Thank you Mr Hawking, you are dismissed.”
# speaker:Mr. Caesar Hawkins # portrait:portrait13 # layout:right 
“Thank you my lord.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Bring forward the prosecution’s next witness.”
+[Start with Mrs. Fetty]->WHOOOOOOO
+[Start with Mr. Barrington]->DoubleWHOOOOOOO
===DoubleWHOOOOOOO===
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Please step forth Mr. Barrington
# speaker:Narrator # portrait:portrait0 # layout:left
...The courtroom is silent...
# speaker:Clerk # portrait:portrait17 # layout:right
"It appears Mr. Barrington is not present, my Lord."
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"How improper!, on to the next witness then."
~Scandal = Scandal + 5
->WHOOOOOOO
===WHOOOOOOO===
# speaker:George # portrait:portrait18 # layout:left 
"A woman graciously steps into the courtroom, wearing a pink dress."
+[Carry on]->MoreMoreMAsMass
+[Look further]->CreepWhyYouStaringTooMuch
===CreepWhyYouStaringTooMuch===
~Scandal = Scandal + 5
# speaker:George # portrait:portrait18 # layout:left 
".....!"
# speaker:George # portrait:portrait18 # layout:left 
"She seems to be side eyeing the duchess, Annie!"
//scene change back to the tearoom
~intro_gardenambience = 1
#speaker:Gertrude # portrait:portrait2 # layout:right
"Wait what!"
#speaker:Gertrude # portrait:portrait2 # layout:right
"She was really doing that out in the open!"
# speaker:Anna # portrait:portrait1 # layout:left
"From what my brother told me, he seemed to be the only one who really noticed it."
+[How interesting]->YuriTime
+[How odd]->CreepCreepCreeping
===YuriTime===
~flirt_yuri = flirt_yuri + 5
#speaker:Gertrude # portrait:portrait2 # layout:right
"It reminds me of you, darling"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Always giving me the fullest detail. Leaving me spoiled with such a complete story!"
# speaker:Anna # portrait:portrait1 # layout:left
"You flatter me too much dear!"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Now, please do continue on! I need to hear what Mrs. Fettyplace has to say!"
+[Continue On]->MoreMoreMAsMass
===CreepCreepCreeping===
#speaker:Gertrude # portrait:portrait2 # layout:right
"How... peculiar of him"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Nevertheless, please do continue on."
+[Continue On]->MoreMoreMAsMass
===MoreMoreMAsMass===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Good day Madam, may you please state your last name and your relation to this case.
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
 “Good evening, my lordships. My last name is Fettyplace, and I am the sister of Lord Howe. May the Lords inform me when I can start my testimony.
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Thank you for sharing your time with us today. The testimony will begin now. Mr. Thurloe you may start."
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“So Mrs. Fettyplace, you have known Elizabeth for quite some time, is that correct?.”
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
"Yes...that is correct”
# speaker:Narrator # portrait:portrait0 # layout:left
Mrs. Fettyplace glances towards lady Chudleigh.
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“Would you perhaps say that you were close with Elizabeth Chudleigh?”
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
"I mean...at that time, we were not best friends but we would occasionally see each other around. Maybe once or twice, we have gotten tea together.”
+[Interupt]->EwManexplainer
+[Continue listening]-> NoTeaActuallyBoring
===EwManexplainer===
~Scandal = Scandal + 5
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Madam! Did you just mention getting tea with Elizabeth?"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Mr.Wallace! It is not your turn! Let Mr. Thurlow continue-”
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“-Well, sorry for interrupting my Lords, there was one time when we were getting tea, that August actually came with us."
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“ So, to reiterate, when you got tea with Elizabeth, she brought her husband.”
+[...yes?]->DivorceBeheadedDieDivorceBeheadSurvive
===NoTeaActuallyBoring===
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“There was one time, I think, when we were getting tea, that August actually came with us."
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“ So, to reiterate, when you got tea with Elizabeth, she brought her husband.”
+[...yes?]->DivorceBeheadedDieDivorceBeheadSurvive
===DivorceBeheadedDieDivorceBeheadSurvive===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“ You seem unsure, Mrs.Fettyplace”
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
 “ I was not sure what their marital status was at that point in time.”
 +[Question calmly]->WhatAGent
 +[Question aggressively]->UghMan
 ===WhatAGent===
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“So were they married or not?”
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“ I don't know. I think they were married...because they acted like a married couple. While I was with her, they 'looked' like they were in love. I just never asked if they were married."
->ByeFetty
===UghMan===
~Scandal = Scandal + 5
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“So were they married or not? Please answer the question, Mrs.Fettyplace."
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“ I don't know... I think they were married...because they acted like a married couple. When I was with her, they 'looked' like they were in love. "
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“So were they married or not?! I need a concrete answer."
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
"I have never asked if they were married! 
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
"I am already disgusted with myself for associating with her..."
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
"Sorry for the indecisive answer but that is the truth."
->ByeFetty
====ByeFetty===
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“Just to clarify: Are you sure that they weren't married?”
+[No]->OkayConfidence
+[...]->GurlMakeUpYourMind
===GurlMakeUpYourMind===
~Scandal = Scandal + 5
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“Im not sure. I think they were married.”
->FinallyBye
===OkayConfidence===
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“No, but I do believe that based on my personal interactions with them, they were indeed married.”
->FinallyBye
===FinallyBye===
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Thank you Mrs. Fettyplace. Do you have anything else to add before we let you go?
# speaker:Mrs. Fettyplace # portrait:portrait14 # layout:right 
“No, I do not.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“ Mr, Therlow, Mr. Wallace, do either of you have any more questions?”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“No”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“No”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Thank you for your testimony, you are free to go now."
# speaker:Narrator # portrait:portrait0 # layout:left
 While leaving the courtroom, Mrs. Fettyplace looks over at the Lord Howe and gives a small smile.
///WHOSE LORD HOWEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE???AAHHHHHHHHHHHHHH//
->TripleWHOOOOOOO
===TripleWHOOOOOOO===
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“We have evidence that Eliabeth was married-”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Though she did not have proof to back up that claim!”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Gentleme please! 
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
Let us bring forward the prosecution’s witness.”
# speaker:Narrator # portrait:portrait0 # layout:left
The courtroom stayed slient for quite awhile...
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"...Alright then, please bring forth the-"
# speaker:George # portrait:portrait18 # layout: left
"Sudennly a man burst into the courtroom, seemingly out of breathe! I never seen Lord Bathurst so furious!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Lord Barrington! So nice of you to finally join us."
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
"Sorry...My Lordships...I-"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Enough delay! The questioning will commence at once!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Mr.Barrington! Could you explain your relevance to the trial?”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I...was... called as an acquaintance of Lady Elizabeth”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“Then how were you acquainted with Lady Elizabeth in the first place?”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I-...I...”
# speaker:Narrator # portrait:portrait0 # layout:left
Lord Barrington quickly glances towards Elizabeth Chudleigh
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“The Lady...had...a"
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right
“Out with it Lord Barrington!”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I-...I...can't!”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“The Lady confided in me my Lords.”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Good gracious, Lord Barrington!"
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
"Surely as her confidant you can share with us her words on the status of her marriage.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I apologize but I cannot share that my lord.”
//CourGoesWIld/
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Pardon!?”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I cannot share the Lady’s private discussions with my Lord.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Why not!?”
# speaker:Narrator # portrait:portrait0 # layout:left
Lord Barrington still glancing towards Elizabeth Chudleigh,
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“As a man of honor, I must commit to the oaths I make!”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Lord Barrington!You made an oath to the court, did you not!”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“I took an oath of honesty, same as I took an oath to a Lady not to divest her secrets.”
# speaker:Elizabeth # portrait:portrait9 # layout:right
“...”
# speaker:Elizabeth # portrait:portrait9 # layout:right
“Er- Lord Barrington, please, disregard our friendship if you must. Share with the court our discussion.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“You wounded me my lady! To believe an honest man’s word is so shallow.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Escort the witness from the court at once!, we shall discuss punishment for disruption.”
# speaker:George # portrait:portrait18 # layout: left
"Annie! I have never seen a man tremble so much! Just the mention of punishment and Elizabeth’s icy stare, Lord Barrington was practically dragged off of the court. 
->JUdgesMaybeIdkAtThisPoint
===JUdgesMaybeIdkAtThisPoint===
// dear dev team, I have no idea if there are any portraits for the other judges, if there is, then include this scene. But if there is not, Skip to the next scene. or the clerk portrait//
# speaker:Random Judge 1 # portrait:portrait8 # layout: right
"My Lords, this has to be a conspiracy! We must punish him at once!"
# speaker:Random Judge 2 # portrait:portrait8 # layout: right
"Yeah! If he does not want to talk, then let's make him never talk again! Let's burn his tongue out!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Order! Order! Men, we are not savages!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"...Instead, we should cut off his tongue! To make him never forget this moment"
# speaker:Narrator # portrait:portrait0 # layout:left
Many judges nod their heads in agreement. 
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
"Please! Please! Have mercy!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Lord Barrington, you had an opportunity to talk, now this is the punishment for not doing so!"
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
"I will! I will talk now! Stop the discussion at once!"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Alright then, let us proceed with the trial!"
+[React]->YuriTime2
+[Continue on with the trial]->MeekGuy
->MeekGuy
===YuriTime2===
#speaker:Gertrude # portrait:portrait2 # layout:right
"Did they really say such a thing?"
# speaker:Anna # portrait:portrait1 # layout:left
"According to my brother, they did!"
# speaker:Anna # portrait:portrait1 # layout:left
"If I recall, he mentioned that they discussed other punishments such as exile, beheading, etc."
# speaker:Anna # portrait:portrait1 # layout:left
"Wow I think this tea is really starting to grow on me!"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Same as well! At first, it tasted awful but now I do like it! It is also fascinating how they resort to such savagery!"
# speaker:Anna # portrait:portrait1 # layout:left
"Indeed!"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Please do continue on!"
->MeekGuy
===MeekGuy===
# speaker:Narrator # portrait:portrait0 # layout:left
The judges deliberate quite some time over a punishment for Barrington. At least until he volunteers to re-enter court
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“I hope you’ve come to your senses.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right  
“I...cannot share the details of a lady’s private discussions"
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
"...but with her given approval earlier I realize now I might be able to share the summary of our discussions.”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“... What can you tell us of her marriage then.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“She had revealed to me that she had been married...then-”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“To whom?!”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“Pardon?”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Answer the question, Lord Barrington.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“... To Henry, my lord.”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“... continue.”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“The Lady, at that time, came to me with news of her pregnancy. Later in their relationship-”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“With whom did she consummate the baby with?”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“Pardon?”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Barrington, you are on thin ice!”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“... To Henry my lord.”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“I see, I presume you wish to inform us of her divorce?”
# speaker:Lord Barrington # portrait:portrait15 # layout:right 
“Well, yes I-”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Thank you for your testimony. You are dismissed!”
# speaker:George # portrait:portrait18 # layout: left
"Lord Barrington stared at Elizabeth guiltfully before leaving. It honestly reminded me of a kicked puppy, Annie! I never seen a man look so sad!"
+[Continue with the trial]->FInallYYYYY
===FInallYYYYY===
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Now before we end the day. We have one final Witness."
# speaker:George # portrait:portrait18 # layout: left
"The final witness Anne Phillips walks in an elegant gown and takes her place at the stand."
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“Good day, everyone.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“Good day, may you please introduce your self”
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“Hello, for those who may not know me, my name is Anne Phillips.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“...and how do you know Elizabeth?"
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“My Husband is the clergyman who married Elizabeth and Augustus.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“Perfect! We are glad that you are present today!”
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“-Are you sure that Elizabeth was married to Augustus by your husband?”
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“Yes I am definitely sure that my husband married them.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“How do <b>you</b> know that they were married?”
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“Because Elizabeth had traveled to Winchester to obtain the marriage certificate-”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
“-Did your husband tell you this?”
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“Yes, he did-.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“-Have you seen the marriage certificate?"
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
” No I haven't, but my husband mention to me that this couple got married and how Elibeth wanted to get a certificate-”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“-So there was a Secret Wedding indeed?”
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
"I'm not sure if they had a wedding."
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
"But I am sure that they got a wedding certificate!
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
“Ah ha! There was no secret wedding thus how she be a married woman without a wedding.”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“ Mr Wallace, a marriage certificate indicates that 2 people are married.”
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
Thank you, Anne Phillips. Do you have anything else you would like the court to know of before we let you go.
# speaker:Anne Phillips # portrait:portrait16 # layout:right 
“No. I've said all that I know of. Does Mr. Wallace or Mr. Thurlow need anything more from me?”
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
“No thank you. You have been more than helpful today.”
# speaker:Narrator # portrait:portrait0 # layout:left
Anne Phillips walks out of the court room, holding her head up high.
->FinalWords
===FinalWords===
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Thus that concludes the witness testimony. "
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"Any final words?"
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
"My fair Lords of the court, every witness that bears the burden of recounting this couple’s entanglement affirms their marriage. Certainly there is good reasoning to believe they had been an item before Elizabeth decided better pleasures can be found elsewhere."
# speaker:Mr. Wallace # portrait:portrait10 # layout:right
"My Lords I encourage that you consider the very real possibility Lady Elizabeth had divorced Sir Harvey over their letters if they truly have been married. Add that most of this circumstantial rumors surrounding my Lady be ungrounded, we lack the letters of divorce proving this supposed marriage and the given witnesses shown can only provide hearsay."
# speaker:Mr. Thurloe # portrait:portrait12 # layout:right 
"-Might I remind you Thurlow that Lady Elizabeth had a child."
# speaker:George # portrait:portrait18 # layout:left
"I looked over to Elizabeth who looks uncertain. The trial has moved further but there are still questions that need answers. Even as the final day approaches"
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"I think that we have heard enough for the day. Let us continue tomorrow."
# speaker:Lord Bathurst # portrait:portrait11 # layout:right
"The court is dismissed!"
# speaker:George # portrait:portrait18 # layout: left
"I rose and walked out of the court room. How fascinating today was indeed! I knew I just had to tell you, Annie!"
->Teatreat
====Teatreat===
//Cut back to Anna and Gertrude//
# speaker:Anna # portrait:portrait1 # layout:left
"Once that days session of trial finished, we met and he was very eager to tell me what had transpired on this day."
#speaker:Gertrude # portrait:portrait2 # layout:right
"How interesting. It looks like he had a good time!"
# speaker:Anna # portrait:portrait1 # layout:left
"Indeed he was quite fortunate to see such an exciting day."
#speaker:Gertrude # portrait:portrait2 # layout:right
"....Perchance, don't you feel sort of strange."
# speaker:Anna # portrait:portrait1 # layout:left
"Now that you mention it, I do feel quite light headed..."
#speaker:Gertrude # portrait:portrait2 # layout:right
"..."
# speaker:Anna # portrait:portrait1 # layout:left
"..."
# speaker:Anna # portrait:portrait1 # layout:left
"...What were we just chatting about now?"
#speaker:Gertrude # portrait:portrait2 # layout:right
"I...can't remember... I think maybe day four of the trial?"
# speaker:Anna # portrait:portrait1 # layout:left
"...Well, how strange?"
#speaker:Gertrude # portrait:portrait2 # layout:right
"Well this might be a sign, that day four was perhaps quite a boring day"
# speaker:Anna # portrait:portrait1 # layout:left
"Indeed..."
#speaker:Gertrude # portrait:portrait2 # layout:right
"I think it is time for us to head home"
# speaker:Anna # portrait:portrait1 # layout:left
"Till tomorrow dear!"
+[Continue to next day]
->NextScene_day4
===NextScene_day4===
~var_reset()
~scenechange = 6
->DONE