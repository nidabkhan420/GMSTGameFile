===Day5===
->Begin
==Begin==
//[If flirt-yuri high enough] 
{flirt_yuri >= 50:
# speaker:Narrator # portrait:portrait0 # layout:left
It is April 28th, 1776. Anna rushes to the English Courtyard in a hurry. Just the thought of keeping her dear ‘friend’ is making her restless. She bursts into the courtyard, and speeds to the table, 
# speaker:Anna # portrait:portrait1 # layout:left
“My apologies my beloved Gertrude. I shall not keep you waiting much longer for this grand final day.”  
- else: 
//[If flirt-yuri is not high enough] 
# speaker:Narrator # portrait:portrait0 # layout:left
It is April 28th, 1776. Anna walks to the English Courtyard. She cannot keep her dear friend waiting any longer. She slips into the courtyard and approaches the table,
# speaker:Anna # portrait:portrait1 # layout:left
“My apologies my beloved Gertrude. I shall not keep you waiting much longer for this grand final day.”  
}
+ [Take a seat with Gertrude]-> start
==start==
# speaker:Narrator # portrait:portrait0 # layout:left
 Gertrude hands a tea cup to Anna and begins to pour the New Jersey tea, 
 #speaker:Gertrude # portrait:portrait2 # layout:right
“Oh my beloved Anna, I’ve not been waiting for too long, cease your worries and begin your tale."  
# speaker:Anna # portrait:portrait1 # layout:left
 "Oh dearest Gertrude! Tis the final day of grand Elizabeth Chudleigh’s bigamy trial! Let me recapitulate the previous events from yesterday, not you forget where we last left off."  
 "The prosecution has nearly completed its case, but the court still must determine whether Elizabeth married the Duke of Kingston while still legally married to Augustus Hervey! Her title and reputation are at stake!"  
 "Yet the question remains, my precious Gertrude, on if the law applies equally to everyone." 
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
~gavelbang = 1
~courtroom_theme = 1
 "Order! Order in the court! We shall hear the remaining evidence before the peers reach their judgment. Let all witnesses speak truthfully." 
# speaker:Elizabeth # portrait:portrait5 # layout:right
"My lords, I stand before you not as a common criminal, but as a woman whose life and reputation have been questioned by those who wish to see me fall." 
+[Modest response]
->Humble
+[Egregious response]
->Pride 
==Pride==
# speaker:Evelyn # portrait:portrait21 # layout:left
"The reputation is not the issue, Your Grace. The law is! You dared to marry my uncle, the Duke of Kingston, while your first marriage remained unresolved." 
~Scandal = Scandal + 3
+[Continue]->Court2
==Humble==
# speaker:Evelyn # portrait:portrait21 # layout:left
"The reputation is not the issue, Your Grace. The law is, you married my uncle, the Duke of Kingston, while your first marriage remained unresolved." 
+[Continue]->Court2
==Court2==
# speaker:Elizabeth # portrait:portrait5 # layout:right
You speak of justice, Mrs. Meadows, yet your interest in this trial is hardly a secret. You seek the inheritance you were denied. 
# speaker:Evelyn # portrait:portrait21 # layout:left
I seek the truth. If you are found guilty, the court will finally expose the circumstances surrounding your marriages. 
# speaker:Narrator # portrait:portrait0 # layout:left
Evelyn Meadows hopes to challenge Elizabeth’s claim to the Duke’s estate. As the final day begins, the prosecution continues presenting evidence, while Elizabeth struggles to maintain control of her public image.
+[Then comes Anne Phillips letter]->Letter
==Letter==
//Anne Phillips and the Letter 
# speaker:Narrator # portrait:portrait0 # layout:left
~footsteps_heels = 1 
Anne Phillips approaches the witness stand. She is asked about a handwritten letter connected to her husband. 
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
~paper1 = 1 
"Mrs. Phillips, do you recognize this handwritten letter?"
# speaker:Anne Phillips # portrait:portrait19 # layout:right
"Yes, my lord. I wrote that letter myself for my husband."
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"And can you explain why you wrote it?" 
# speaker:Anne Phillips # portrait:portrait19 # layout:right
I wrote it to make up for the circumstances surrounding his departure from his position. The letter is mine, and I recognize my own writing. 
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"And regarding Elizabeth Chudleigh’s first marriage, can you confirm the evidence you have already provided?" 
# speaker:Anne Phillips # portrait:portrait19 # layout:right
I can confirm what I witnessed and what I know. I have spoken truthfully, and I have no reason to change my account. 
# speaker:Elizabeth # portrait:portrait5 # layout:right
Mrs. Phillips, do you understand how damaging your testimony may be to my reputation?
+[Monotone Response]->blunt
+[Fiery Response]-> wrath
==blunt==
# speaker:Anne Phillips # portrait:portrait19 # layout:right
I understand the seriousness of this court, Your Grace. But I cannot change what I know simply because it may harm your reputation. 
+[continue] -> court3
==wrath==
# speaker:Anne Phillips # portrait:portrait19 # layout:right
Your Grace, I truly comprehend the gravity of this court. Yet! I cannot simply change what I witnessed because it may damage your reputation. Facts are facts, Your Grace! Please do not make a mockery of this court because you dare insinuate that reputation is above the truth.
~crowdchatter_loop = 1 
# speaker:Narrator # portrait:portrait0 # layout:left
The court goes wild
~gavelbang = 1
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
Silence! Silence in this courtroom now! 
~Scandal = Scandal + 4
+[continue] -> court3
 ==court3==
