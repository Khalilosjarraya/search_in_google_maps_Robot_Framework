<h3 align="center">Get results of search in google maps using Robot Framework</h3>

## 📝 Table of Contents

- [About](#about)
- [Installation](#installation)
- [Usage](#usage)
- [Author](#author)


## 🧐 About <a name = "about"></a>
This project has goal to save your time when you want to search for companies, restaurants, cafés in google maps and you want to get those results and save them locally. By using Robot Framework and the amazing Selenium library thats could be done in few seconds.

### Prerequisites

This project runs under Linux Operating System (Ubuntu).
You need to have chrome installed.

### Installation <a name = "installation"></a>
Install python3 
```
sudo apt update
sudo apt install python3-pip python3-venv -y
```
make a virtual enviornment:
```
python3 -m venv venv
``` 

```
# Activate 
source venv/bin/activate
``` 
under the virtual enviornment 

install robot framework and selenium
```
pip install robotframework
pip install robotframework-seleniumlibrary
pip install rpaframework

``` 
TIPS:
install the extension from vscode RobotCode-Robot FRamework Support to enable formatting and error detection 

now we can work from the virtual enviornment 
## 🎈 Usage <a name="usage"></a>

run the command:
```
robot ./get_google_maps.robot
```
then watch the automated execution, it will lasts few seconds,
you will find: 
* search_input.txt which contains the url of your search
* 3 reporting document:
                            - log.html
                            - output.xml
                            - report.html
those 3 files contains the details of execution (pass/fail) and time elapsed.

## ✍️ Author <a name = "author"></a>

- [@Khalilosjarraya](https://github.com/Khalilosjarraya) - Embedded Software Engineer



