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

- **server.py (Backend, HTTP):** Bridges the web interface and the calculation logic, handling requests and returning the computed time-dilation results.


- **index.html (Frontend):** Provides the destination dropdown, speed selector (`1%`–`99%`), adaptive visuals (such as showing real celestial bodies like Saturn) and side by side Earth vs. ship time readouts.

- **Dockerfile & Kubernetes:** Packages the application into a reproducible container image for consistent deployment and orchestration on Kubernetes.

- **`test-results.txt & .gitignore:** Stores test outputs; verification notes and keeps local build artifacts or cache files out of version control.

**.github/workflows/ci.yml :** GitHub Actions workflow that builds the image and runs `test.sh` on CI

- **.github/workflows/ci-website.yml :** GitHub Actions workflow that runs web integration tests on CI.

- ** Job.yaml :** Kubernetes Job manifest for running a batch calculation using `travel:1.0` (provided as configuration without live cluster deployment).

- **`Job-bad.yaml`:** Kubernetes `Job` manifest representing an intentional failure test case.
\
- **`CronJob.yaml`:** Kubernetes `CronJob` manifest defining a scheduled job run using `travel:1.0`.

- **`.gitignore`:** Keeps unwanted system files out of version control


## How It Works End-to-End

1. **Input in the user interface :** The user selects a destination and a speed percentage from `1%` to `99%` of the speed of lightmand the UI updates its visuals according to user choice

2. **Request Handling (`server.py`):** The web backend receives the request and invokes the calculation logic / `travel:1.0` image 

3. **Calculation (`travel.c`):** Compiled with `gcc` inside the image, `travel.c` computes Earth time and ship time from distance and velocity as a fraction of light speed

4. **Result Display (`index.html`):** The computed Earth time and ship time are returned and displayed side by side


Browser (index.html)
   │  selects destination (1–13) & speed (1%–99% of c)
   ▼
Backend (server.py)
   │  validates HTTP request
   ▼
Calculation Engine (travel.c )
   │  computes Earth time & ship time
   ▼
Response back to server.py -> index.html 

Steps to launch program (BUILD, RUN, TEST)
- git clone repository
-running ls to show files
-build docker image: docker build -t travel:1.0 .
-run: python3 server.py 
-Go to http://localhost:8000

## Inspiration

This project was inspired by the **Miller's Planet** sequence in Christopher Nolan's film *Interstellar* (2014). Orbiting near the supermassive black hole Gargantua, the ocean planet experiences extreme gravitational time dilation where **1 hour on the surface equals 7 years on Earth**—causing a brief 3-hour mission to span more than 23 years of Earth time.

Watching how dramatically relativistic physics separates ship time from Earth time sparked the idea to build an interactive calculator in C and Python that lets users explore space travel durations and time dilation firsthand.