# speaker:Narrator # portrait:portrait0 # layout:left
Anne Phillips confirms that the handwritten letter is hers. Her testimony adds another piece of evidence for the court to consider. Elizabeth's attempts to defend her reputation cannot erase the evidence presented against her. 
Elizabeth Appeals to Her Honor 
Elizabeth rises and addresses the court. Her voice becomes emotional as she speaks about her late husband and the advice she received from Dr. Collier. 
# speaker:Elizabeth # portrait:portrait5 # layout:right
"My lords, I must remind this court of the circumstances in which I found myself. My marriage to the Duke was not undertaken with the intention of committing a crime. I believed I was free to marry again." 
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"And what gives you that belief, Your Grace?"
# speaker:Elizabeth # portrait:portrait5 # layout:right
~crowdgasp = 1
"Dr. Collier. He assured me that Augustus Hervey and I could marry and that I was absolved under the laws of God and man. I relied upon his advice. 
# speaker:Mr. Thurlow # portrait:portrait6 # layout:right
"Yet Dr. Collier cannot appear here to establish that your understanding was correct. The question remains whether your first marriage was legally dissolved."
# speaker:Elizabeth # portrait:portrait5 # layout:right
"I plead not guilty, my lords, not for money, not for an inheritance, and not to preserve a title. I plead for my honor and my innocence! I ask this court to understand that I did not believe myself to be committing a crime." 
# speaker:Narrator # portrait:portrait0 # layout:left
Elizabeth insists that she relied upon Dr. Collier’s advice. She wants the peers to see her as a woman who believed she was acting lawfully, rather than someone who deliberately deceived the court. 
Elizabeth pauses, then begins speaking about her late husband with increasing emotion
+[Normal response]-> boring
+[Passionate response] -> burnin
==boring==
# speaker:Elizabeth # portrait:portrait5 # layout:right
"The Duke was my husband, my companion, and the man with whom I shared my life. His death has left me with a grief that words cannot express. Must I now endure the destruction of my name on top of such a loss?" 
+[continue] -> court4
==burnin==
# speaker:Elizabeth # portrait:portrait5 # layout:right
The Duke was my husband, my companion, and the man with whom I would have shared the rest of my life with. His death has left me with such a hole in my heart. My love ripped away like a cruel joke from the heavens. Life has become so lethargic, so dull without him by my side.  Now must I now endure the destruction of my name on top of such a loss?
~crowdchatter_loop = 1
# speaker:Narrator # portrait:portrait0 # layout:left
Court goes wild
~Scandal = Scandal + 4
+[continue] -> court4
==court4==
# speaker:Anna # portrait:portrait1 # layout:left (aside):
~crowdchatter_loop = 1
"Good heavens! She makes such a performance of her grief that one would think the entire court had gathered to mourn the Duke rather than judge her marriages." 
# speaker:Narrator # portrait:portrait0 # layout:left
Anna Larpent watches Elizabeth closely. She believes Elizabeth is exaggerating her grief and using emotion to influence the courtroom. Anna is increasingly skeptical of Elizabeth’s performance. 
Anna Larpent Questions Elizabeth’s Motives 
Anna observes from the audience as the court continues to consider Elizabeth’s conduct and her relationship with Evelyn Meadows. 
# speaker:Narrator # portrait:portrait0 # layout:left
Anna Larpent has been watching the trial and recording her impressions. She is not convinced by Elizabeth’s display of emotion. She also believes Elizabeth played a role in encouraging conflict between the Duke and Evelyn Meadows. 
# speaker:Anna # portrait:portrait1 # layout:left (aside):
"It is remarkable how quickly this woman turns every accusation into a personal tragedy. She speaks of honor, innocence, and grief, yet I cannot help but question her motives." 
# speaker:Anna # portrait:portrait1 # layout:left //(aside):
"And what of Evelyn Meadows? Elizabeth encouraged the Duke’s disagreements with him, did she not? It seems to me that she stood to gain more and more from the Duke’s will as their relationship deteriorated." 
# speaker:Anna # portrait:portrait1 # layout:left //(aside):
Don’t you agree, dearest Gertrude?
+[Agree]-> yuri_up //+ raise flirt yuri lvl]
+[Disagree] -> yuri_nt
==yuri_up==
#speaker:Gertrude # portrait:portrait2 # layout:right
I do, my beloved friend. I reckon that Elizabeth is using her tears as a way to gain sympathy with the people of the court. In order to get a light sentence!
Please carry on! I am most eager to see where this goes. 
+[continue] -> court5
==yuri_nt==
#speaker:Gertrude # portrait:portrait2 # layout:right
I can see where you come from, dear. However, I think there is more that meets the eye. With a case such as this, one must be vigilant to gather all details, even the ones that are not spoken out loud. I do say, I sympathize with Elizabeth, losing a husband is such a tragedy.   
Regardless of my opinion, please carry on.
+[continue] -> court5
==court5==
# speaker:Evelyn # portrait:portrait21 # layout:left
"Your Grace, you speak as though everyone in this courtroom wishes you harm. Yet you cannot deny that your relationship with my uncle affected his decisions concerning his estate."
# speaker:Elizabeth # portrait:portrait5 # layout:right
"I will not be held responsible for every disagreement between a husband and his family. Mr. Meadows has his own reasons for wishing to see me condemned." 
# speaker:Evelyn # portrait:portrait21 # layout:left
"And you have your own reasons for wishing the court to look away from the evidence."
# speaker:Elizabeth # portrait:portrait5 # layout:right
"I ask only that the court judge me fairly!" 
# speaker:Narrator # portrait:portrait0 # layout:left
Anna remains unconvinced. To her, Elizabeth’s appeals to grief and honor seem designed to distract the peers from the evidence and from the benefits she received through her marriage. 
Elizabeth Loses Her Composure // note a branching path here will be good
The court grows increasingly tense. Elizabeth realizes that the peers may not be persuaded by her defense. Suddenly, she begins to lose control of her emotions. 
# speaker:Elizabeth # portrait:portrait5 # layout:right
"How can you sit there and question my honor? I have defended myself before this court, spoken of my family, explained my circumstances, and answered these accusations! What more do you demand of me?" 
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
"Your Grace, you must compose yourself. This court will not be interrupted." 
+[Rage] -> Crash_out
+[Composure] -> Zen
==Crash_out==
# speaker:Elizabeth # portrait:portrait5 # layout:right
"Compose myself? You expect me to remain silent while my name is dragged through the mud? You speak of justice, yet you have already decided my fate!" 
~crowdgasp = 1 
Elizabeth raises her voice, gestures dramatically, and breaks into an emotional outburst. The courtroom becomes chaotic as spectators react to her behavior. 
~crowdchatter_loop = 1 
~Scandal = Scandal + 4
~Outburst = Outburst + 1
+[continue] -> court6
==Zen==
Elizabeth takes a deep breath as tears begin to flow down her cheeks. It seems she has more to say but is biting her tongue
~crowdchatter_loop = 1
+[continue] -> court6
==court6==
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
~gavelbang = 1 
"Order! Order in the court! Her Grace must allow the proceedings to continue."
# speaker:Anna # portrait:portrait1 # layout:left (aside): 
"How can these people sit here unmoved? This woman is breaking down before their very eyes, and yet they watch as though it were a performance upon a stage!" 
# speaker:Anne Phillips # portrait:portrait19 # layout:right
Perhaps they have heard enough to make up their minds. 
# speaker:Anna # portrait:portrait1 # layout:left 
"But how can they be so unbothered by such a display of distress?"
~crowdchatter_loop = 1
# speaker:Narrator # portrait:portrait0 # layout:left
A woman in the audience calls out, "Distress? I see an actress who has finally realized that the story is no longer going her way." 
Another woman chimes in, "Exactly! She performs when it benefits her, and now that the evidence turns against her, she expects us all to pity her." 
# speaker:Anna # portrait:portrait1 # layout:left
"It shocks me that women can be so entertained by the suffering of another woman. Have we become so eager to judge one another?" 
# speaker:Narrator # portrait:portrait0 # layout:left
{Outburst == 1: 
Elizabeth’s outburst interrupts the courtroom. Anna Larpent is disturbed by the spectators’ reaction, while other women dismiss Elizabeth’s distress as an act. Her emotional display does not change the evidence, and the peers prepare to deliver their verdict. 
- else: 
The peers prepare to deliver their verdict. 
 }
