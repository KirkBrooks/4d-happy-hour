//%attributes = {}
/* Purpose: this is a proof of concept project for a 
replacement of the 4D Explorer, specifically the Home folder scheme
 ------------------
readme ()
 Created by: Kirk Brooks as Designer, Created: 06/19/26, 13:15:38

The idea for this orignated in this discussion: 
https://discuss.4d.com/t/filesystem-backed-hierarchy-in-the-4d-explorer/38083

The proposal here is that we can use 4D's native SQL tools to maintain an
external database in the user's UserPreferences folder. This database will 
support creating 'folders' the same way the Home tab of Explorer does. 

The purpose of the external database is to manage the contents of these 'folders' 
instead of relying on the file metadata (for method style files) or the folders.json 
file. This is only going to be feasible in a 4D project and only in interpreted mode. 

Ultimately this would be deployed as a component. 

Some Considerations
  - recognizing branches when versioning is employed
    Each branch will need its own 'version' of the external database. 
    This will require some basic git commands to recognize things like the existence
    of a repo and the current branch. 

The main sections of the project are: 

 - the external database
  This should be checked/created on start up. 

 - IED form
  To begin a basic recreaton of the 4D Explorer is probably a good place to start.
  Some things may not be possible to replicate: component methods, plugin methods for example. 

 - code to interacting with the host database
  Getting lists of tables, fields, various method types and so forth involves well known
  approaches. The main difference is handling the Home list of folders. 

 - code for responding to git 
  Basically we need to be able to know if we are in a repo and recognize when a branch changes. 
  More git features could be included but they aren't necessary to start. 
  

*/

