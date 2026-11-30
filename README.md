# interstellar-travel-dilation
Interstellar journey and time-dilation calculator in C-comparing Earth time vs ship time across light-speed fractions using Docker and Kubernetes.

- **How it works:** Users choose a destination (such as a planet or star from a dropdown menu) and set a travel speed as a percentage of the speed of light (`1%` to `99%`, excluding `100%` since reaching lightspeed is physically impossible).


- **Outputs calculated:**

  1. Earth time: The elapsed time relative to an observer on Earth.
  2. Ship time: The proper time experienced by the traveler aboard the spacecraft.

- **Why Earth time and ship time differ? :** Under Einstein's theory of special relativity, space, time and motion through space are intertwined. As a spacecraft moves faster relative to Earth (closer to the speed of light), more of its motion is directed through space rather than time causing time on the moving ship to pass more slowly relative to Earth (time dilation).

- **Interactive UI:** The interface dynamically adapts to the user's selection for example selecting Saturn displays Saturn's real visual in the UI.

## Architecture
- **`travel.c` (Calculation Engine):** 
Computes travel durations (Earth time vs. ship time) using relativistic time-dilation formulas from the chosen destination distance and speed percentage.

- **`server.py` (Backend):** Bridges the web interface and the calculation logic, handling requests and returning the computed time-dilation results.


- **`index.html` (Frontend):** Provides the destination dropdown, speed selector (`1%`–`99%`), adaptive visuals (such as showing real celestial bodies like Saturn) and side-by-side Earth vs. ship time readouts.

- **`Dockerfile` & Kubernetes:** Packages the application into a reproducible container image for consistent deployment and orchestration on Kubernetes.

- **`test-results.txt` & `.gitignore`:** Stores test outputs; verification notes and keeps local build artifacts or cache files out of version control.