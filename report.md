# CS-117 Open-Ended Lab Report: Campus Computer Lab Help Desk

Name: Eman Fatima Qaiser<br>
CMS ID: 584016<br>
Class: 2K26-CS16<br>
Repository: https://github.com/Eman-Fatima-Qaiser/helpdesk-lab

## 1. Design and why I chose it

A single page with one stylesheet, because students need to find the reporting steps quickly. The steps are a numbered list because order matters. Records are stored in CSV and SQLite, which are small and need no server. The estimator is one Python file with one input-checking function, so invalid values are handled the same way everywhere.

## 2. Browser evidence

**200 OK** (`localhost` and `style.css`): the server found the files and sent them.

200 request

<img src="report_images/image1.png" width="100%">

**404 Not Found** (`missing.png`, requested on purpose):

The 404 does not mean the server is down. The server received the request and replied; it only could not find that file. If the server were down, there would be no HTTP status at all, only a connection error. The `favicon.ico` 404 appears because the browser asks for a tab icon automatically and the page has none.

404 request

<img src="report_images/image2.png" width="100%">

## 3. Data cleaning and query results

| Problem | Decision |
|---|---|
| Spaces in `desktop` | Removed |
| Mixed capitals (desktop, printer, LAPTOP, active) | First letter capital |
| D203 appears twice | Same type and location, so treated as one device; kept one row |
| Missing status in the second D203 row | Used `Repair` from the complete D203 row |

| Query | Result |
|---|---|
| Devices needing repair | D203 Printer (Lab A), D206 Desktop (Bilal) |
| Count by status | Active 3, Repair 2, Spare 1 |
| Spare devices | D205 Router (Store) |

Screenshots (in the screenshots folder): table.png, query1.png, query2.png, query3.png

<table>
<tr><td width="50%"><img src="report_images/image3.png" width="100%"></td><td width="50%"><img src="report_images/image4.png" width="100%"></td></tr>
<tr><td width="50%"><img src="report_images/image5.png" width="100%"></td><td width="50%"><img src="report_images/image6.png" width="100%"></td></tr>
</table>

## 4. Program test cases

| Test | Input | Predicted | Actual |
|---|---|---|---|
| Normal | 3 files: 100, 250, 150 MB; 1 GB; 20 Mbps; 2 copies | 1000 MB, 400 s, fits with low-space warning | 1000.00 MB, 400.00 s, fits with low-space warning |
| Invalid | 2 files: -5, then 0, then 50, 50; 1 GB; 10 Mbps; 1 copy | -5 and 0 rejected; 100 MB, 80 s, fits | -5 and 0 rejected; 100.00 MB, 80.00 s, fits |

My feature: multiple backup copies, and a warning when less than 10% of the space would remain.

Screenshots (in the screenshots folder): test1.png, test2.png

<table>
<tr><td width="50%"><img src="report_images/image7.png" width="100%"></td><td width="50%"><img src="report_images/image8.png" width="100%"></td></tr>
</table>

## 5. Cloud and virtual machine plan

| Item | Where | Service model | Reason |
|---|---|---|---|
| Working device records | Local lab PC | Not hosted | Fast, works offline |
| Backup copy of records | Google Drive | SaaS | Survives failure of the lab PC |
| Code and history | GitHub | SaaS | Version tracking and sharing |
| Linux practice | Ubuntu in VirtualBox on a lab PC | Not hosted (a rented cloud VM would be IaaS) | Mistakes stay inside the VM |

| Risk | How to reduce it |
|---|---|
| A share link exposes records | Share view-only with named people and remove access afterwards |
| Cloud account is taken over | Strong unique password and two-step verification |
| Internet or cloud is unavailable | Keep a second copy on a USB drive or local disk |

**Sharing test:** I shared `devices_clean.csv` (fictional data) as Viewer, then removed the access.

<table>
<tr><td width="50%"><img src="report_images/image9.png" width="100%"></td><td width="50%"><img src="report_images/image10.png" width="100%"></td></tr>
</table>

## 6. Problem, solution and improvement

**Problem:** PowerShell could not run the web server. `python` showed "Python was not found" and `py` was not recognised.

**Solution:** Python was installed only as part of Thonny, so Windows could not find it from PowerShell. I used Thonny's **Tools → Open system shell**, moved to the project folder and ran the server there.

**Improvement:** add an online form so students can submit reports and staff can track their status.

## Optional challenge: page does not open on a classmate's computer

`localhost` means the classmate's own computer, so they must use my computer's IP address.

1. **Connection:** check both computers are on the same network.
2. **IP address:** find mine with `ipconfig`, then `ping` it (a firewall may block ping).
3. **Server:** check `python -m http.server 8000` is running and the firewall allows port 8000.
4. **HTTP status:** open `http://<my-IP>:8000`. 200 means it works; 404 means a wrong file path.
