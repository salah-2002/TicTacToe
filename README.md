
A simple Flutter app with:
- 🔐 Login & Sign-Up using SharedPreferences (local only)
- 💾 Saved session (stay logged in between app launches)
- 🔓 Logout from the Tic Tac Toe screen
- 🎯 Full Tic Tac Toe logic (win/draw detection)
- 🪄 Popup dialogs for winner and "Égalité"
- 🖼️ Image-friendly screens/dialogs for Login, Sign-Up, results, and errors

## Tech
- Flutter (Material 3)
- shared_preferences

## Structure
lib/

├── auth_service.dart

├── main.dart

├── screens/

│ ├── login_page.dart

│ ├── signup_page.dart

│ └── tictactoe_page.dart

└── widgets/

├── illustrated_header.dart

└── illustrated_dialog.dart
### Quick Gallery

<h2 align="center">📸 Screenshots</h2>

<!-- Row 1: Auth -->
<table align="center">
  <tr>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/257341e3-0f1d-4ca1-a15a-aa2145c22c94" alt="Login" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>Login</b><br/>
      <sub>Sign in with local credentials</sub>
    </td>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/55a911d4-f214-44c2-a7b9-30886916fd61" alt="Sign Up" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>Sign Up</b><br/>
      <sub>Create a local account (SharedPreferences)</sub>
    </td>
  </tr>
</table>

<!-- Spacer -->
<p align="center">‎</p>

<!-- Row 2: Results -->
<table align="center">
  <tr>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/ccfe2e49-5c0e-40d4-af2b-64ebfb73aef5" alt="X Wins" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>X Wins</b><br/>
      <sub>Winner dialog with replay</sub>
    </td>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/c4d9687f-054e-4036-89ac-1d6963f1dca6" alt="O Wins" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>O Wins</b><br/>
      <sub>Winner dialog with replay</sub>
    </td>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/26f20b2f-6f62-4589-8d50-efb14977e08c" alt="Égalité (Draw)" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>Égalité</b><br/>
      <sub>Match nul / Draw</sub>
    </td>
  </tr>
</table>

<!-- Spacer -->
<p align="center">‎</p>

<!-- Row 3: Error -->
<table align="center">
  <tr>
    <td align="center" width="260">
      <img src="https://github.com/user-attachments/assets/80341b0a-8525-4955-b873-ffd9ef830d08" alt="Invalid Username / Password" width="240" style="border:1px solid #e5e7eb;border-radius:12px;" />
      <br/>
      <b>Invalid Credentials</b><br/>
      <sub>Error state on failed login</sub>
    </td>
  </tr>
</table>
