# Week 1 – Reverse Engineering

## Project Chosen
**Photogrammar**: [https://photogrammar.org/maps/photographers/CarlMydans](https://photogrammar.org/maps/photographers/CarlMydans)

## The Artifact

### 1. What Is Being Made?
Photogrammar is an interactive website that allows you to view different photos many photographers have taken across the years 1935–1945. Along with that, it gives you an exact number of photos taken by these photographers and where. Photogrammar creates an interactive experience for users where they are able to explore America during the Great Depression.

### 2. What Is the Project Made From? (Data)
The data in Photogrammar consists of individual photographs, the photographers presented in the project, country, states, counties, and time (years). All of the photographs used in photogrammar came from the Farm Security Administration and Office of War Information agencies of the U.S. federal government between 1935 and 1943. What appears to be missing are the titles of the photographs; all that is shown is a description of each picture.

### 3. Tools, Algorithms, or Systems
Photogrammar uses a web-based platform initially developed at Yale University. AI is primarily used in the development and backend research. The steps that feel guided include using the different filter options when using the search tool, clicking through each state and seeing the different photographs. The automated steps include automatically reading the number of pictures taken and their year when clicking on a photographer, and automatically showing you where the pictures were taken in the states and counties.

### 4. Human Labor & Decisions
Photogrammar is the result of many people's work across eight decades, and human judgment shows up at every stage.

- **Who collected it:** Photographers working for the Farm Security Administration and the Office of War Information took the photos between 1935 and 1945.
- **Who decided what was kept:** Roy Stryker, who ran the FSA's photography unit, chose which negatives were printed. The ones he rejected are called "killed" negatives, and he sometimes punched holes in them so they could never be printed. Before any computer touched this collection, one person had already decided what America in the Depression would look like.
- **Who categorized it:** In 1942, Paul Vanderbilt built a classification system that put each photograph into a three-level subject hierarchy, plus a "lot" system that grouped photos by assignment. Someone had to decide what each photo was "about." Photogrammar rebuilt both systems so users can still browse by them.
- **Who cleaned it:** The collection went to the Library of Congress, and later to the Photogrammar team at Yale. Only just over half of the photographs had any location information, so the team added latitude and longitude coordinates (about 90,000 photos could be mapped) and dates.

**Where human judgment shows:** in the "killed" negatives that were never printed, in Vanderbilt's categories, and on the map itself. A photo with no location tag can't be placed on the map, so the map shows where the metadata exists, not just where the photographers went.

### 5. Design as Argument
Photogrammar can filter through thousands of photographs in less than a second, but its design also makes an argument. Instead of starting with a list or a catalog, it starts with a map: you click through states and counties and see how many photos were taken where. That puts geography first and argues that the Great Depression should be understood place by place, through the specific towns and counties the photographers visited.

The photographer pages make a second argument. When I clicked on Carl Mydans, the site showed how many photos he took, in which years, and where. That treats each photographer as an author with a body of work, not just an anonymous government employee. But the design also has limits. Because only about half the photos have location data, the map quietly leaves out the rest, and a user would never know they were missing. The filters let you ask where, when, and by whom a photo was taken, which are the questions the government's records were built to answer. It is much harder to ask about the people in the photographs.

## Reflection

> **Prompt:** What counts as “making” in this project? What changes when machines participate in making?

When thinking of the word “making,” you tend to think about people building something for a more practical society. However, in Photogrammar, the “making” is the experience the project creates for the user: a way to explore America during the Great Depression through about 170,000 photographs the government collected between 1935 and 1945.

What surprised me is how much of that making was human judgment rather than machine work. Roy Stryker decided which photos survived, Paul Vanderbilt decided what each photo was “about,” and the Photogrammar team decided where each one belonged on the map. The computer's part, filtering thousands of photos in under a second and counting them by place, only works because people did that sorting first.

That changes how I think about machines participating in making. In my first draft, I argued that machines replace honest human flaws with “polished, artificial perfection.” Photogrammar shows a different problem: its flaws are human ones, like the killed negatives and the photos with no location, and a machine would not fix them. If an AI were used to guess locations for the untagged photos, the map would look complete, but it would hide the human choices behind it. What changes when machines participate in making is not that the work becomes perfect, but that the judgment becomes harder to see.
## Attribution & AI Use
- **Tools used:** Photogrammar (the digital humanities project analyzed)
- **AI prompts (summary):** N/A
- **What AI generated:** N/A
- **What you changed or decided:** I chose Photogrammar, explored its photographer, map and filter views, and worked out what it is made from, the tools behind it, the human labor involved and the argument its design makes.
- **Sources:**
  - [Photogrammar](https://photogrammar.org/maps/photographers/CarlMydans), the project analyzed.
  - Library of Congress, [FSA/OWI Black-and-White Negatives: About This Collection](https://www.loc.gov/collections/fsa-owi-black-and-white-negatives/about-this-collection) ("killed" negatives, Vanderbilt's classification).
  - Arnold, Taylor, et al. "[Uncovering Latent Metadata in the FSA-OWI Photographic Archive](https://digitalhumanities.org/dhq/vol/11/2/000299/000299.html)." *Digital Humanities Quarterly* 11.2 (2017) (location tags, mapping, classification).
  - "[Roy Stryker](https://en.wikipedia.org/wiki/Roy_Stryker)." *Wikipedia* (hole-punched negatives).
- **Revision:** I revised the Human Labor, Design, and Reflection sections after instructor feedback. Claude (Anthropic) researched the sources above and drafted the revised sections from my original answers and the feedback; see my [AI Use Log](../ai-log/ai-use-log.md).
- **License:** My writing is shared under this site's [MIT License](https://github.com/aidansmith07/DH101/blob/main/LICENSE).
