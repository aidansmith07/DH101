# Week 6 – Text & Distant Reading

## The Artifact

<iframe loading="lazy" title="Voyant Tools Reader interactive digital textual analysis interface for the course corpus" style="width: 100%; max-width: 600px; height: 380px; border: 1px solid var(--border-cyan);" src="https://voyant-tools.org/tool/Reader/?skipToDocId=db6220cdde0973b73700d00e33292d17&corpus=9048bf050d0b8ab2ba5a886ee3a03eff">
  <p><a href="https://voyant-tools.org/tool/Reader/?skipToDocId=db6220cdde0973b73700d00e33292d17&corpus=9048bf050d0b8ab2ba5a886ee3a03eff" target="_blank" rel="noopener noreferrer">Open Voyant Tools Reader textual analysis interface directly in a new tab</a></p>
</iframe>

<p><small><em>Interactive digital text analysis powered by Voyant Tools. If the frame does not load, <a href="https://voyant-tools.org/tool/Reader/?skipToDocId=db6220cdde0973b73700d00e33292d17&corpus=9048bf050d0b8ab2ba5a886ee3a03eff" target="_blank" rel="noopener noreferrer">view the corpus directly in Voyant Tools</a>.</em></small></p>

### Cleaning the Text
My first Voyant run (the screenshot below) included Project Gutenberg's "eBook" header, which inflated the counts. I removed the header and license so that only Poe's story was counted:

| | First run (with Gutenberg header) | Story only (cleaned) |
| :--- | :--- | :--- |
| Total words | 2,482 | 2,349 |
| Unique words | 855 | 796 |
| "amontillado" | 20 | 17 (16 in the story, plus the title) |

The cleaned counts were made from the story text alone; Voyant may count a few words differently.

### Voyant Tools
![Screenshot of the Voyant Tools dashboard for The Cask of Amontillado, from the first run before the Gutenberg header was removed. A word cloud is dominated by 'amontillado', 'said', 'fortunato', 'ugh' and 'replied'; the Reader pane shows the Project Gutenberg text; a Trends line graph tracks those words across document segments. The summary reports 1 document with 2,482 total words and 855 unique word forms, vocabulary density 0.344, and most frequent words said (24), amontillado (20), ugh (15), fortunato (14) and replied (8).](../assets/makes/week06/voyant-dashboard.png "Voyant Tools analysis of The Cask of Amontillado (first run)")

### One Voyant Finding: the "Ugh" Spike
In the Cirrus word cloud, "ugh" is one of the biggest words, and it is the third most frequent word in the story (15 times). That makes it look like a theme. But in the Trends view it is a single spike, and when I found it in the text, all 15 come from one line, about a third of the way through, when Fortunato starts coughing in the damp vaults:

> "Ugh! ugh! ugh!--ugh! ugh! ugh!--ugh! ugh! ugh!--ugh! ugh! ugh!--ugh! ugh! ugh!"

What makes that moment important is not the cough but Montresor's answer: "your health is precious." He is pretending to care about the man he is about to bury alive. Voyant counted the cough but could not see the irony around it. By contrast, "amontillado" appears all through the story, from the first page to the very end, because the wine is the lure that keeps pulling Fortunato deeper into the catacombs.

### Gemini
![Screenshot of a Google Gemini response summarizing The Cask of Amontillado by Edgar Allan Poe: Montresor seeks revenge on his acquaintance Fortunato for unspecified insults, lures him into the catacombs during carnival season with the promise of a rare Amontillado, chains him to a wall and seals him inside alive, and fifty years later his crime has never been discovered.](../assets/makes/week06/gemini-summary.png "Gemini summary of The Cask of Amontillado")

Gemini's answer is a plot summary, not an analysis: it retells what happens in order but says nothing about tone, irony, or why Montresor is telling the story. I checked its claims against the text:

- **Accurate:** the insults are never named ("The thousand injuries of Fortunato I had borne... but when he ventured upon insult, I vowed revenge"); it happens "during the supreme madness of the carnival season"; and Montresor "fettered him to the granite" with a chain.
- **Not supported:** Gemini says that fifty years later "his crime has never been discovered." The story only says, "For the half of a century no mortal has disturbed them." And Montresor is telling the whole story to someone ("You, who so well know the nature of my soul"), so the crime has been revealed, at least to his listener, possibly as a confession. Gemini turned an open question into a fact and erased one of the story's biggest ironies.

## Reflection

> **Prompt:** What do we gain and what do we lose when machines “read” literature for us? How do Voyant and GPT imagine “meaning” differently?

When machines read literature for us, we gain speed but lose our ability to recognize tone and atmosphere. Poe builds suspense in *The Cask of Amontillado* through irony, and someone who only reads a summary gets the gist of the story rather than what the writer was actually doing.

My results show how Voyant and Gemini imagine “meaning” differently. Voyant treats meaning as frequency. Its word cloud makes “ugh” one of the most important words in the story, but all fifteen come from a single coughing fit. What matters about that moment is Montresor's fake concern for Fortunato's health, and a word count cannot see that. Gemini treats meaning as plot. It got the sequence of events right, which Voyant cannot do at all, but it flattened the ending by stating that the crime was never discovered, when the story itself is Montresor confessing it.

Neither tool caught the irony that makes the story work. Voyant found the cough but not why it matters, and Gemini found the plot but not the confession. That is the part you only get by reading the story yourself, which is exactly what we lose when we let machines read for us.
## Attribution & AI Use
- **Text Used:**
  - Title: The Cask of Amontillado
  - Author: Edgar Allan Poe
  - Source: [https://www.gutenberg.org/cache/epub/1063/pg1063.txt](https://www.gutenberg.org/cache/epub/1063/pg1063.txt)
- **Tools Used:** Voyant, Google Gemini
- **What Each Tool Could Not Do:**
  - **Voyant** counted words but could not tell that all 15 "ugh"s are one coughing fit, or why that moment matters.
  - **Gemini** summarized the plot but stated as fact that the crime was never discovered, which the story does not say, and missed the irony of Montresor's confession.
- **What I Checked:** I cleaned the text before counting and checked Gemini's summary line by line against the story.
- **Revision:** I revised this make after instructor feedback. Claude (Anthropic) cleaned and counted the text, checked Gemini's claims against the story, and drafted the revised sections; see my [AI Use Log](../ai-log/ai-use-log.md).
- **License:** *The Cask of Amontillado* is in the public domain (Project Gutenberg); screenshots of Voyant Tools and Gemini are included for commentary; my writing is shared under this site's [MIT License](https://github.com/aidansmith07/DH101/blob/main/LICENSE).
