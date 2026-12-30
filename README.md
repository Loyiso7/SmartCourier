# SmartCourier

A Windows desktop application that connects **buyers**, **couriers** and **store owners** so that everyone can see where a delivery stands. Built in Delphi (VCL) with a Microsoft Access database.

## The problem

Online buyers often don't know where their parcel is or whom to contact. Couriers have no easy way to talk to buyers, and stores can't see whether deliveries are going well. SmartCourier brings these three users into one system.

## Features

**Buyer**
- Register, log in and add items to a cart (maximum 4 items)
- Track an order and view its status
- Chat with the courier
- Rate the courier with 1 to 5 stars after delivery

**Courier**
- Browse the delivery list
- Upload a proof-of-delivery image and mark a package as delivered
- Chat with the buyer
- Each session is logged to a text file

**Store owner**
- View, sort and filter deliveries using SQL queries
- Update package status (packing, order out, in transit)
- See courier ratings as a pie chart, with highest and average rating
- Remove delivered packages from the tracking table

**Administrator**
- View and manage users, couriers and deliveries

## What this project demonstrates

- Object-oriented programming (a custom `TSmart` class)
- Database access with ADO, and SQL queries including `MAX` and `AVG`
- Arrays and text file handling
- A multi-form graphical interface with role-based login

## Running it

### Without Delphi (Windows only)

1. On this page, click **Code** and then **Download ZIP**, and extract it.
2. Open the `Win32/Debug` folder and double-click `SmartCourier_p.exe`.
3. Keep the other files in that folder, because the application needs them. If Windows shows a warning, click **More info** and then **Run anyway**.

Demo accounts (test data only). Choose the matching user type on the login screen.

| User type | Username | Password |
|---|---|---|
| Buyer | Jillana | `tI7/%"4EAXtY>wXD` |
| Delivery Person | Andi | `wF2!!FC'f` |
| Store owner | Pierson | ``rS0}.\|`RuI`` |

The administrator password is `CHANGE_ME`. The intro videos are not included.
**To Access the administrators page during runtime, you should click on the yellow A. It will request an administrators password and you will enter the password above to gain access.**
### With Delphi

Open `SmartCourier_p.dproj` (VCL and TeeChart are required) and press F9.

## Known limitations and planned improvements

- Passwords are stored as plain text; they should be hashed.
- Some SQL queries are built by joining strings; they should use parameters to prevent SQL injection.
- Registration saves the email, gender and password values in the wrong columns, which needs fixing.
- The administrator password is written in the source code.

## Author

**Loyiso Xalisa**, student at Sol Plaatje University, Kimberley, South Africa. I want to become a Software Developer.
