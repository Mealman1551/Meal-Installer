# Meal Installer
This is my own simple installer for Linux software. You are free to use it!

## How does it work

This script allows you to create simple Linux `install.sh` scripts for your software.

This script uses symlinks from the install location, /opt to /usr/local/bin so apps can be runned by invoking them in the terminal.

## documentation

### install.sh

The `install.sh` script automates the installation of your application to a Linux system. Here’s what it does:

- **Copies application files** to `/opt/<appname>` (or your specified directory).
- **Creates a symbolic link** in `/usr/local/bin` pointing to your app’s executable, allowing you to run the app from anywhere in the terminal.
- **Usage:**
    ```sh
    sudo ./install.sh
    ```
- **What to customize:**  
  - Set your application name and main executable path inside the script.
  - Ensure the script is executable:  
    ```sh
    chmod +x install.sh
    ```

### remove.sh

The `remove.sh` script cleanly uninstalls your application. It:

- **Removes the application directory** from `/opt/<appname>`.
- **Deletes the symbolic link** from `/usr/local/bin`.
- **Usage:**
    ```sh
    sudo ./remove.sh
    ```
- **What to customize:**  
  - Set your application name and executable link to match your install script.

**Note:**  
Always run these scripts with `sudo` to ensure you have the necessary permissions to modify system directories.

---

&copy; 2025 Mealman1551
