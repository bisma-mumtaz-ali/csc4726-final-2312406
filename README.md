# csc4726-final-2312406CSC 4726 Final Project: Mini Office Server
Student Information
Name: Bisma Mumtaz Ali
Registration Number: 2312406
N: 406
Course: CSC 4726

1. Project Overview 
This Project is about setting up a small office server using Ubuntu. It has two teams: Sales and HR. Each team has its own users and shared folder. The project also includes backup scripts and automatic backups using cron.

2. Setup Script (setup.sh)
The setup.sh script creates two groups named sales406 and hr406.It also creates four users: ali406 and sara406 for the sales team and omar406 and zara406 for hr team. It creates separate folders fro both teams the /srv  directory . Team members can access their own team's folder , while other users cannot access it. The folder use 2770 permissions. This also helps new files keep the correct team group. The script creates a /srv/backups folder which can only be accessed by root. I made the script safe to run more than once, so it checks whether users and groups already exist before creating them.

3. Backup Script (backup.sh)
The backup.sh script creates a compressed backup of a team's folder. It first checks whether a team name has been provided. Then it checks whether the team's folder exists. If the folder exists, it creates a .tar.gz backup inside /srv/backups. The backup filename also contains the current date. If no team name is given or the folder does not exist, the script displays an error message.

4. Automatic Backup Using Cron
I used cron to schedule automatic backups for both teamsThe following commands are added to root's crontab:
30 2 * * * /home/bisma/csc4726-final-2312406/backup.sh sales406
30 2 * * * /home/bisma/csc4726-final-2312406/backup.sh hr40
These commands run every day at 2:30 AM.The three * symbols mean every day, every month and every day of the week.This allows both team folders to get backed up automatically.
 
5. File Restoration
To test the backup, i deleted target.txt from the sales folder. After that, I restored the deleted file using the backup created earlier. I checked the folder again and confirmed that target.txt was restored with its original content. This helped me understand why backups are important and how deleted files can be recovered.

6. Improvements for Real Office Server
for a real office server, I would keep three copies of important data on tw different types of storage, with one backup stored at another location. I would also protect backups with proper access permissions and encryption. Regular backup checks and restoration tests would be important to make sure the data can be recovered whenever needed. 
