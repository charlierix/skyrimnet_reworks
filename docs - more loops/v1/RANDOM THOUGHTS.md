worker every hour is too long

worker may be more than a medium llm chat call, may need to involve decision model calls

thinker probably shouldn't fire on its own, it should fire as the result of a worker's decision

worker should probably be both timer based and event driven

may need a worker off of player that is responsible for party level firings.  ex: player speaks to the group about doing some action (like teaching a spell to everyone).  player worker kicks off, recognizes it's addressed to everybody, makes sure that each follower that wasn't the result of target dialogue gets a thinker firing

how to handle getting backed up.  don't want to fire a bunch of expensive calls at once, need to stagger a bit.  which means that a couple dialogues could go past before worker/thinker get involved.  need to be able to handle combined final results dumped into the context of the worker/thinker calls

need to nail down call chains / loops.  what each model call is meant to solve, rough idea of prompt text

how should calls betwen model calls be handled?  is it a register for event type of thing?  if so, does that tie up a thread?  or is skyrimnet good about async model calls?  if it would be too much burden, have a loop that kicks off every few seconds checking for dirty state?