+[The Verdict] -> judgement_time // needs more dialogue for the different outcomes
==judgement_time==
The courtroom falls silent. The peers have considered the evidence, including the testimony surrounding Elizabeth’s first marriage and her defense that she relied upon Dr. Collier. 
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
~gavelbang = 1
"The peers have considered the evidence presented before this court. The question is whether Elizabeth Chudleigh committed bigamy by marrying the Duke of Kingston while her marriage to Augustus Hervey remained legally valid." 
# speaker:Narrator # portrait:portrait0 # layout:left
The peers deliver their judgment. Elizabeth is found guilty. One peer qualifies his judgment by indicating that the offense was committed erroneously, rather than intentionally. 
# speaker:Evelyn # portrait:portrait21 # layout:left
"Then the truth has prevailed. Elizabeth Chudleigh has been found guilty."
# speaker:Elizabeth # portrait:portrait5 # layout:right
"Guilty? After everything I have said? I pleaded for my honor and innocence, yet you have condemned me!" 
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
"The judgment of this court has been made. The peers have found you guilty of the offense."
# speaker:Elizabeth # portrait:portrait5 # layout:right
"Then I must remind this court of my position. I am the Duchess of Kingston. I claim the privileges afforded to my rank and peerage!" 
# speaker:Narrator # portrait:portrait0 # layout:left
Even after the guilty verdict, Elizabeth invokes her aristocratic status. Rather than face the harsh consequences that might be expected, she appeals to the privileges associated with her rank.
# speaker:Lord Bathurst # portrait:portrait4 # layout:right
"Your plea of peerage is admitted. You may be discharged upon payment of the required fees. You are warned that any future felony may carry more severe consequences." 
# speaker:Evelyn # portrait:portrait21 # layout:left
"Guilty, yet she walks away with her title and her freedom. What justice is this?" 
# speaker:Elizabeth # portrait:portrait5 # layout:right
"The court has spoken. I shall leave with my dignity and my title intact." 
# speaker:Narrator # portrait:portrait0 # layout:left
Elizabeth has been found guilty, but the consequences are surprisingly limited. Her privilege protects her from serious punishment, leaving many to question whether the trial has achieved anything beyond exposing her conduct. 
+[The Final Word] -> Outcome_history // again need alternatives for other paths. 
==Outcome_history==
The courtroom begins to empty. Elizabeth gathers her belongings and prepares to leave. Evelyn remains behind, frustrated by the outcome. Anna Larpent watches Elizabeth depart. 
~footsteps_fast = 1 
# speaker:Evelyn # portrait:portrait21 # layout:left
"I thought the verdict would change everything. I thought proving her guilty would finally bring consequences." 
# speaker:Anne Phillips # portrait:portrait19 # layout:right
The verdict established her guilt, but it did not strip her of everything she possessed. 
# speaker:Anne Craddock # portrait:portrait20 # layout:left
It seems that a person's position can matter as much as the truth itself. 
# speaker:Anna # portrait:portrait1 # layout:left
"What troubles me most is not simply that she was found guilty. It is that her title seems to shield her from the consequences that another person might face."
# speaker:Evelyn # portrait:portrait21 # layout:left
"Then what was the purpose of this trial?" 
# speaker:Anna # portrait:portrait1 # layout:left
"Perhaps it revealed more than whether one woman committed bigamy. Perhaps it revealed how differently people are treated depending on their wealth, their reputation, and their place in society." 
# speaker:Narrator # portrait:portrait0 # layout:left
Elizabeth pauses at the doorway and turns toward the courtroom.
+[Continue] -> something // something something branch something
==something==
# speaker:Elizabeth # portrait:portrait5 # layout:right
"They may call me guilty, but they cannot take away the life I built. Society may whisper, and my enemies may celebrate, but I shall not disappear because they wish it." 
# speaker:Narrator # portrait:portrait0 # layout:left
~footsteps_heels = 1
Elizabeth Chudleigh leaves the courtroom guilty, yet largely protected from punishment by her privileged position. Evelyn Meadows fails to achieve the outcome he wanted, and Anna Larpent is left questioning the fairness of a system in which status can soften the consequences of wrongdoing. 
# speaker:Narrator # portrait:portrait0 # layout:left
The trial ends, but the question remains: if justice is meant to be equal, why does rank matter so much? 
Lights fade. 
->NextScene
===NextScene===
~var_reset()
~Scandal = 0
~scenechange = 10
->END 