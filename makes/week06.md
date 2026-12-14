# Week 6 – Text & Distant Reading

## The Artifact

### Voyant Tools Dashboard
![Screenshot of the Voyant Tools dashboard for the cleaned text of The Cask of Amontillado. The Cirrus word cloud is dominated by 'amontillado', 'said', 'fortunato', 'ugh' and 'replied', with smaller words such as 'luchesi', 'bones', 'catacombs', 'nitre' and 'vaults'. The Reader begins with the story's first line, "The thousand injuries of Fortunato I had borne", with no Project Gutenberg header. The Trends graph shows 'ugh' as a single sharp red spike in segment 4 of 10, while 'amontillado' rises and falls across the whole story. The summary reports 1 document with 2,341 total words and 792 unique word forms, vocabulary density 0.338, and most frequent words said (24), amontillado (16), ugh (15), fortunato (14) and replied (8).](../assets/makes/week06/voyant-dashboard-cleaned.png "Voyant Tools analysis of The Cask of Amontillado (cleaned text)")

### Interactive Voyant Views

#### Cirrus (word cloud)
<iframe loading="lazy" title="Voyant Tools Cirrus word cloud of the cleaned text of The Cask of Amontillado" style="width: 100%; max-width: 600px; height: 380px; border: 1px solid var(--border-cyan);" src="https://voyant-tools.org/tool/Cirrus/?corpus=9fa716ebd17f2ea285f91cebe23ae6dc">
  <p><a href="https://voyant-tools.org/tool/Cirrus/?corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Open the Cirrus word cloud in Voyant Tools</a></p>
</iframe>

#### Trends
<iframe loading="lazy" title="Voyant Tools Trends graph of said, amontillado, ugh, fortunato and replied across The Cask of Amontillado" style="width: 100%; max-width: 600px; height: 380px; border: 1px solid var(--border-cyan);" src="https://voyant-tools.org/tool/Trends/?query=said&query=amontillado&query=ugh&query=fortunato&query=replied&mode=document&corpus=9fa716ebd17f2ea285f91cebe23ae6dc">
  <p><a href="https://voyant-tools.org/tool/Trends/?query=said&query=amontillado&query=ugh&query=fortunato&query=replied&mode=document&corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Open the Trends graph in Voyant Tools</a></p>
</iframe>

#### Reader
<iframe loading="lazy" title="Voyant Tools Reader showing the cleaned text of The Cask of Amontillado" style="width: 100%; max-width: 600px; height: 380px; border: 1px solid var(--border-cyan);" src="https://voyant-tools.org/tool/Reader/?skipToDocId=2061bcbbb1b2685520d7581f41e2948e&corpus=9fa716ebd17f2ea285f91cebe23ae6dc">
  <p><a href="https://voyant-tools.org/tool/Reader/?skipToDocId=2061bcbbb1b2685520d7581f41e2948e&corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Open the Reader in Voyant Tools</a></p>
</iframe>

<p><small><em>Interactive views powered by Voyant Tools. If a frame does not load, open the <a href="https://voyant-tools.org/tool/Cirrus/?corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Cirrus word cloud</a>, <a href="https://voyant-tools.org/tool/Trends/?query=said&query=amontillado&query=ugh&query=fortunato&query=replied&mode=document&corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Trends graph</a>, or <a href="https://voyant-tools.org/tool/Reader/?skipToDocId=2061bcbbb1b2685520d7581f41e2948e&corpus=9fa716ebd17f2ea285f91cebe23ae6dc" target="_blank" rel="noopener noreferrer">Reader</a> directly in Voyant Tools.</em></small></p>

### Cleaning the Text
My first Voyant run included Project Gutenberg's "eBook" header, which inflated the counts. I removed the header and license so that only Poe's story was counted, then ran Voyant again (the dashboard and views above):

| | First run (with Gutenberg header) | Story only (cleaned) |
| :--- | :--- | :--- |
| Total words | 2,482 | 2,341 |
| Unique words | 855 | 792 |
| Vocabulary density | 0.344 | 0.338 |
| "amontillado" | 20 | 16 |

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
- **AI prompts:** "Summarize this," followed by the full Project Gutenberg text of the story (with the eBook header still included).
- **What Each Tool Could Not Do:**
  - **Voyant** counted words but could not tell that all 15 "ugh"s are one coughing fit, or why that moment matters.
  - **Gemini** summarized the plot but stated as fact that the crime was never discovered, which the story does not say, and missed the irony of Montresor's confession.
- **What I Checked:** I cleaned the text before counting and checked Gemini's summary line by line against the story.
- **Revision:** I revised this make after instructor feedback. Claude (Anthropic) cleaned and counted the text, checked Gemini's claims against the story, and drafted the revised sections; see my [AI Use Log](../ai-log/ai-use-log.md).
- **License:** *The Cask of Amontillado* is in the public domain (Project Gutenberg); screenshots of Voyant Tools and Gemini are included for commentary; my writing is shared under this site's [MIT License](https://github.com/aidansmith07/DH101/blob/main/LICENSE).
